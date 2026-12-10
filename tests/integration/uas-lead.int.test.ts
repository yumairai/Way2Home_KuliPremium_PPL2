import crypto from "node:crypto";
import { afterAll, afterEach, describe, expect, it } from "vitest";
import {
  signInAsRole,
  signInWithCredentials,
  type AuthenticatedSession,
} from "./setup/auth-session";
import { apiRequest } from "./setup/api-client";
import { IntegrationCleanupTracker } from "./setup/cleanup";
import { createIntegrationUser, getProfileTestMode } from "./setup/fixtures";
import { getTestAdminClient } from "./setup/supabase-clients";

type ApiResult = {
  message?: string;
  success?: boolean;
};

describe("UAS LD-A: Verifikasi akun mandor", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(() => cleanup.cleanupAll());
  afterAll(() =>
    Promise.allSettled(activeSessions.map((session) => session.signOut())),
  );

  async function createPendingMandor() {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const mandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser,
      fullName: "Mandor Pending",
      mandorStatus: "pending",
      skills: ["Pembangunan rumah"],
    });
    return { adminSession, mandor, isTestUser };
  }

  function approveMandor(session: AuthenticatedSession, id: string) {
    return apiRequest<ApiResult>(`/api/admin/mandor-verification/${id}`, {
      method: "PATCH",
      session,
      body: { decision: "approve" },
    });
  }

  it("Berhasil: Admin verifikasi mandor dan status mandor approved", async () => {
    const { adminSession, mandor } = await createPendingMandor();
    const response = await approveMandor(adminSession, mandor.id);

    expect(response.status, JSON.stringify(response.data)).toBe(200);
    expect(response.data.success).toBe(true);

    const { data: profile, error } = await getTestAdminClient()
      .from("mandor_profiles")
      .select("status, verified_by, verified_at")
      .eq("id", mandor.id)
      .single();

    expect(error).toBeNull();
    expect(profile?.status).toBe("approved");
    expect(profile?.verified_by).toBe(adminSession.user.id);
    expect(profile?.verified_at).toBeTruthy();
  });

  it("Input tidak valid: ID mandor yang tidak ditemukan ditolak", async () => {
    const { adminSession } = await createPendingMandor();
    const response = await approveMandor(adminSession, crypto.randomUUID());

    expect(response.status).toBe(404);
    expect(response.data.message).toMatch(/tidak ditemukan/i);
  });

  it("Tanpa hak akses: Customer tidak dapat memverifikasi mandor", async () => {
    const { mandor, isTestUser } = await createPendingMandor();
    const customer = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: "Customer",
    });
    const customerSession = await signInWithCredentials(
      customer.email,
      customer.password,
    );
    activeSessions.push(customerSession);

    const response = await approveMandor(customerSession, mandor.id);

    expect(response.status).toBe(403);

    const { data: profile, error } = await getTestAdminClient()
      .from("mandor_profiles")
      .select("status")
      .eq("id", mandor.id)
      .single();

    expect(error).toBeNull();
    expect(profile?.status).toBe("pending");
  });
});
