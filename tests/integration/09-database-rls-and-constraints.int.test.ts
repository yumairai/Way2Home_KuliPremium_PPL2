import crypto from "node:crypto";
import { readFile } from "node:fs/promises";
import path from "node:path";
import { afterAll, afterEach, describe, expect, it } from "vitest";
import { getProjectProgress } from "@/services/progress.service";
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
import {
  createAnonTestClient,
  getTestAdminClient,
} from "./setup/supabase-clients";

describe("Tahap I — Database, RLS, dan constraint", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function createUserSession(
    role: "customer" | "pengawas" | "mandor",
    isTestUser: boolean,
    fullName: string,
  ) {
    const fixture = await createIntegrationUser(cleanup, {
      role,
      isTestUser,
      fullName,
      mandorStatus: role === "mandor" ? "approved" : undefined,
    });
    const session = await signInWithCredentials(
      fixture.email,
      fixture.password,
    );
    activeSessions.push(session);
    return { ...fixture, session };
  }

  async function signatureDataUrl() {
    const bytes = await readFile(
      path.join(
        process.cwd(),
        "public",
        "test-assets",
        "signatures",
        "pengawas-signature.png",
      ),
    );
    return `data:image/png;base64,${bytes.toString("base64")}`;
  }

  it("I.1 membatasi SELECT, UPDATE, dan DELETE proyek ke customer pemilik serta membatasi akses tim", async () => {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const customerA = await createUserSession(
      "customer",
      isTestUser,
      "Customer RLS A",
    );
    const customerB = await createUserSession(
      "customer",
      isTestUser,
      "Customer RLS B",
    );
    const supervisor = await createUserSession(
      "pengawas",
      isTestUser,
      "Pengawas RLS",
    );
    const mandor = await createUserSession("mandor", isTestUser, "Mandor RLS");
    const projectA = await createIntegrationProject(
      cleanup,
      customerA.id,
      "alokasi_mandor_pengawas",
    );
    const projectB = await createIntegrationProject(
      cleanup,
      customerB.id,
      "draft",
    );
    const admin = getTestAdminClient();

    const { error: supervisorAssignmentError } = await admin
      .from("projects")
      .update({ pengawas_id: supervisor.id })
      .eq("id", projectA.id);
    expect(supervisorAssignmentError).toBeNull();
    const { error: mandorAssignmentError } = await admin
      .from("project_mandors")
      .insert({
        project_id: projectA.id,
        mandor_id: mandor.id,
        assigned_by: supervisor.id,
      });
    expect(mandorAssignmentError).toBeNull();

    const { data: ownProject, error: ownProjectError } = await customerA.session.supabase
      .from("projects")
      .select("id")
      .eq("id", projectA.id);
    expect(ownProjectError).toBeNull();
    expect(ownProject).toHaveLength(1);

    const { data: otherProject, error: otherProjectError } =
      await customerA.session.supabase
        .from("projects")
        .select("id")
        .eq("id", projectB.id);
    expect(otherProjectError).toBeNull();
    expect(otherProject).toEqual([]);

    const { data: blockedUpdate, error: blockedUpdateError } =
      await customerA.session.supabase
        .from("projects")
        .update({ alamat_proyek: "Perubahan lintas customer yang tidak boleh" })
        .eq("id", projectB.id)
        .select("id");
    expect(blockedUpdateError).toBeNull();
    expect(blockedUpdate).toEqual([]);

    const { data: blockedDelete, error: blockedDeleteError } =
      await customerA.session.supabase
        .from("projects")
        .delete()
        .eq("id", projectB.id)
        .select("id");
    expect(blockedDeleteError).toBeNull();
    expect(blockedDelete).toEqual([]);

    const { data: visibleToMandor, error: mandorReadError } =
      await mandor.session.supabase
        .from("projects")
        .select("id")
        .eq("id", projectA.id);
    expect(mandorReadError).toBeNull();
    expect(visibleToMandor).toHaveLength(1);
    const { data: hiddenFromMandor, error: mandorIsolationError } =
      await mandor.session.supabase
        .from("projects")
        .select("id")
        .eq("id", projectB.id);
    expect(mandorIsolationError).toBeNull();
    expect(hiddenFromMandor).toEqual([]);

    const { data: visibleToSupervisor, error: supervisorReadError } =
      await supervisor.session.supabase
        .from("projects")
        .select("id")
        .eq("id", projectA.id);
    expect(supervisorReadError).toBeNull();
    expect(visibleToSupervisor).toHaveLength(1);
    const { data: hiddenFromSupervisor, error: supervisorIsolationError } =
      await supervisor.session.supabase
        .from("projects")
        .select("id")
        .eq("id", projectB.id);
    expect(supervisorIsolationError).toBeNull();
    expect(hiddenFromSupervisor).toEqual([]);

    const { data: supervisorBlockedUpdate, error: supervisorUpdateError } =
      await supervisor.session.supabase
        .from("projects")
        .update({ alamat_proyek: "Perubahan pengawas lintas proyek" })
        .eq("id", projectB.id)
        .select("id");
    expect(supervisorUpdateError).toBeNull();
    expect(supervisorBlockedUpdate).toEqual([]);

    const { data: unchangedProject, error: unchangedProjectError } = await admin
      .from("projects")
      .select("customer_id, alamat_proyek")
      .eq("id", projectB.id)
      .single();
    expect(unchangedProjectError).toBeNull();
    expect(unchangedProject?.customer_id).toBe(customerB.id);
    expect(unchangedProject?.alamat_proyek).not.toContain("Perubahan lintas");
    expect(unchangedProject?.alamat_proyek).not.toContain(
      "Perubahan pengawas",
    );
  });

  it("I.2 memisahkan helper RLS dan data proyek antara akun test dan non-test", async () => {
    const falseModeUser = await createUserSession(
      "customer",
      false,
      "Customer Non-Test Mode",
    );
    const trueModeUser = await createUserSession(
      "customer",
      true,
      "Customer Test Mode",
    );
    const falseModeProject = await createIntegrationProject(
      cleanup,
      falseModeUser.id,
      "draft",
    );
    const trueModeProject = await createIntegrationProject(
      cleanup,
      trueModeUser.id,
      "draft",
    );

    const falseMode = await falseModeUser.session.supabase.rpc("is_test_user");
    expect(falseMode.error).toBeNull();
    expect(falseMode.data).toBe(false);
    const trueMode = await trueModeUser.session.supabase.rpc("is_test_user");
    expect(trueMode.error).toBeNull();
    expect(trueMode.data).toBe(true);

    const falseProfileMatch = await falseModeUser.session.supabase.rpc(
      "profile_mode_matches",
      { uid: trueModeUser.id },
    );
    expect(falseProfileMatch.error).toBeNull();
    expect(falseProfileMatch.data).toBe(false);
    const trueProfileMatch = await trueModeUser.session.supabase.rpc(
      "profile_mode_matches",
      { uid: falseModeUser.id },
    );
    expect(trueProfileMatch.error).toBeNull();
    expect(trueProfileMatch.data).toBe(false);

    const falseProjectMatch = await falseModeUser.session.supabase.rpc(
      "project_mode_matches",
      { pid: trueModeProject.id },
    );
    expect(falseProjectMatch.error).toBeNull();
    expect(falseProjectMatch.data).toBe(false);
    const trueProjectMatch = await trueModeUser.session.supabase.rpc(
      "project_mode_matches",
      { pid: falseModeProject.id },
    );
    expect(trueProjectMatch.error).toBeNull();
    expect(trueProjectMatch.data).toBe(false);

    const { data: falseUserOwnProject, error: falseOwnProjectError } =
      await falseModeUser.session.supabase
        .from("projects")
        .select("id")
        .eq("id", falseModeProject.id);
    expect(falseOwnProjectError).toBeNull();
    expect(falseUserOwnProject).toHaveLength(1);
    const { data: falseUserOtherProject, error: falseOtherProjectError } =
      await falseModeUser.session.supabase
        .from("projects")
        .select("id")
        .eq("id", trueModeProject.id);
    expect(falseOtherProjectError).toBeNull();
    expect(falseUserOtherProject).toEqual([]);

    const { data: trueUserOwnProject, error: trueOwnProjectError } =
      await trueModeUser.session.supabase
        .from("projects")
        .select("id")
        .eq("id", trueModeProject.id);
    expect(trueOwnProjectError).toBeNull();
    expect(trueUserOwnProject).toHaveLength(1);
    const { data: trueUserOtherProject, error: trueOtherProjectError } =
      await trueModeUser.session.supabase
        .from("projects")
        .select("id")
        .eq("id", falseModeProject.id);
    expect(trueOtherProjectError).toBeNull();
    expect(trueUserOtherProject).toEqual([]);
  });

  it("I.3 menolak perubahan is_test_user dan panggilan RPC terproteksi dari anon", async () => {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const customer = await createUserSession(
      "customer",
      isTestUser,
      "Customer Privilege Integration",
    );
    const project = await createIntegrationProject(
      cleanup,
      customer.id,
      "draft",
    );

    const profileMutation = await customer.session.supabase
      .from("profiles")
      .update({ is_test_user: !isTestUser })
      .eq("id", customer.id)
      .select("id, is_test_user");
    if (profileMutation.error) {
      expect(profileMutation.error.code).toBe("42501");
    } else {
      expect(profileMutation.data).toEqual([]);
    }

    const { data: unchangedProfile, error: unchangedProfileError } =
      await getTestAdminClient()
        .from("profiles")
        .select("is_test_user")
        .eq("id", customer.id)
        .single();
    expect(unchangedProfileError).toBeNull();
    expect(unchangedProfile?.is_test_user).toBe(isTestUser);

    const anonymousProgress = await createAnonTestClient().rpc(
      "get_project_overall_progress",
      { pid: project.id },
    );
    expect(anonymousProgress.error).not.toBeNull();
    expect(anonymousProgress.error?.code).toBe("42501");
  });

  it("I.4 menegakkan FK dan CHECK, membuat kontrak lewat trigger dan jadwal lewat RPC, serta menghitung progres konsisten", async () => {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const customer = await createUserSession(
      "customer",
      isTestUser,
      "Customer Database Trigger Integration",
    );
    const supervisor = await createUserSession(
      "pengawas",
      isTestUser,
      "Pengawas Database Trigger Integration",
    );
    const mandor = await createUserSession(
      "mandor",
      isTestUser,
      "Mandor Database Trigger Integration",
    );
    const project = await createIntegrationProject(
      cleanup,
      customer.id,
      "alokasi_mandor_pengawas",
    );
    const admin = getTestAdminClient();

    const missingProjectDocument = await admin.from("project_documents").insert({
      project_id: crypto.randomUUID(),
      jenis_dokumen: "sertifikat_tanah",
      nama_dokumen: "missing-project.png",
      url: "missing-project.png",
      uploaded_by: customer.id,
    });
    expect(missingProjectDocument.error?.code).toBe("23503");

    const invalidDocumentStatus = await admin.from("project_documents").insert({
      project_id: project.id,
      jenis_dokumen: "sertifikat_tanah",
      nama_dokumen: "invalid-review-status.png",
      url: "invalid-review-status.png",
      uploaded_by: customer.id,
      review_status: "invalid",
    });
    expect(invalidDocumentStatus.error?.code).toBe("23514");

    const { error: supervisorAssignmentError } = await admin
      .from("projects")
      .update({ pengawas_id: supervisor.id })
      .eq("id", project.id);
    expect(supervisorAssignmentError).toBeNull();
    const { error: mandorAssignmentError } = await admin
      .from("project_mandors")
      .insert({
        project_id: project.id,
        mandor_id: mandor.id,
        assigned_by: supervisor.id,
      });
    expect(mandorAssignmentError).toBeNull();

    const { error: finalizeError } = await admin
      .from("projects")
      .update({ status: "finalisasi_kontrak" })
      .eq("id", project.id);
    expect(finalizeError).toBeNull();
    const { data: generatedContract, error: generatedContractError } =
      await admin
        .from("contracts")
        .select("status, nilai_kontrak")
        .eq("project_id", project.id)
        .single();
    expect(generatedContractError).toBeNull();
    expect(generatedContract?.status).toBe("draft");
    expect(generatedContract?.nilai_kontrak).toBeGreaterThan(0);

    const signature = await signatureDataUrl();
    const supervisorSign = await apiRequest(
      `/api/pengawas/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: supervisor.session,
        body: { signature },
      },
    );
    expect(supervisorSign.status, supervisorSign.rawText).toBe(200);
    const customerSign = await apiRequest(
      `/api/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: customer.session,
        body: { signature, consent: true },
      },
    );
    expect(customerSign.status, customerSign.rawText).toBe(200);

    const { data: activatedContract, error: activatedContractError } =
      await admin
        .from("contracts")
        .select("status")
        .eq("project_id", project.id)
        .single();
    expect(activatedContractError).toBeNull();
    expect(activatedContract?.status).toBe("aktif");
    const { data: activatedProject, error: activatedProjectError } = await admin
      .from("projects")
      .select("status")
      .eq("id", project.id)
      .single();
    expect(activatedProjectError).toBeNull();
    expect(activatedProject?.status).toBe("pembayaran_dp");

    const { data: paymentSchedule, error: paymentScheduleError } = await admin
      .from("payment_stages")
      .select("nominal, urutan")
      .eq("project_id", project.id)
      .order("urutan", { ascending: true });
    expect(paymentScheduleError).toBeNull();
    expect(paymentSchedule).toHaveLength(4);
    expect(paymentSchedule?.map((stage) => stage.urutan)).toEqual([0, 1, 2, 3]);
    expect(
      paymentSchedule?.reduce((sum, stage) => sum + Number(stage.nominal), 0),
    ).toBe(generatedContract?.nilai_kontrak);

    const { data: projectStages, error: projectStagesError } = await admin
      .from("project_stages")
      .select("id, urutan")
      .eq("project_id", project.id)
      .order("urutan", { ascending: true });
    expect(projectStagesError).toBeNull();
    expect(projectStages).toHaveLength(6);
    const completedStageIds = (projectStages ?? [])
      .filter((stage) => [2, 3, 6].includes(stage.urutan))
      .map((stage) => stage.id);
    const { error: subtaskUpdateError } = await admin
      .from("project_subtasks")
      .update({ selesai: true, completed_at: new Date().toISOString() })
      .in("project_stage_id", completedStageIds);
    expect(subtaskUpdateError).toBeNull();

    for (const stage of projectStages ?? []) {
      const completed = [2, 3, 6].includes(stage.urutan);
      const { error } = await admin
        .from("project_stages")
        .update({
          progress_percentage: completed ? 100 : 0,
          status: completed ? "selesai" : "belum_mulai",
        })
        .eq("id", stage.id);
      expect(error).toBeNull();
    }

    const overallFromRpc = await customer.session.supabase.rpc(
      "get_project_overall_progress",
      { pid: project.id },
    );
    expect(overallFromRpc.error).toBeNull();
    expect(overallFromRpc.data).toBe(50);
    const overallFromService = await getProjectProgress(
      customer.session.supabase,
      project.id,
    );
    expect(overallFromService.overallProgress).toBe(50);
  });
});
