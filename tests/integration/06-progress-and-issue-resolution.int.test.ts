import { afterAll, afterEach, describe, expect, it } from "vitest";
import { assignPengawasToProject } from "@/services/allocation.service";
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
  id?: string;
  message?: string;
  success?: boolean;
  decision?: string;
  status?: string;
  resolutionId?: string;
};

type IssueResolution = {
  issueId: string;
  resolutionId: string;
  initialSolution: string;
};

describe("Tahap F — Verifikasi progress dan resolusi kendala", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function createProjectFixture(prefix: string) {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const supervisor = await createIntegrationUser(cleanup, {
      role: "pengawas",
      isTestUser,
      fullName: `${prefix} Pengawas`,
    });
    const customer = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: `${prefix} Customer`,
    });
    const mandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser,
      fullName: `${prefix} Mandor`,
      mandorStatus: "approved",
      skills: ["Pembangunan rumah"],
    });
    const project = await createIntegrationProject(
      cleanup,
      customer.id,
      "alokasi_mandor_pengawas",
    );

    await assignPengawasToProject(
      adminSession.supabase,
      project.id,
      supervisor.id,
    );

    const [supervisorSession, customerSession, mandorSession] =
      await Promise.all([
        signInWithCredentials(supervisor.email, supervisor.password),
        signInWithCredentials(customer.email, customer.password),
        signInWithCredentials(mandor.email, mandor.password),
      ]);
    activeSessions.push(supervisorSession, customerSession, mandorSession);

    const assignment = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${project.id}/mandors`,
      {
        method: "POST",
        session: supervisorSession,
        body: { mandor_ids: [mandor.id] },
      },
    );
    expect(assignment.status, assignment.rawText).toBe(200);

    const stageCreation = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${project.id}/stages`,
      {
        method: "POST",
        session: supervisorSession,
        body: { template: true },
      },
    );
    expect(stageCreation.status, stageCreation.rawText).toBe(200);

    const admin = getTestAdminClient();
    const { data: stages, error: stagesError } = await admin
      .from("project_stages")
      .select("id, urutan")
      .eq("project_id", project.id)
      .order("urutan");
    if (stagesError || !stages || stages.length !== 6) {
      throw new Error(
        `Could not prepare progress stages: ${stagesError?.message ?? "Expected six stages."}`,
      );
    }

    const { data: subtasks, error: subtasksError } = await admin
      .from("project_subtasks")
      .select("id, bobot, urutan")
      .eq("project_stage_id", stages[0].id)
      .order("urutan");
    if (subtasksError || !subtasks || subtasks.length < 2) {
      throw new Error(
        `Could not prepare progress subtasks: ${subtasksError?.message ?? "Expected at least two subtasks."}`,
      );
    }

    return {
      admin,
      adminSession,
      supervisor,
      supervisorSession,
      customer,
      customerSession,
      mandor,
      mandorSession,
      project,
      stageId: stages[0].id,
      subtasks,
    };
  }

  async function waitForProgressNotification(projectId: string, customerId: string) {
    const admin = getTestAdminClient();
    const deadline = Date.now() + 10_000;

    while (Date.now() < deadline) {
      const { data, error } = await admin
        .from("notifications")
        .select("id, tipe, user_id, project_id")
        .eq("project_id", projectId)
        .eq("user_id", customerId)
        .eq("tipe", "progress_update")
        .limit(1)
        .maybeSingle();

      if (error) {
        throw new Error(`Could not read progress notification: ${error.message}`);
      }
      if (data) return data;

      await new Promise((resolve) => setTimeout(resolve, 200));
    }

    throw new Error("Approval did not create its expected progress notification.");
  }

  async function createKendala(
    fixture: Awaited<ReturnType<typeof createProjectFixture>>,
    description: string,
  ): Promise<string> {
    const response = await apiRequest<ApiResult>(
      `/api/mandor/projects/${fixture.project.id}/kendala`,
      {
        method: "POST",
        session: fixture.mandorSession,
        body: {
          project_stage_id: fixture.stageId,
          project_subtask_id: fixture.subtasks[0].id,
          kategori: "MATERIAL_PERALATAN",
          deskripsi: description,
          kondisi_pekerjaan: "TERHAMBAT_SEBAGIAN",
          dampak_waktu_hari: 2,
          informasi_tambahan: "Pengiriman dijadwalkan ulang.",
        },
      },
    );
    expect(response.status, response.rawText).toBe(201);
    if (!response.data.id) {
      throw new Error("Kendala API response did not include its id.");
    }
    return response.data.id;
  }

  async function proposeResolution(
    fixture: Awaited<ReturnType<typeof createProjectFixture>>,
    issueId: string,
    solution: string,
    existingResolutionId?: string,
  ): Promise<IssueResolution> {
    const response = await apiRequest<ApiResult>(
      `/api/pengawas/kendala/${issueId}/resolution`,
      {
        method: "PUT",
        session: fixture.supervisorSession,
        body: {
          ...(existingResolutionId
            ? { resolution_id: existingResolutionId }
            : {}),
          solusi: solution,
          source: "Pengawas",
          butuh_persetujuan: true,
          alasan_persetujuan: "Penggantian pemasok memerlukan biaya tambahan.",
          dampak_type: "biaya",
          tambahan_biaya: 500000,
          discussion: {
            author: "Pengawas",
            message: "Mohon peninjauan terhadap solusi pengadaan ini.",
          },
          tindak_lanjut:
            "Pengawas sedang mengonfirmasi ketersediaan pemasok pengganti.",
        },
      },
    );
    expect(response.status, response.rawText).toBe(200);
    if (!response.data.resolutionId) {
      throw new Error("Resolution API response did not include its id.");
    }
    return {
      issueId,
      resolutionId: response.data.resolutionId,
      initialSolution: solution,
    };
  }

  it("F.1 Menyetujui dan meminta revisi laporan progress; progres dan notifikasi tersinkron", async () => {
    const fixture = await createProjectFixture("Tahap F Progress");
    const approvedSubtask = fixture.subtasks[0];
    const revisedSubtask = fixture.subtasks[1];

    const approvedSubmission = await apiRequest<ApiResult>(
      `/api/mandor/projects/${fixture.project.id}/progress`,
      {
        method: "POST",
        session: fixture.mandorSession,
        body: {
          project_subtask_id: approvedSubtask.id,
          keterangan: "Pekerjaan awal telah selesai sesuai pemeriksaan lapangan.",
        },
      },
    );
    expect(approvedSubmission.status, approvedSubmission.rawText).toBe(201);
    if (!approvedSubmission.data.id) {
      throw new Error("Approved progress response did not include a report id.");
    }

    const revisedSubmission = await apiRequest<ApiResult>(
      `/api/mandor/projects/${fixture.project.id}/progress`,
      {
        method: "POST",
        session: fixture.mandorSession,
        body: {
          project_subtask_id: revisedSubtask.id,
          keterangan: "Pemasangan perlu diperiksa ulang sebelum dilanjutkan.",
        },
      },
    );
    expect(revisedSubmission.status, revisedSubmission.rawText).toBe(201);
    if (!revisedSubmission.data.id) {
      throw new Error("Revised progress response did not include a report id.");
    }

    const approval = await apiRequest<ApiResult>(
      `/api/pengawas/reports/${approvedSubmission.data.id}`,
      {
        method: "PATCH",
        session: fixture.supervisorSession,
        body: {
          decision: "Disetujui",
          feedback: "Pekerjaan sudah sesuai spesifikasi.",
        },
      },
    );
    expect(approval.status, approval.rawText).toBe(200);
    expect(approval.data).toMatchObject({
      success: true,
      decision: "Disetujui",
    });

    const { data: approvedReport, error: approvedReportError } =
      await fixture.admin
        .from("progress_reports")
        .select("status, keputusan, verified_by, feedback")
        .eq("id", approvedSubmission.data.id)
        .single();
    expect(approvedReportError).toBeNull();
    expect(approvedReport).toMatchObject({
      status: "verified",
      keputusan: "disetujui",
      verified_by: fixture.supervisor.id,
      feedback: "Pekerjaan sudah sesuai spesifikasi.",
    });

    const { data: completedSubtask, error: completedSubtaskError } =
      await fixture.admin
        .from("project_subtasks")
        .select("selesai")
        .eq("id", approvedSubtask.id)
        .single();
    expect(completedSubtaskError).toBeNull();
    expect(completedSubtask?.selesai).toBe(true);

    const { data: stage, error: stageError } = await fixture.admin
      .from("project_stages")
      .select("progress_percentage, status")
      .eq("id", fixture.stageId)
      .single();
    expect(stageError).toBeNull();
    expect(stage?.progress_percentage).toBe(25);
    expect(stage?.status).toBe("berjalan");

    const { data: overallProgress, error: overallProgressError } =
      await fixture.admin.rpc("get_project_overall_progress", {
        pid: fixture.project.id,
      });
    expect(overallProgressError).toBeNull();
      expect(Number(overallProgress)).toBeCloseTo(4.17, 2);

    const notification = await waitForProgressNotification(
      fixture.project.id,
      fixture.customer.id,
    );
    expect(notification).toMatchObject({
      tipe: "progress_update",
      user_id: fixture.customer.id,
      project_id: fixture.project.id,
    });

    const invalidRejection = await apiRequest<ApiResult>(
      `/api/pengawas/reports/${revisedSubmission.data.id}`,
      {
        method: "PATCH",
        session: fixture.supervisorSession,
        body: { decision: "Perlu revisi", feedback: "No" },
      },
    );
    expect(invalidRejection.status).toBe(422);

    const rejection = await apiRequest<ApiResult>(
      `/api/pengawas/reports/${revisedSubmission.data.id}`,
      {
        method: "PATCH",
        session: fixture.supervisorSession,
        body: {
          decision: "Perlu revisi",
          feedback: "Periksa ulang kualitas pemasangan.",
        },
      },
    );
    expect(rejection.status, rejection.rawText).toBe(200);

    const { data: revisedReport, error: revisedReportError } =
      await fixture.admin
        .from("progress_reports")
        .select("status, feedback, verified_by")
        .eq("id", revisedSubmission.data.id)
        .single();
    expect(revisedReportError).toBeNull();
    expect(revisedReport).toMatchObject({
      status: "rejected",
      feedback: "Periksa ulang kualitas pemasangan.",
      verified_by: fixture.supervisor.id,
    });

    const { data: stillOpenSubtask, error: openSubtaskError } =
      await fixture.admin
        .from("project_subtasks")
        .select("selesai")
        .eq("id", revisedSubtask.id)
        .single();
    expect(openSubtaskError).toBeNull();
    expect(stillOpenSubtask?.selesai).toBe(false);

    const { data: unchangedStage, error: unchangedStageError } =
      await fixture.admin
        .from("project_stages")
        .select("progress_percentage")
        .eq("id", fixture.stageId)
        .single();
    expect(unchangedStageError).toBeNull();
    expect(unchangedStage?.progress_percentage).toBe(25);

    const mandorDetail = await apiRequest<{
      progressReports: Array<{ id: string; review: string }>;
    }>(`/api/mandor/projects/${fixture.project.id}`, {
      session: fixture.mandorSession,
    });
    expect(mandorDetail.status).toBe(200);
    expect(
      mandorDetail.data.progressReports.find(
        (report) => report.id === revisedSubmission.data.id,
      )?.review,
    ).toBe("Perlu revisi");
  }, 60_000);

  it("F.2 Pengawas mengusulkan resolusi; keputusan customer menyetujui atau meminta diskusi", async () => {
    const fixture = await createProjectFixture("Tahap F Resolusi");
    const approvedIssueId = await createKendala(
      fixture,
      "Material utama mengalami keterlambatan pengiriman.",
    );
    const rejectedIssueId = await createKendala(
      fixture,
      "Peralatan kerja belum tersedia di lokasi.",
    );

    const firstResolution = await proposeResolution(
      fixture,
      approvedIssueId,
      "Mengganti pemasok agar material segera dikirim.",
    );
    await proposeResolution(
      fixture,
      approvedIssueId,
      "Menggunakan pemasok lokal untuk mempercepat pengiriman.",
      firstResolution.resolutionId,
    );

    const { data: updatedResolution, error: updatedResolutionError } =
      await fixture.admin
        .from("issue_resolutions")
        .select("id, solusi, status, butuh_persetujuan, persetujuan_customer")
        .eq("id", firstResolution.resolutionId)
        .single();
    expect(updatedResolutionError).toBeNull();
    expect(updatedResolution).toMatchObject({
      id: firstResolution.resolutionId,
      solusi: "Menggunakan pemasok lokal untuk mempercepat pengiriman.",
      status: "Menunggu approval customer",
      butuh_persetujuan: true,
      persetujuan_customer: "menunggu",
    });

    const { data: initialDiscussions, error: initialDiscussionsError } =
      await fixture.admin
        .from("resolution_discussions")
        .select("penulis, pesan")
        .eq("resolution_id", firstResolution.resolutionId);
    expect(initialDiscussionsError).toBeNull();
    expect(initialDiscussions).toHaveLength(2);
    expect(initialDiscussions?.every((entry) => entry.penulis === "Pengawas"))
      .toBe(true);

    const { data: reviewedIssue, error: reviewedIssueError } =
      await fixture.admin
        .from("kendala")
        .select("status, tindak_lanjut")
        .eq("id", approvedIssueId)
        .single();
    expect(reviewedIssueError).toBeNull();
    expect(reviewedIssue?.status).toBe("reviewed");
    expect(reviewedIssue?.tindak_lanjut).toBe(
      "Pengawas sedang mengonfirmasi ketersediaan pemasok pengganti.",
    );

    const approval = await apiRequest<ApiResult>(
      `/api/projects/${fixture.project.id}/resolutions/${firstResolution.resolutionId}/decision`,
      {
        method: "POST",
        session: fixture.customerSession,
        body: { decision: "approve" },
      },
    );
    expect(approval.status, approval.rawText).toBe(200);
    expect(approval.data.status).toBe("Ditindaklanjuti");

    const { data: approvedResolution, error: approvedResolutionError } =
      await fixture.admin
        .from("issue_resolutions")
        .select("status, persetujuan_customer, umpan_balik_customer")
        .eq("id", firstResolution.resolutionId)
        .single();
    expect(approvedResolutionError).toBeNull();
    expect(approvedResolution).toMatchObject({
      status: "Ditindaklanjuti",
      persetujuan_customer: "disetujui",
      umpan_balik_customer: "Usulan disetujui customer.",
    });

    const { data: resolvedIssue, error: resolvedIssueError } =
      await fixture.admin
        .from("kendala")
        .select("status")
        .eq("id", approvedIssueId)
        .single();
    expect(resolvedIssueError).toBeNull();
    expect(resolvedIssue?.status).toBe("resolved");

    const secondResolution = await proposeResolution(
      fixture,
      rejectedIssueId,
      "Menyewa peralatan dari penyedia lokal untuk sementara.",
    );
    const invalidDecision = await apiRequest<ApiResult>(
      `/api/projects/${fixture.project.id}/resolutions/${secondResolution.resolutionId}/decision`,
      {
        method: "POST",
        session: fixture.customerSession,
        body: { decision: "reject", feedback: "No" },
      },
    );
    expect(invalidDecision.status).toBe(422);

    const rejectionFeedback =
      "Usulan biaya belum sesuai anggaran proyek.";
    const rejection = await apiRequest<ApiResult>(
      `/api/projects/${fixture.project.id}/resolutions/${secondResolution.resolutionId}/decision`,
      {
        method: "POST",
        session: fixture.customerSession,
        body: { decision: "reject", feedback: rejectionFeedback },
      },
    );
    expect(rejection.status, rejection.rawText).toBe(200);
    expect(rejection.data.status).toBe("Diskusi dengan pengawas");

    const { data: rejectedResolution, error: rejectedResolutionError } =
      await fixture.admin
        .from("issue_resolutions")
        .select("status, persetujuan_customer, umpan_balik_customer")
        .eq("id", secondResolution.resolutionId)
        .single();
    expect(rejectedResolutionError).toBeNull();
    expect(rejectedResolution).toMatchObject({
      status: "Diskusi dengan pengawas",
      persetujuan_customer: "ditolak",
      umpan_balik_customer: rejectionFeedback,
    });

    const { data: discussionRows, error: discussionRowsError } =
      await fixture.admin
        .from("resolution_discussions")
        .select("penulis, pesan")
        .eq("resolution_id", secondResolution.resolutionId);
    expect(discussionRowsError).toBeNull();
    expect(discussionRows).toContainEqual({
      penulis: "Customer",
      pesan: rejectionFeedback,
    });

    const { data: stillReviewedIssue, error: stillReviewedIssueError } =
      await fixture.admin
        .from("kendala")
        .select("status")
        .eq("id", rejectedIssueId)
        .single();
    expect(stillReviewedIssueError).toBeNull();
    expect(stillReviewedIssue?.status).toBe("reviewed");
  });
});
