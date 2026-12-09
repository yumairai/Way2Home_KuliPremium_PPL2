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
  created?: boolean;
  source?: string;
  assigned?: number;
  skipped?: number;
};

type MandorProjectResult = {
  id: string;
  milestones: Array<{
    id: string;
    subtasks: Array<{ id: string }>;
  }>;
  progressReports: Array<{ id: string; review: string }>;
  issueReports: Array<{ id: string; status: string }>;
  notes: Array<{ id: string; note: string }>;
};

describe("Tahap E — Pengawas dan Mandor mengelola progres proyek", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function createSupervisorProject(fullName: string) {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const supervisor = await createIntegrationUser(cleanup, {
      role: "pengawas",
      isTestUser,
      fullName: `${fullName} Pengawas`,
    });
    const customer = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: `${fullName} Customer`,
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

    const supervisorSession = await signInWithCredentials(
      supervisor.email,
      supervisor.password,
    );
    activeSessions.push(supervisorSession);

    return { adminSession, supervisor, supervisorSession, project, isTestUser };
  }

  it("E.1 Pengawas mengatur tahapan dan catatan proyek; Mandor melaporkan progres dan kendala", async () => {
    const fixture = await createSupervisorProject("Tahap E Template");
    const mandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser: fixture.isTestUser,
      fullName: "Mandor Tahap E",
      mandorStatus: "approved",
      skills: ["Pembangunan rumah"],
    });
    const unassignedMandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser: fixture.isTestUser,
      fullName: "Mandor Tanpa Penugasan Tahap E",
      mandorStatus: "approved",
    });
    const mandorSession = await signInWithCredentials(
      mandor.email,
      mandor.password,
    );
    const unassignedMandorSession = await signInWithCredentials(
      unassignedMandor.email,
      unassignedMandor.password,
    );
    activeSessions.push(mandorSession, unassignedMandorSession);

    const availableMandors = await apiRequest<Array<{ id: string }>>(
      "/api/pengawas/mandors",
      { session: fixture.supervisorSession },
    );
    expect(availableMandors.status).toBe(200);
    expect(availableMandors.data.some((item) => item.id === mandor.id)).toBe(
      true,
    );

    const assignment = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${fixture.project.id}/mandors`,
      {
        method: "POST",
        session: fixture.supervisorSession,
        body: { mandor_ids: [mandor.id] },
      },
    );
    expect(assignment.status).toBe(200);
    expect(assignment.data).toMatchObject({
      success: true,
      assigned: 1,
      skipped: 0,
    });

    const supervisorProject = await apiRequest<{ id: string }>(
      `/api/pengawas/projects/${fixture.project.id}`,
      { session: fixture.supervisorSession },
    );
    expect(supervisorProject.status).toBe(200);
    expect(supervisorProject.data.id).toBe(fixture.project.id);

    const mandorProjects = await apiRequest<MandorProjectResult[]>(
      "/api/mandor/projects",
      { session: mandorSession },
    );
    expect(mandorProjects.status).toBe(200);
    expect(mandorProjects.data.some((item) => item.id === fixture.project.id))
      .toBe(true);

    const mandorProject = await apiRequest<MandorProjectResult>(
      `/api/mandor/projects/${fixture.project.id}`,
      { session: mandorSession },
    );
    expect(mandorProject.status).toBe(200);
    expect(mandorProject.data.id).toBe(fixture.project.id);

    const unassignedDetail = await apiRequest<ApiResult>(
      `/api/mandor/projects/${fixture.project.id}`,
      { session: unassignedMandorSession },
    );
    expect(unassignedDetail.status).toBe(404);

    const templateStages = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${fixture.project.id}/stages`,
      {
        method: "POST",
        session: fixture.supervisorSession,
        body: { template: true },
      },
    );
    expect(templateStages.status).toBe(200);
    expect(templateStages.data).toMatchObject({
      created: true,
      source: "template",
    });

    const admin = getTestAdminClient();
    const { data: stages, error: stagesError } = await admin
      .from("project_stages")
      .select("id, urutan, nama_tahap")
      .eq("project_id", fixture.project.id)
      .order("urutan");
    expect(stagesError).toBeNull();
    expect(stages).toHaveLength(6);
    expect(stages?.map((stage) => stage.urutan)).toEqual([1, 2, 3, 4, 5, 6]);

    const stageIds = (stages ?? []).map((stage) => stage.id);
    const { data: subtasks, error: subtasksError } = await admin
      .from("project_subtasks")
      .select("id, project_stage_id, selesai")
      .in("project_stage_id", stageIds);
    expect(subtasksError).toBeNull();
    expect(subtasks).toHaveLength(24);
    expect(subtasks?.every((subtask) => !subtask.selesai)).toBe(true);

    const duplicateStages = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${fixture.project.id}/stages`,
      {
        method: "POST",
        session: fixture.supervisorSession,
        body: { template: true },
      },
    );
    expect(duplicateStages.status).toBe(409);

    const stageId = stages![0].id;
    const stageSubtasks = subtasks!.filter(
      (subtask) => subtask.project_stage_id === stageId,
    );
    expect(stageSubtasks).toHaveLength(4);
    const documentation = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${fixture.project.id}/documentation`,
      {
        method: "POST",
        session: fixture.supervisorSession,
        body: {
          url: "/test-assets/progress/progress-01-pondasi.jpg",
          catatan: "Dokumentasi awal pekerjaan fondasi.",
          project_stage_id: stageId,
        },
      },
    );
    expect(documentation.status).toBe(201);

    const update = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${fixture.project.id}/updates`,
      {
        method: "POST",
        session: fixture.supervisorSession,
        body: {
          judul: "Pekerjaan fondasi dimulai",
          isi: "Tim mulai melakukan pekerjaan fondasi sesuai jadwal proyek.",
        },
      },
    );
    expect(update.status).toBe(201);

    const subtaskId = stageSubtasks[0].id;
    const progress = await apiRequest<ApiResult>(
      `/api/mandor/projects/${fixture.project.id}/progress`,
      {
        method: "POST",
        session: mandorSession,
        body: {
          project_subtask_id: subtaskId,
          keterangan: "Pembersihan dan pengukuran lahan telah dimulai.",
          foto_url: "/test-assets/progress/progress-01-pondasi.jpg",
        },
      },
    );
    expect(progress.status, progress.rawText).toBe(201);
    if (!progress.data.id) {
      throw new Error("Progress response did not include a report id.");
    }

    const note = await apiRequest<ApiResult>(
      `/api/mandor/projects/${fixture.project.id}/notes`,
      {
        method: "POST",
        session: mandorSession,
        body: { catatan: "Material fondasi telah tersedia di lokasi." },
      },
    );
    expect(note.status).toBe(201);

    const issue = await apiRequest<ApiResult>(
      `/api/mandor/projects/${fixture.project.id}/kendala`,
      {
        method: "POST",
        session: mandorSession,
        body: {
          project_stage_id: stageId,
          project_subtask_id: subtaskId,
          kategori: "MATERIAL_PERALATAN",
          deskripsi: "Pengiriman material fondasi mengalami keterlambatan.",
          kondisi_pekerjaan: "TERHAMBAT_SEBAGIAN",
          dampak_waktu_hari: 2,
          informasi_tambahan: "Pemasok menjadwalkan pengiriman ulang besok.",
        },
      },
    );
    expect(issue.status).toBe(201);

    const [
      { data: reportRow, error: reportsError },
      { data: noteRows, error: notesError },
      { data: issueRows, error: issuesError },
      { data: documentationRows, error: documentationError },
      { data: updateRows, error: updatesError },
      { data: persistedSubtask, error: subtaskError },
      { data: persistedStage, error: persistedStageError },
      { data: overallProgress, error: overallProgressError },
    ] = await Promise.all([
      admin
        .from("progress_reports")
        .select(
          "id, project_stage_id, mandor_id, project_subtask_id, status, keputusan",
        )
        .eq("id", progress.data.id)
        .single(),
      admin
        .from("foreman_notes")
        .select("mandor_id, catatan")
        .eq("project_id", fixture.project.id),
      admin
        .from("kendala")
        .select("reported_by, status, deskripsi")
        .eq("project_id", fixture.project.id),
      admin
        .from("progress_documentation")
        .select("uploaded_by, project_stage_id, url")
        .eq("project_id", fixture.project.id),
      admin
        .from("project_updates")
        .select("pengawas_id, judul, isi")
        .eq("project_id", fixture.project.id),
      admin
        .from("project_subtasks")
        .select("selesai")
        .eq("id", subtaskId)
        .single(),
      admin
        .from("project_stages")
        .select("progress_percentage")
        .eq("id", stageId)
        .single(),
      admin.rpc("get_project_overall_progress", { pid: fixture.project.id }),
    ]);

    expect(reportsError).toBeNull();
    expect(reportRow).toMatchObject({
      id: progress.data.id,
      project_stage_id: stageId,
      mandor_id: mandor.id,
      project_subtask_id: subtaskId,
      status: "pending",
      keputusan: "menunggu",
    });
    expect(notesError).toBeNull();
    expect(noteRows).toContainEqual({
      mandor_id: mandor.id,
      catatan: "Material fondasi telah tersedia di lokasi.",
    });
    expect(issuesError).toBeNull();
    expect(issueRows).toContainEqual({
      reported_by: mandor.id,
      status: "reported",
      deskripsi: "Pengiriman material fondasi mengalami keterlambatan.",
    });
    expect(documentationError).toBeNull();
    expect(documentationRows).toContainEqual({
      uploaded_by: fixture.supervisor.id,
      project_stage_id: stageId,
      url: "/test-assets/progress/progress-01-pondasi.jpg",
    });
    expect(updatesError).toBeNull();
    expect(updateRows).toContainEqual({
      pengawas_id: fixture.supervisor.id,
      judul: "Pekerjaan fondasi dimulai",
      isi: "Tim mulai melakukan pekerjaan fondasi sesuai jadwal proyek.",
    });
    expect(subtaskError).toBeNull();
    expect(persistedSubtask?.selesai).toBe(false);
    expect(persistedStageError).toBeNull();
    expect(persistedStage?.progress_percentage).toBe(0);
    expect(overallProgressError).toBeNull();
    expect(overallProgress).toBe(0);

    const updatedMandorProject = await apiRequest<MandorProjectResult>(
      `/api/mandor/projects/${fixture.project.id}`,
      { session: mandorSession },
    );
    expect(updatedMandorProject.status).toBe(200);
    expect(updatedMandorProject.data.progressReports).toHaveLength(1);
    expect(updatedMandorProject.data.progressReports[0].review).toBe(
      "Menunggu",
    );
    expect(updatedMandorProject.data.issueReports).toHaveLength(1);
    expect(updatedMandorProject.data.issueReports[0].status).toBe("Menunggu");
    expect(updatedMandorProject.data.notes).toHaveLength(1);
  });

  it("E.2 Pengawas dapat membuat tahapan manual dengan total bobot 100%", async () => {
    const fixture = await createSupervisorProject("Tahap E Manual");

    const response = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${fixture.project.id}/stages`,
      {
        method: "POST",
        session: fixture.supervisorSession,
        body: {
          stages: [
            {
              nama_tahap: "Pekerjaan persiapan khusus",
              urutan: 1,
              keterangan: "Tahap manual untuk validasi integration test.",
              subtasks: [
                {
                  judul: "Pemeriksaan kondisi lahan",
                  bobot: 100,
                  urutan: 1,
                },
              ],
            },
          ],
        },
      },
    );
    expect(response.status).toBe(200);
    expect(response.data).toMatchObject({ created: true, source: "manual" });

    const admin = getTestAdminClient();
    const { data: stage, error: stageError } = await admin
      .from("project_stages")
      .select("id, nama_tahap, urutan, keterangan")
      .eq("project_id", fixture.project.id)
      .single();
    expect(stageError).toBeNull();
    expect(stage).toMatchObject({
      nama_tahap: "Pekerjaan persiapan khusus",
      urutan: 1,
      keterangan: "Tahap manual untuk validasi integration test.",
    });

    const { data: subtasks, error: subtasksError } = await admin
      .from("project_subtasks")
      .select("judul, bobot, selesai")
      .eq("project_stage_id", stage!.id);
    expect(subtasksError).toBeNull();
    expect(subtasks).toEqual([
      {
        judul: "Pemeriksaan kondisi lahan",
        bobot: 100,
        selesai: false,
      },
    ]);
  });
});
