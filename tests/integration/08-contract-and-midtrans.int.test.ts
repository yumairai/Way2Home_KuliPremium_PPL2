import crypto from "node:crypto";
import { readFile } from "node:fs/promises";
import path from "node:path";
import { afterAll, afterEach, describe, expect, it } from "vitest";
import {
  assignPengawasToProject,
  finalizeProjectStaffing,
} from "@/services/allocation.service";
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
import { getIntegrationEnv } from "./setup/env";
import { getTestAdminClient } from "./setup/supabase-clients";

type ApiResult = {
  message?: string;
  success?: boolean;
  token?: string;
  redirect_url?: string;
  order_id?: string;
};

describe("Tahap H — Kontrak digital dan pembayaran Midtrans", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function createStaffedProject() {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const customer = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: "Customer Contract Integration",
    });
    const supervisor = await createIntegrationUser(cleanup, {
      role: "pengawas",
      isTestUser,
      fullName: "Pengawas Contract Integration",
    });
    const mandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser,
      fullName: "Mandor Contract Integration",
      mandorStatus: "approved",
    });
    const project = await createIntegrationProject(
      cleanup,
      customer.id,
      "alokasi_mandor_pengawas",
    );
    const customerSession = await signInWithCredentials(
      customer.email,
      customer.password,
    );
    const supervisorSession = await signInWithCredentials(
      supervisor.email,
      supervisor.password,
    );
    activeSessions.push(customerSession, supervisorSession);

    await assignPengawasToProject(
      adminSession.supabase,
      project.id,
      supervisor.id,
    );
    const mandorAssignment = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${project.id}/mandors`,
      {
        method: "POST",
        session: supervisorSession,
        body: { mandor_ids: [mandor.id] },
      },
    );
    expect(mandorAssignment.status, mandorAssignment.rawText).toBe(200);
    await finalizeProjectStaffing(supervisorSession.supabase, project.id);

    return {
      admin: getTestAdminClient(),
      customerSession,
      project,
      supervisorSession,
    };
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

  function signNotification(
    orderId: string,
    statusCode: string,
    grossAmount: string,
    serverKey: string,
  ) {
    return crypto
      .createHash("sha512")
      .update(orderId + statusCode + grossAmount + serverKey)
      .digest("hex");
  }

  it("H.1 menandatangani kontrak kedua pihak dan memicu pembuatan jadwal pembayaran", async () => {
    const fixture = await createStaffedProject();
    const { admin, customerSession, project, supervisorSession } = fixture;
    const signature = await signatureDataUrl();

    const invalidSupervisorSignature = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: supervisorSession,
        body: { signature: "data:image/png;base64,invalid!" },
      },
    );
    expect(invalidSupervisorSignature.status).toBe(400);

    const supervisorSign = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: supervisorSession,
        body: { signature },
      },
    );
    expect(supervisorSign.status, supervisorSign.rawText).toBe(200);

    const { data: supervisorSignedContract, error: supervisorContractError } =
      await admin
        .from("contracts")
        .select(
          "status, signed_pengawas_at, signed_pengawas_signature_path, document_version",
        )
        .eq("project_id", project.id)
        .single();
    expect(supervisorContractError).toBeNull();
    expect(supervisorSignedContract).toMatchObject({
      status: "menunggu_ttd",
      document_version: 2,
    });
    expect(supervisorSignedContract?.signed_pengawas_at).toBeTruthy();
    expect(supervisorSignedContract?.signed_pengawas_signature_path).toContain(
      `/${supervisorSession.user.id}/pengawas-`,
    );
    const { data: supervisorFile, error: supervisorFileError } =
      await admin.storage
        .from("contract-signatures")
        .download(supervisorSignedContract!.signed_pengawas_signature_path!);
    expect(supervisorFileError).toBeNull();
    expect(supervisorFile?.size).toBeGreaterThan(0);

    const customerWithoutConsent = await apiRequest<ApiResult>(
      `/api/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: customerSession,
        body: { signature, consent: false },
      },
    );
    expect(customerWithoutConsent.status).toBe(400);

    const customerSign = await apiRequest<ApiResult>(
      `/api/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: customerSession,
        body: { signature, consent: true },
      },
    );
    expect(customerSign.status, customerSign.rawText).toBe(200);

    const { data: signedContract, error: contractError } = await admin
      .from("contracts")
      .select(
        "status, signed_customer_at, signed_customer_consent_at, signed_customer_signature_path, nilai_kontrak",
      )
      .eq("project_id", project.id)
      .single();
    expect(contractError).toBeNull();
    expect(signedContract?.status).toBe("aktif");
    expect(signedContract?.nilai_kontrak).toBeGreaterThan(0);
    expect(signedContract?.signed_customer_at).toBeTruthy();
    expect(signedContract?.signed_customer_consent_at).toBeTruthy();
    expect(signedContract?.signed_customer_signature_path).toContain(
      `/${customerSession.user.id}/customer-`,
    );

    const { data: customerFile, error: customerFileError } =
      await admin.storage
        .from("contract-signatures")
        .download(signedContract!.signed_customer_signature_path!);
    expect(customerFileError).toBeNull();
    expect(customerFile?.size).toBeGreaterThan(0);

    const { data: projectStatus, error: projectStatusError } = await admin
      .from("projects")
      .select("status")
      .eq("id", project.id)
      .single();
    expect(projectStatusError).toBeNull();
    expect(projectStatus?.status).toBe("pembayaran_dp");

    const { data: seededStages, error: seededStagesError } = await admin
      .from("project_stages")
      .select("id")
      .eq("project_id", project.id);
    expect(seededStagesError).toBeNull();
    expect(seededStages).toHaveLength(6);
    const { data: seededSubtasks, error: seededSubtasksError } = await admin
      .from("project_subtasks")
      .select("id, selesai")
      .in(
        "project_stage_id",
        (seededStages ?? []).map((stage) => stage.id),
      );
    expect(seededSubtasksError).toBeNull();
    expect(seededSubtasks).toHaveLength(24);
    expect(seededSubtasks?.every((subtask) => !subtask.selesai)).toBe(true);

    const { data: stages, error: stagesError } = await admin
      .from("payment_stages")
      .select("id, nominal, status, urutan")
      .eq("project_id", project.id)
      .order("urutan", { ascending: true });
    expect(stagesError).toBeNull();
    expect(stages).toHaveLength(4);
    expect(stages?.map((stage) => stage.urutan)).toEqual([0, 1, 2, 3]);
    expect(stages?.every((stage) => stage.status === "belum")).toBe(true);
    expect(
      stages?.reduce((sum, stage) => sum + Number(stage.nominal), 0),
    ).toBe(signedContract?.nilai_kontrak);
  });

  it("H.2 membuat transaksi Sandbox, menolak pembayaran berurutan salah, dan menangani webhook secara idempoten", async (context) => {
    getIntegrationEnv();
    const serverKey = process.env.MIDTRANS_SERVER_KEY?.trim();
    if (!serverKey) {
      context.skip(
        "MIDTRANS_SERVER_KEY tidak tersedia; skenario transaksi Sandbox dilewati.",
      );
      return;
    }

    const {
      admin,
      customerSession,
      project,
      supervisorSession,
    } = await createStaffedProject();
    const signature = await signatureDataUrl();
    const supervisorSign = await apiRequest<ApiResult>(
      `/api/pengawas/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: supervisorSession,
        body: { signature },
      },
    );
    expect(supervisorSign.status, supervisorSign.rawText).toBe(200);
    const customerSign = await apiRequest<ApiResult>(
      `/api/projects/${project.id}/contract-signature`,
      {
        method: "POST",
        session: customerSession,
        body: { signature, consent: true },
      },
    );
    expect(customerSign.status, customerSign.rawText).toBe(200);

    const { data: stages, error: stagesError } = await admin
      .from("payment_stages")
      .select("id, nominal, status, urutan")
      .eq("project_id", project.id)
      .order("urutan", { ascending: true });
    expect(stagesError).toBeNull();
    expect(stages).toHaveLength(4);
    const paymentStages = stages ?? [];
    const [dpStage, firstInstallment] = paymentStages;
    if (!dpStage || !firstInstallment) {
      throw new Error("Expected DP and first installment payment stages.");
    }

    const invalidProjectId = await apiRequest<ApiResult>(
      `/api/projects/${project.id}/pay`,
      {
        method: "POST",
        session: customerSession,
        body: { payment_stage_id: "not-a-uuid" },
      },
    );
    expect(invalidProjectId.status).toBe(400);

    const skippedStage = await apiRequest<ApiResult>(
      `/api/projects/${project.id}/pay`,
      {
        method: "POST",
        session: customerSession,
        body: { payment_stage_id: firstInstallment.id },
      },
    );
    expect(skippedStage.status).toBe(409);

    const snapTransaction = await apiRequest<ApiResult>(
      `/api/projects/${project.id}/pay`,
      {
        method: "POST",
        session: customerSession,
        body: { payment_stage_id: dpStage.id },
      },
    );
    expect(snapTransaction.status, snapTransaction.rawText).toBe(200);
    expect(snapTransaction.data.token).toBeTruthy();
    expect(snapTransaction.data.redirect_url).toMatch(
      /^https:\/\/app\.sandbox\.midtrans\.com\//,
    );
    expect(snapTransaction.data.order_id).toMatch(
      new RegExp(`^W2H-${dpStage.id}-[0-9a-z]+$`, "i"),
    );
    const orderId = snapTransaction.data.order_id!;
    const grossAmount = String(dpStage.nominal);
    const baseNotification = {
      order_id: orderId,
      status_code: "200",
      gross_amount: grossAmount,
      transaction_status: "settlement",
    };

    const invalidSignature = await apiRequest<ApiResult>(
      "/api/midtrans/notification",
      {
        method: "POST",
        body: { ...baseNotification, signature_key: "invalid" },
      },
    );
    expect(invalidSignature.status).toBe(403);

    const mismatchedAmount = String(dpStage.nominal + 1);
    const amountMismatch = await apiRequest<ApiResult>(
      "/api/midtrans/notification",
      {
        method: "POST",
        body: {
          ...baseNotification,
          gross_amount: mismatchedAmount,
          signature_key: signNotification(
            orderId,
            "200",
            mismatchedAmount,
            serverKey,
          ),
        },
      },
    );
    expect(amountMismatch.status).toBe(400);

    const settlement = await apiRequest<ApiResult>(
      "/api/midtrans/notification",
      {
        method: "POST",
        body: {
          ...baseNotification,
          signature_key: signNotification(
            orderId,
            "200",
            grossAmount,
            serverKey,
          ),
        },
      },
    );
    expect(settlement.status, settlement.rawText).toBe(200);
    const { data: paidDp, error: paidDpError } = await admin
      .from("payment_stages")
      .select("status, tanggal_bayar")
      .eq("id", dpStage.id)
      .single();
    expect(paidDpError).toBeNull();
    expect(paidDp).toMatchObject({ status: "lunas" });
    expect(paidDp?.tanggal_bayar).toBeTruthy();

    const { data: runningProject, error: runningProjectError } = await admin
      .from("projects")
      .select("status")
      .eq("id", project.id)
      .single();
    expect(runningProjectError).toBeNull();
    expect(runningProject?.status).toBe("berjalan");

    const verifyPaid = await apiRequest<{
      paid?: boolean;
      transaction_status?: string;
    }>(`/api/projects/${project.id}/pay/verify`, {
      method: "POST",
      session: customerSession,
      body: { order_id: orderId },
    });
    expect(verifyPaid.status).toBe(200);
    expect(verifyPaid.data).toEqual({
      paid: true,
      transaction_status: "settlement",
    });

    const duplicateSettlement = await apiRequest<ApiResult>(
      "/api/midtrans/notification",
      {
        method: "POST",
        body: {
          ...baseNotification,
          signature_key: signNotification(
            orderId,
            "200",
            grossAmount,
            serverKey,
          ),
        },
      },
    );
    expect(duplicateSettlement.status).toBe(200);
    const { data: paidDpAgain, error: paidDpAgainError } = await admin
      .from("payment_stages")
      .select("status, tanggal_bayar")
      .eq("id", dpStage.id)
      .single();
    expect(paidDpAgainError).toBeNull();
    expect(paidDpAgain).toEqual(paidDp);

    const captureOrderId = `W2H-${firstInstallment.id}-${Date.now().toString(36)}`;
    const captureAmount = String(firstInstallment.nominal);
    const capture = await apiRequest<ApiResult>("/api/midtrans/notification", {
      method: "POST",
      body: {
        order_id: captureOrderId,
        status_code: "200",
        gross_amount: captureAmount,
        transaction_status: "capture",
        fraud_status: "accept",
        signature_key: signNotification(
          captureOrderId,
          "200",
          captureAmount,
          serverKey,
        ),
      },
    });
    expect(capture.status, capture.rawText).toBe(200);
    const { data: paidInstallment, error: paidInstallmentError } = await admin
      .from("payment_stages")
      .select("status, tanggal_bayar")
      .eq("id", firstInstallment.id)
      .single();
    expect(paidInstallmentError).toBeNull();
    expect(paidInstallment?.status).toBe("lunas");
    expect(paidInstallment?.tanggal_bayar).toBeTruthy();
  });
});
