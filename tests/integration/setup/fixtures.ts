import crypto from "node:crypto";
import { readFile } from "node:fs/promises";
import path from "node:path";
import type { Database } from "@/types/database.types";
import { getTestAdminClient } from "./supabase-clients";
import type { IntegrationCleanupTracker } from "./cleanup";

export type IntegrationFixtureRole = "customer" | "pengawas" | "mandor";

export async function createIntegrationUser(
  cleanup: IntegrationCleanupTracker,
  options: {
    role: IntegrationFixtureRole;
    isTestUser: boolean;
    fullName: string;
    mandorStatus?: "pending" | "approved";
    skills?: string[];
  },
): Promise<{ id: string; email: string; password: string }> {
  const admin = getTestAdminClient();
  const suffix = crypto.randomUUID();
  const email = `integration-${options.role}-${suffix}@way2home.test`;
  const password = `${crypto.randomUUID()}Aa1!`;
  const { data: created, error: createError } =
    await admin.auth.admin.createUser({
      email,
      password,
      email_confirm: true,
      user_metadata: { full_name: options.fullName },
    });

  if (createError || !created.user) {
    throw new Error(
      `Could not create temporary ${options.role} user: ${createError?.message ?? "No user returned."}`,
    );
  }

  const userId = created.user.id;
  cleanup.trackUser(userId);

  const { error: profileError } = await admin.from("profiles").upsert({
    id: userId,
    full_name: options.fullName,
    role: options.role,
    is_test_user: options.isTestUser,
  });
  if (profileError) {
    throw new Error(`Could not create temporary profile: ${profileError.message}`);
  }

  if (options.role === "pengawas") {
    const { error } = await admin.from("pengawas_profiles").upsert({
      id: userId,
      aktif: true,
      spesialisasi: "Pembangunan rumah",
    });
    if (error) {
      throw new Error(`Could not create supervisor profile: ${error.message}`);
    }
  }

  if (options.role === "mandor") {
    const { error } = await admin.from("mandor_profiles").upsert({
      id: userId,
      status: options.mandorStatus ?? "approved",
      keahlian: options.skills ?? ["Pembangunan rumah"],
      pengalaman_tahun: 3,
      area_kerja: "Bandung",
      ringkasan_pengalaman: "Mandor fixture untuk integration testing.",
      proyek_sebelumnya: "Proyek fixture integration testing.",
    });
    if (error) {
      throw new Error(`Could not create foreman profile: ${error.message}`);
    }
  }

  return { id: userId, email, password };
}

export async function getProfileTestMode(userId: string): Promise<boolean> {
  const { data, error } = await getTestAdminClient()
    .from("profiles")
    .select("is_test_user")
    .eq("id", userId)
    .single();

  if (error || !data) {
    throw new Error(`Could not read profile test mode: ${error?.message}`);
  }
  return data.is_test_user;
}

export async function createIntegrationProject(
  cleanup: IntegrationCleanupTracker,
  customerId: string,
  status: Database["public"]["Enums"]["project_status"],
): Promise<{ id: string; designId: string; estimatedCost: number }> {
  const admin = getTestAdminClient();
  const { data: design, error: designError } = await admin
    .from("designs")
    .select("id, estimasi_biaya")
    .eq("is_active", true)
    .limit(1)
    .single();

  if (designError || !design) {
    throw new Error(`No active design available for fixtures: ${designError?.message}`);
  }

  const estimatedCost = Number(design.estimasi_biaya);
  if (!Number.isFinite(estimatedCost) || estimatedCost <= 0) {
    throw new Error("Active design must have a positive estimated cost.");
  }

  const { data: project, error: projectError } = await admin
    .from("projects")
    .insert({
      customer_id: customerId,
      design_id: design.id,
      alamat_proyek: `Integration fixture ${crypto.randomUUID()}`,
      budget_proyek: Math.ceil(estimatedCost),
      status,
    })
    .select("id")
    .single();

  if (projectError || !project) {
    throw new Error(`Could not create project fixture: ${projectError?.message}`);
  }
  cleanup.trackProject(project.id);

  return { id: project.id, designId: design.id, estimatedCost };
}

export async function addRequiredProjectDocuments(
  cleanup: IntegrationCleanupTracker,
  projectId: string,
  uploadedBy: string,
): Promise<Array<{ id: string; jenis_dokumen: string }>> {
  const admin = getTestAdminClient();
  const assets = [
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
  ] as const;
  const documents: Array<{ id: string; jenis_dokumen: string }> = [];

  for (const asset of assets) {
    const content = await readFile(
      path.join(
        process.cwd(),
        "public",
        "test-assets",
        "documents",
        asset.filename,
      ),
    );
    const extension = path.extname(asset.filename);
    const storagePath = `${projectId}/${asset.key}-${crypto.randomUUID()}${extension}`;
    cleanup.trackStorageObject("project-documents", storagePath);

    const { error: uploadError } = await admin.storage
      .from("project-documents")
      .upload(storagePath, new Uint8Array(content), {
        contentType: asset.mimeType,
        upsert: false,
      });
    if (uploadError) {
      throw new Error(`Could not upload fixture document: ${uploadError.message}`);
    }

    const { data: document, error: insertError } = await admin
      .from("project_documents")
      .insert({
        project_id: projectId,
        jenis_dokumen: asset.key,
        nama_dokumen: asset.filename,
        url: storagePath,
        uploaded_by: uploadedBy,
        ukuran_bytes: content.byteLength,
        mime_type: asset.mimeType,
        review_status: "pending",
      })
      .select("id, jenis_dokumen")
      .single();

    if (insertError || !document) {
      throw new Error(`Could not create document fixture: ${insertError?.message}`);
    }
    documents.push(document);
  }

  return documents;
}
