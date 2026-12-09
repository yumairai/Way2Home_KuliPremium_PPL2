import crypto from "node:crypto";
import { afterAll, afterEach, describe, expect, it } from "vitest";
import {
  signInAsRole,
  signInWithCredentials,
  type AuthenticatedSession,
} from "./setup/auth-session";
import { apiRequest } from "./setup/api-client";
import { IntegrationCleanupTracker } from "./setup/cleanup";
import {
  addRequiredProjectDocuments,
  createIntegrationProject,
  createIntegrationUser,
  getProfileTestMode,
} from "./setup/fixtures";
import { getTestAdminClient } from "./setup/supabase-clients";

type VerificationQueueResponse = {
  requests?: Array<{
    id: string;
    documents: Array<{
      id: string;
      name: string;
      status: string;
      dataUrl: string;
    }>;
  }>;
};

type ApiResult = {
  message?: string;
  success?: boolean;
};

describe("Tahap C — Admin Verification (Supabase Testing nyata)", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function createReviewFixture() {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const customer = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: "Customer Admin Review Fixture",
    });
    const customerSession = await signInWithCredentials(
      customer.email,
      customer.password,
    );
    activeSessions.push(customerSession);

    const project = await createIntegrationProject(
      cleanup,
      customer.id,
      "verifikasi_dokumen",
    );
    const documents = await addRequiredProjectDocuments(
      cleanup,
      project.id,
      customer.id,
    );
    return { adminSession, customerSession, customer, project, documents };
  }

  it("C.1 Antrean review hanya dapat diakses admin dan memuat proyek beserta signed URL dokumen", async () => {
    const fixture = await createReviewFixture();

    const forbidden = await apiRequest<ApiResult>(
      "/api/admin/document-verification",
      { session: fixture.customerSession },
    );
    expect(forbidden.status).toBe(403);

    const response = await apiRequest<VerificationQueueResponse>(
      "/api/admin/document-verification",
      { session: fixture.adminSession },
    );
    expect(response.status).toBe(200);

    const request = response.data.requests?.find(
      (item) => item.id === fixture.project.id,
    );
    expect(request).toBeDefined();
    expect(request?.documents).toHaveLength(fixture.documents.length);
    expect(request?.documents.every((document) => Boolean(document.dataUrl))).toBe(
      true,
    );
    expect(request?.documents.every((document) => document.status === "Menunggu"))
      .toBe(true);
  });

  it("C.2 Admin menyetujui seluruh dokumen dan proyek masuk tahap alokasi tim", async () => {
    const fixture = await createReviewFixture();
    const admin = getTestAdminClient();

    const invalidReview = await apiRequest<ApiResult>(
      `/api/admin/document-verification/${fixture.project.id}`,
      {
        method: "PATCH",
        session: fixture.adminSession,
        body: {
          decisions: [
            { id: crypto.randomUUID(), status: "Disetujui" },
          ],
          adminNote: "",
        },
      },
    );
    expect(invalidReview.status).toBe(400);

    const approval = await apiRequest<ApiResult>(
      `/api/admin/document-verification/${fixture.project.id}`,
      {
        method: "PATCH",
        session: fixture.adminSession,
        body: {
          decisions: fixture.documents.map((document) => ({
            id: document.id,
            status: "Disetujui",
          })),
          adminNote: "",
        },
      },
    );
    expect(approval.status).toBe(200);
    expect(approval.data.success).toBe(true);

    const { data: project, error: projectError } = await admin
      .from("projects")
      .select("status")
      .eq("id", fixture.project.id)
      .single();
    expect(projectError).toBeNull();
    expect(project?.status).toBe("alokasi_mandor_pengawas");

    const { data: documents, error: documentsError } = await admin
      .from("project_documents")
      .select("id, review_status, catatan")
      .eq("project_id", fixture.project.id);
    expect(documentsError).toBeNull();
    expect(documents).toHaveLength(fixture.documents.length);
    expect(documents?.every((document) => document.review_status === "approved"))
      .toBe(true);
    expect(documents?.every((document) => document.catatan === null)).toBe(true);
  });

  it("C.3 Admin menolak dokumen dengan catatan dan proyek kembali ke revisi", async () => {
    const fixture = await createReviewFixture();
    const admin = getTestAdminClient();
    const rejectedDocument = fixture.documents[0];
    const rejectionNote = "Dokumen sertifikat perlu diperbarui.";

    const rejection = await apiRequest<ApiResult>(
      `/api/admin/document-verification/${fixture.project.id}`,
      {
        method: "PATCH",
        session: fixture.adminSession,
        body: {
          decisions: fixture.documents.map((document) => ({
            id: document.id,
            status: document.id === rejectedDocument.id ? "Ditolak" : "Disetujui",
          })),
          adminNote: rejectionNote,
        },
      },
    );
    expect(rejection.status).toBe(200);

    const { data: project, error: projectError } = await admin
      .from("projects")
      .select("status")
      .eq("id", fixture.project.id)
      .single();
    expect(projectError).toBeNull();
    expect(project?.status).toBe("revisi_dokumen");

    const { data: document, error: documentError } = await admin
      .from("project_documents")
      .select("review_status, catatan")
      .eq("id", rejectedDocument.id)
      .single();
    expect(documentError).toBeNull();
    expect(document?.review_status).toBe("rejected");
    expect(document?.catatan).toBe(rejectionNote);
  });
});
