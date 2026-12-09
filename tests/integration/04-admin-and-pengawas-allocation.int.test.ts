import crypto from "node:crypto";
import { afterAll, afterEach, describe, expect, it } from "vitest";
import { finalizeProjectStaffing, assignPengawasToProject } from "@/services/allocation.service";
import {
  signInAsRole,
  signInWithCredentials,
  type AuthenticatedSession,
} from "./setup/auth-session";
import { apiRequest } from "./setup/api-client";
import { IntegrationCleanupTracker } from "./setup/cleanup";
import {
  createIntegrationProject,
  createIntegrationUser,
  getProfileTestMode,
} from "./setup/fixtures";
import { getTestAdminClient } from "./setup/supabase-clients";

type ApiResult = {
  message?: string;
  success?: boolean;
  assigned?: number;
  skipped?: number;
  applications?: Array<{ id: string; status: string; cvUrl: string }>;
  application?: { id: string; status: string; cvUrl: string };
};

describe("Tahap D — Admin dan Pengawas melakukan alokasi", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function registerTemporaryMandor() {
    const email = `mandor-phase-d-${crypto.randomUUID()}@way2home.test`;
    const password = `${crypto.randomUUID()}Aa1!`;
    const formData = new FormData();
    formData.set("name", "Mandor Pendaftar Integration");
    formData.set("email", email);
    formData.set("phone", "08123456789");
    formData.set("password", password);
    formData.set("expertise", "Pembangunan rumah");
    formData.set("experience", "5");
    formData.set("area", "Bandung");
    formData.set("skills", "Struktur dan pondasi,Finishing");
    formData.set(
      "experienceSummary",
      "Berpengalaman mengelola pekerjaan konstruksi rumah.",
    );
    formData.set("previousProjects", "Pembangunan rumah tinggal di Bandung.");
    formData.set("terms", "true");
    formData.append(
      "cv",
      new Blob(
        [
          new TextEncoder().encode(
            "%PDF-1.4\nIntegration test CV fixture\n%%EOF",
          ),
        ],
        { type: "application/pdf" },
      ),
      "integration-cv.pdf",
    );

    const response = await apiRequest<ApiResult>("/api/mandor/register", {
      method: "POST",
      formData,
    });
    expect(response.status, response.rawText).toBe(201);
    expect(response.data.success).toBe(true);

    const admin = getTestAdminClient();
    let mandorId: string | undefined;
    for (let page = 1; page <= 20 && !mandorId; page += 1) {
      const { data, error } = await admin.auth.admin.listUsers({
        page,
        perPage: 1000,
      });
      if (error) {
        throw new Error(`Could not locate registered mandor: ${error.message}`);
      }
      mandorId = data.users.find((user) => user.email === email)?.id;
      if (data.users.length < 1000) break;
    }

    if (!mandorId) {
      throw new Error("Registered mandor was not found in Supabase Auth.");
    }
    cleanup.trackUser(mandorId);

    const { data: mandorProfile, error: profileError } = await admin
      .from("mandor_profiles")
      .select("cv_path")
      .eq("id", mandorId)
      .single();
    expect(profileError).toBeNull();
    expect(mandorProfile?.cv_path).toBeTruthy();
    cleanup.trackStorageObject("mandor-cvs", mandorProfile!.cv_path!);

    return { id: mandorId, email, cvPath: mandorProfile!.cv_path! };
  }

  it("D.1 Pendaftaran mandor menyimpan akun, profil pending, dan CV; admin dapat menyetujui", async () => {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const candidate = await registerTemporaryMandor();
    const admin = getTestAdminClient();

    const { data: profile, error: profileError } = await admin
      .from("profiles")
      .select("role, full_name")
      .eq("id", candidate.id)
      .single();
    expect(profileError).toBeNull();
    expect(profile?.role).toBe("mandor");

    const { data: mandorProfile, error: mandorProfileError } = await admin
      .from("mandor_profiles")
      .select("status, cv_path, keahlian")
      .eq("id", candidate.id)
      .single();
    expect(mandorProfileError).toBeNull();
    expect(mandorProfile?.status).toBe("pending");
    expect(mandorProfile?.keahlian[0]).toBe("Pembangunan rumah");

    const { data: cv, error: cvError } = await admin.storage
      .from("mandor-cvs")
      .download(candidate.cvPath);
    expect(cvError).toBeNull();
    expect(cv?.size).toBeGreaterThan(0);

    const queue = await apiRequest<ApiResult>("/api/admin/mandor-verification", {
      session: adminSession,
    });
    expect(queue.status).toBe(200);
    expect(queue.data.applications?.some((item) => item.id === candidate.id)).toBe(
      true,
    );

    const detail = await apiRequest<ApiResult>(
      `/api/admin/mandor-verification/${candidate.id}`,
      { session: adminSession },
    );
    expect(detail.status).toBe(200);
    expect(detail.data.application?.cvUrl).toBeTruthy();

    const missingReason = await apiRequest<ApiResult>(
      `/api/admin/mandor-verification/${candidate.id}`,
      {
        method: "PATCH",
        session: adminSession,
        body: { decision: "reject" },
      },
    );
    expect(missingReason.status).toBe(400);

    const { data: stillPending, error: pendingError } = await admin
      .from("mandor_profiles")
      .select("status")
      .eq("id", candidate.id)
      .single();
    expect(pendingError).toBeNull();
    expect(stillPending?.status).toBe("pending");

    const approval = await apiRequest<ApiResult>(
      `/api/admin/mandor-verification/${candidate.id}`,
      {
        method: "PATCH",
        session: adminSession,
        body: { decision: "approve" },
      },
    );
    expect(approval.status).toBe(200);
    expect(approval.data.success).toBe(true);

    const { data: approved, error: approvedError } = await admin
      .from("mandor_profiles")
      .select("status, verified_by, verified_at, catatan_verifikasi")
      .eq("id", candidate.id)
      .single();
    expect(approvedError).toBeNull();
    expect(approved).toMatchObject({
      status: "approved",
      verified_by: adminSession.user.id,
      catatan_verifikasi: null,
    });
    expect(approved?.verified_at).toBeTruthy();
  });

  it("D.2 Penolakan mandor memerlukan alasan lalu menghapus akun, profil, dan CV", async () => {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const candidate = await registerTemporaryMandor();
    const admin = getTestAdminClient();
    const reason = "Dokumen pengalaman belum memenuhi persyaratan.";

    const rejection = await apiRequest<ApiResult>(
      `/api/admin/mandor-verification/${candidate.id}`,
      {
        method: "PATCH",
        session: adminSession,
        body: { decision: "reject", reason },
      },
    );
    expect(rejection.status).toBe(200);
    expect(rejection.data.success).toBe(true);

    const [{ count: profileCount, error: profileError }, { count: mandorCount, error: mandorError }] =
      await Promise.all([
        admin
          .from("profiles")
          .select("id", { count: "exact", head: true })
          .eq("id", candidate.id),
        admin
          .from("mandor_profiles")
          .select("id", { count: "exact", head: true })
          .eq("id", candidate.id),
      ]);
    expect(profileError).toBeNull();
    expect(mandorError).toBeNull();
    expect(profileCount).toBe(0);
    expect(mandorCount).toBe(0);

    const { data: authUser, error: authError } =
      await admin.auth.admin.getUserById(candidate.id);
    expect(authError).not.toBeNull();
    expect(authUser.user).toBeNull();

    const { data: remainingFiles, error: storageError } = await admin.storage
      .from("mandor-cvs")
      .list(candidate.id);
    expect(storageError).toBeNull();
    expect(remainingFiles).toEqual([]);
  });

  it("D.3 Admin mengalokasikan pengawas, pengawas menugaskan mandor, lalu kontrak draft terbentuk", async () => {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const supervisor = await createIntegrationUser(cleanup, {
      role: "pengawas",
      isTestUser,
      fullName: "Pengawas Allocation Integration",
    });
    const supervisorSession = await signInWithCredentials(
      supervisor.email,
      supervisor.password,
    );
    activeSessions.push(supervisorSession);

    const customerOne = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: "Customer Allocation One",
    });
    const customerTwo = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: "Customer Allocation Two",
    });
    const projectOne = await createIntegrationProject(
      cleanup,
      customerOne.id,
      "alokasi_mandor_pengawas",
    );
    const projectTwo = await createIntegrationProject(
      cleanup,
      customerTwo.id,
      "alokasi_mandor_pengawas",
    );
    const mandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser,
      fullName: "Mandor Allocation Integration",
      mandorStatus: "approved",
      skills: ["Pembangunan rumah"],
    });
    const pendingMandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser,
      fullName: "Mandor Pending Allocation Integration",
      mandorStatus: "pending",
      skills: ["Pembangunan rumah"],
    });
    const admin = getTestAdminClient();

    await assignPengawasToProject(
      adminSession.supabase,
      projectOne.id,
      supervisor.id,
    );

    const { data: assignedProject, error: assignedProjectError } = await admin
      .from("projects")
      .select("pengawas_id, status")
      .eq("id", projectOne.id)
      .single();
    expect(assignedProjectError).toBeNull();
    expect(assignedProject).toMatchObject({
      pengawas_id: supervisor.id,
      status: "alokasi_mandor_pengawas",
    });

    await expect(
      assignPengawasToProject(
        adminSession.supabase,
        projectOne.id,
        supervisor.id,
      ),
    ).rejects.toMatchObject({ status: 409 });
    await expect(
      assignPengawasToProject(
        adminSession.supabase,
        projectTwo.id,
        supervisor.id,
      ),
    ).rejects.toMatchObject({ status: 409 });

    const adminNotification = await apiRequest<ApiResult>(
      `/api/projects/${projectOne.id}/team-notifications`,
      {
        method: "POST",
        session: adminSession,
        body: { event: "admin-assignment" },
      },
    );
    expect(adminNotification.status).toBe(200);

    const pendingMandorAssignment = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${projectOne.id}/mandors`,
      {
        method: "POST",
        session: supervisorSession,
        body: { mandor_ids: [pendingMandor.id] },
      },
    );
    expect(pendingMandorAssignment.status).toBe(409);

    const mandorAssignment = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${projectOne.id}/mandors`,
      {
        method: "POST",
        session: supervisorSession,
        body: { mandor_ids: [mandor.id] },
      },
    );
    expect(mandorAssignment.status).toBe(200);
    expect(mandorAssignment.data).toMatchObject({
      success: true,
      assigned: 1,
      skipped: 0,
    });

    const { data: assignment, error: assignmentError } = await admin
      .from("project_mandors")
      .select("project_id, mandor_id, assigned_by")
      .eq("project_id", projectOne.id)
      .eq("mandor_id", mandor.id)
      .single();
    expect(assignmentError).toBeNull();
    expect(assignment).toMatchObject({
      project_id: projectOne.id,
      mandor_id: mandor.id,
      assigned_by: supervisor.id,
    });

    await finalizeProjectStaffing(supervisorSession.supabase, projectOne.id);

    const { data: finalizedProject, error: finalizedProjectError } = await admin
      .from("projects")
      .select("status")
      .eq("id", projectOne.id)
      .single();
    expect(finalizedProjectError).toBeNull();
    expect(finalizedProject?.status).toBe("finalisasi_kontrak");

    const { data: contract, error: contractError } = await admin
      .from("contracts")
      .select("status")
      .eq("project_id", projectOne.id)
      .single();
    expect(contractError).toBeNull();
    expect(contract?.status).toBe("draft");

    const finalNotification = await apiRequest<ApiResult>(
      `/api/projects/${projectOne.id}/team-notifications`,
      {
        method: "POST",
        session: supervisorSession,
        body: { event: "staffing-finalized" },
      },
    );
    expect(finalNotification.status).toBe(200);

    const { data: notifications, error: notificationsError } = await admin
      .from("notifications")
      .select("tipe")
      .eq("project_id", projectOne.id)
      .eq("user_id", customerOne.id);
    expect(notificationsError).toBeNull();
    expect(notifications?.some((item) => item.tipe === "team_assigned")).toBe(
      true,
    );
    expect(notifications?.some((item) => item.tipe === "contract_ready")).toBe(
      true,
    );
  });
});
