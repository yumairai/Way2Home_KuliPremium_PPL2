import crypto from "node:crypto";
import { readFile } from "node:fs/promises";
import path from "node:path";
import { afterAll, afterEach, describe, expect, it } from "vitest";
import {
  signInWithCredentials,
  type AuthenticatedSession,
} from "./setup/auth-session";
import { apiRequest } from "./setup/api-client";
import { IntegrationCleanupTracker } from "./setup/cleanup";
import { getTestAdminClient } from "./setup/supabase-clients";

const DOCUMENTS = [
  {
    key: "sertifikat_tanah",
    filename: "sertifikat-tanah-dummy.png",
    mimeType: "image/png",
  },
  {
    key: "ktp_pemilik",
    filename: "ktp-dummy.png",
    mimeType: "image/png",
  },
  {
    key: "imb_pbg",
    filename: "imb-dummy.jpg",
    mimeType: "image/jpeg",
  },
  {
    key: "surat_kuasa",
    filename: "surat-kuasa-dummy.png",
    mimeType: "image/png",
  },
] as const;

type ProjectResponse = {
  projectId?: string;
  status?: string;
  automationPending?: boolean;
  message?: string;
  errors?: Record<string, string>;
};

describe("Tahap B — Customer Project Journey (Supabase Testing nyata)", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function createCustomerSession(): Promise<AuthenticatedSession> {
    const admin = getTestAdminClient();
    const uniqueSuffix = `${Date.now()}-${crypto.randomUUID()}`;
    const email = `customer-phase-b-${uniqueSuffix}@way2home.test`;
    const password = `${crypto.randomUUID()}Aa1!`;
    const fullName = "Customer Project Journey Integration Test";
    const { data: created, error: createError } =
      await admin.auth.admin.createUser({
        email,
        password,
        email_confirm: true,
        user_metadata: { full_name: fullName, role: "customer" },
      });

    expect(createError).toBeNull();
    expect(created.user).not.toBeNull();
    const userId = created.user!.id;
    cleanup.trackUser(userId);

    const { error: profileError } = await admin.from("profiles").upsert({
      id: userId,
      full_name: fullName,
      role: "customer",
      is_test_user: false,
    });
    expect(profileError).toBeNull();

    const session = await signInWithCredentials(email, password);
    activeSessions.push(session);
    expect(session.role).toBe("customer");
    return session;
  }

  async function getActiveDesign(
    session: AuthenticatedSession,
  ): Promise<{ id: string; slug: string; estimasi_biaya: number }> {
    const { data, error } = await session.supabase
      .from("designs")
      .select("id, slug, estimasi_biaya")
      .eq("is_active", true)
      .limit(1)
      .single();

    expect(error).toBeNull();
    const slug = data?.slug;
    if (!data || !slug) {
      throw new Error("Active design in Supabase Testing must have a slug.");
    }
    return { ...data, slug };
  }

  async function createProjectForm(
    designSlug: string,
    budget: number,
    options: {
      alamat?: string;
      invalidDocument?: string;
      omitDocuments?: boolean;
    } = {},
  ): Promise<FormData> {
    const formData = new FormData();
    formData.set("designSlug", designSlug);
    formData.set("alamat", options.alamat ?? "Jl. Integration Test No. 42, Bandung");
    formData.set("budget", String(budget));

    if (options.omitDocuments) return formData;

    for (const document of DOCUMENTS) {
      const file = document.key === options.invalidDocument
        ? new Blob([new Uint8Array([1, 2, 3])], { type: "text/plain" })
        : new Blob(
            [
              new Uint8Array(
                await readFile(
                  path.join(
                    process.cwd(),
                    "public",
                    "test-assets",
                    "documents",
                    document.filename,
                  ),
                ),
              ),
            ],
            { type: document.mimeType },
          );
      const filename =
        document.key === options.invalidDocument
          ? "invalid-document.txt"
          : document.filename;
      formData.append(document.key, file, filename);
    }

    return formData;
  }

  async function submitValidProject(
    session: AuthenticatedSession,
    design: { slug: string; estimasi_biaya: number },
  ): Promise<{ projectId: string; response: ProjectResponse }> {
    const formData = await createProjectForm(
      design.slug,
      Math.ceil(Number(design.estimasi_biaya) + 1),
    );
    const response = await apiRequest<ProjectResponse>("/api/projects", {
      method: "POST",
      session,
      formData,
    });

    if (response.data.projectId) {
      cleanup.trackProject(response.data.projectId);
    }

    expect(response.status, response.rawText).toBe(201);
    expect(response.data.projectId).toBeTruthy();
    return { projectId: response.data.projectId!, response: response.data };
  }

  it("B.1 Menolak input proyek tidak valid tanpa membuat row atau file", async () => {
    const session = await createCustomerSession();
    const design = await getActiveDesign(session);
    const admin = getTestAdminClient();

    const missingDesign = await apiRequest<ProjectResponse>("/api/projects", {
      method: "POST",
      session,
      formData: await createProjectForm("", 1, { omitDocuments: true }),
    });
    expect(missingDesign.status).toBe(400);

    const unknownDesign = await apiRequest<ProjectResponse>("/api/projects", {
      method: "POST",
      session,
      formData: await createProjectForm(
        `integration-design-not-found-${crypto.randomUUID()}`,
        1,
        { omitDocuments: true },
      ),
    });
    expect(unknownDesign.status).toBe(404);

    const missingDocuments = await apiRequest<ProjectResponse>(
      "/api/projects",
      {
        method: "POST",
        session,
        formData: await createProjectForm(design.slug, 1, {
          alamat: "",
          omitDocuments: true,
        }),
      },
    );
    expect(missingDocuments.status).toBe(422);
    expect(missingDocuments.data.errors).toHaveProperty("alamat");
    expect(missingDocuments.data.errors).toHaveProperty("budget");
    expect(missingDocuments.data.errors).toHaveProperty("sertifikat_tanah");
    expect(missingDocuments.data.errors).toHaveProperty("ktp_pemilik");
    expect(missingDocuments.data.errors).toHaveProperty("imb_pbg");

    const invalidFile = await apiRequest<ProjectResponse>("/api/projects", {
      method: "POST",
      session,
      formData: await createProjectForm(
        design.slug,
        Math.ceil(Number(design.estimasi_biaya) + 1),
        { invalidDocument: "sertifikat_tanah" },
      ),
    });
    expect(invalidFile.status).toBe(422);
    expect(invalidFile.data.errors).toHaveProperty("sertifikat_tanah");

    const insufficientBudget = await apiRequest<ProjectResponse>(
      "/api/projects",
      {
        method: "POST",
        session,
        formData: await createProjectForm(
          design.slug,
          Math.max(1, Number(design.estimasi_biaya) - 1),
        ),
      },
    );
    expect(insufficientBudget.status).toBe(422);
    expect(insufficientBudget.data.errors).toHaveProperty("budget");

    const { count, error } = await admin
      .from("projects")
      .select("id", { count: "exact", head: true })
      .eq("customer_id", session.user.id);
    expect(error).toBeNull();
    expect(count).toBe(0);
  });

  it("B.2 Membuat proyek, menyimpan dokumen ke database dan Storage, serta menghasilkan signed URL", async () => {
    const session = await createCustomerSession();
    const design = await getActiveDesign(session);
    const { projectId, response: projectResponse } = await submitValidProject(
      session,
      design,
    );
    const admin = getTestAdminClient();

    expect(projectResponse.status).toBe("verifikasi_dokumen");
    expect(projectResponse.automationPending).toBeFalsy();

    const { data: project, error: projectError } = await admin
      .from("projects")
      .select("id, customer_id, design_id, alamat_proyek, budget_proyek, status")
      .eq("id", projectId)
      .single();
    expect(projectError).toBeNull();
    expect(project).toMatchObject({
      id: projectId,
      customer_id: session.user.id,
      design_id: design.id,
      alamat_proyek: "Jl. Integration Test No. 42, Bandung",
      status: "verifikasi_dokumen",
    });
    expect(Number(project?.budget_proyek)).toBeGreaterThanOrEqual(
      Number(design.estimasi_biaya),
    );

    const { data: documents, error: documentsError } = await admin
      .from("project_documents")
      .select(
        "id, project_id, jenis_dokumen, nama_dokumen, url, uploaded_by, ukuran_bytes, mime_type, review_status",
      )
      .eq("project_id", projectId);
    expect(documentsError).toBeNull();
    expect(documents).toHaveLength(DOCUMENTS.length);

    for (const document of DOCUMENTS) {
      const savedDocument = documents!.find(
        (item) => item.jenis_dokumen === document.key,
      );
      expect(savedDocument).toMatchObject({
        project_id: projectId,
        uploaded_by: session.user.id,
        mime_type: document.mimeType,
        review_status: "pending",
      });
      expect(savedDocument?.ukuran_bytes).toBeGreaterThan(0);
      expect(savedDocument?.url).toMatch(new RegExp(`^${projectId}/`));

      const { data: storedFile, error: downloadError } = await admin.storage
        .from("project-documents")
        .download(savedDocument!.url);
      expect(downloadError).toBeNull();
      expect(storedFile?.size).toBeGreaterThan(0);
    }

    const firstDocument = documents![0];
    const signedUrlResponse = await apiRequest<{ signedUrl?: string }>(
      `/api/projects/${projectId}/documents/${firstDocument.id}/signed-url`,
      { session },
    );
    expect(signedUrlResponse.status).toBe(200);
    expect(signedUrlResponse.data.signedUrl).toBeTruthy();

    const signedFileResponse = await fetch(signedUrlResponse.data.signedUrl!);
    expect(signedFileResponse.status).toBe(200);
    expect((await signedFileResponse.arrayBuffer()).byteLength).toBeGreaterThan(
      0,
    );
  });

  it("B.3 Membatalkan proyek yang masih dapat dibatalkan dan menghapus row serta file Storage", async () => {
    const session = await createCustomerSession();
    const design = await getActiveDesign(session);
    const { projectId } = await submitValidProject(session, design);
    const admin = getTestAdminClient();

    const { data: documents, error: documentsError } = await admin
      .from("project_documents")
      .select("url")
      .eq("project_id", projectId);
    expect(documentsError).toBeNull();
    expect(documents).toHaveLength(DOCUMENTS.length);

    const cancellation = await apiRequest<{ success?: boolean }>(
      `/api/projects/${projectId}`,
      { method: "DELETE", session },
    );
    expect(cancellation.status).toBe(200);
    expect(cancellation.data.success).toBe(true);

    const { count: projectCount, error: projectError } = await admin
      .from("projects")
      .select("id", { count: "exact", head: true })
      .eq("id", projectId);
    expect(projectError).toBeNull();
    expect(projectCount).toBe(0);

    const { count: documentCount, error: documentError } = await admin
      .from("project_documents")
      .select("id", { count: "exact", head: true })
      .eq("project_id", projectId);
    expect(documentError).toBeNull();
    expect(documentCount).toBe(0);

    const { data: storedFiles, error: storageError } = await admin.storage
      .from("project-documents")
      .list(projectId);
    expect(storageError).toBeNull();
    expect(storedFiles).toEqual([]);
  });
});
