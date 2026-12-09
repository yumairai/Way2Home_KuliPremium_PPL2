import crypto from "node:crypto";
import { afterAll, afterEach, describe, expect, it, vi } from "vitest";
import { saveMandorDecision } from "@/services/mandor-verification.service";
import * as notificationModule from "@/services/notification.service";
import { apiRequest } from "./setup/api-client";
import {
  signInAsRole,
  signInWithCredentials,
  type AuthenticatedSession,
} from "./setup/auth-session";
import { IntegrationCleanupTracker } from "./setup/cleanup";
import { getIntegrationEnv } from "./setup/env";
import { getTestAdminClient } from "./setup/supabase-clients";

describe("Tahap A — Authentication dan Role Management (Real Supabase Testing)", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    try {
      await cleanup.cleanupAll();
    } finally {
      vi.restoreAllMocks();
    }
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((s) => s.signOut()));
  });

  it("A.1 Login masing-masing role (customer, admin, pengawas, mandor) terautentikasi ke Supabase Auth & profil DB valid", async () => {
    const adminClient = getTestAdminClient();
    const roles = ["customer", "admin", "pengawas", "mandor"] as const;

    for (const role of roles) {
      // Act
      const session = await signInAsRole(role);
      activeSessions.push(session);

      // Assert: Auth & cookie SSR valid
      expect(session.user.id).toBeTruthy();
      expect(session.getCookieHeader()).toContain("sb-");

      // Assert: Verifikasi baris profil aktual di PostgreSQL
      const { data: profile, error } = await adminClient
        .from("profiles")
        .select("id, role, full_name, is_test_user")
        .eq("id", session.user.id)
        .single();

      expect(error).toBeNull();
      expect(profile).not.toBeNull();
      expect(profile?.id).toBe(session.user.id);
      expect(profile?.role).toBe(role);

      if (role === "pengawas") {
        const { data: pengawasProfile } = await adminClient
          .from("pengawas_profiles")
          .select("id, aktif")
          .eq("id", session.user.id)
          .maybeSingle();
        expect(pengawasProfile?.aktif).toBe(true);
      }

      if (role === "mandor") {
        const { data: mandorProfile } = await adminClient
          .from("mandor_profiles")
          .select("id, status")
          .eq("id", session.user.id)
          .maybeSingle();
        expect(["pending", "approved"]).toContain(mandorProfile?.status);
      }
    }
  });

  it("A.2 Login dengan kredensial salah ditolak oleh Supabase Auth", async () => {
    const { accounts } = getIntegrationEnv();
    await expect(
      signInWithCredentials(accounts.customer.email, "password-salah-999"),
    ).rejects.toThrow(/Failed to sign in test account/);
  });

  it("A.3 Session persistence: cookie SSR mempertahankan sesi across multiple API calls hingga signOut", async () => {
    // Arrange
    const adminSession = await signInAsRole("admin");
    const adminCookieBeforeSignOut = adminSession.getCookieHeader();

    // Act 1: Dua request berurutan dengan session yang sama
    const res1 = await apiRequest("/api/admin/dashboard", {
      session: adminSession,
    });
    const res2 = await apiRequest("/api/admin/document-verification", {
      session: adminSession,
    });
    const { data: authCheck } = await adminSession.supabase.auth.getUser();

    // Assert 1
    expect(res1.status).toBe(200);
    expect(res2.status).toBe(200);
    expect(authCheck.user?.id).toBe(adminSession.user.id);

    // Act 2: Sign out dan coba akses kembali dengan cookie lama
    await adminSession.signOut();
    const resAfterSignOut = await apiRequest("/api/admin/dashboard", {
      headers: { Cookie: adminCookieBeforeSignOut },
    });

    // Assert 2: Session yang sudah di-revoke ditolak
    expect(resAfterSignOut.status).toBe(401);
  });

  it("A.4 Unauthorized access: request tanpa session ke seluruh endpoint terproteksi ditolak dengan 401", async () => {
    const protectedRequests: Array<{
      path: string;
      method: string;
      body?: unknown;
      formData?: FormData;
    }> = [
      { path: "/api/admin/dashboard", method: "GET" },
      { path: "/api/admin/document-verification", method: "GET" },
      { path: "/api/pengawas/mandors", method: "GET" },
      { path: "/api/mandor/projects", method: "GET" },
      { path: "/api/mandor/registration", method: "GET" },
      { path: "/api/projects", method: "POST", formData: new FormData() },
      {
        path: "/api/recommendations",
        method: "POST",
        body: {
          location: "Bandung",
          style: "Modern",
          area: 100,
          bedrooms: 3,
          floors: 1,
          budget: 800000000,
          flexibility: 10,
          priority: "biaya",
        },
      },
    ];

    for (const req of protectedRequests) {
      const res = await apiRequest(req.path, {
        method: req.method,
        body: req.body,
        formData: req.formData,
      });
      expect(res.status, `Expected 401 for ${req.method} ${req.path}`).toBe(
        401,
      );
    }
  });

  it("A.5 Role-based access control: setiap role hanya dapat mengakses endpoint sesuai wewenangnya", async () => {
    const customer = await signInAsRole("customer");
    const admin = await signInAsRole("admin");
    const pengawas = await signInAsRole("pengawas");
    const mandor = await signInAsRole("mandor");
    activeSessions.push(customer, admin, pengawas, mandor);

    // Customer: boleh akses recommendations, ditolak di portal internal
    const custRec = await apiRequest("/api/recommendations", {
      method: "POST",
      session: customer,
      body: {
        location: "Bandung",
        style: "Modern",
        area: 120,
        bedrooms: 3,
        floors: 1,
        budget: 900000000,
        flexibility: 10,
        priority: "biaya",
      },
    });
    expect(custRec.status).toBe(200);
    expect(
      (await apiRequest("/api/admin/dashboard", { session: customer })).status,
    ).toBe(403);
    expect(
      (await apiRequest("/api/pengawas/mandors", { session: customer })).status,
    ).toBe(403);
    expect(
      (await apiRequest("/api/mandor/projects", { session: customer })).status,
    ).toBe(403);

    // Admin: boleh akses admin endpoints, ditolak di pengawas, mandor, dan create project customer
    expect(
      (await apiRequest("/api/admin/dashboard", { session: admin })).status,
    ).toBe(200);
    expect(
      (await apiRequest("/api/admin/document-verification", { session: admin }))
        .status,
    ).toBe(200);
    expect(
      (await apiRequest("/api/pengawas/mandors", { session: admin })).status,
    ).toBe(403);
    expect(
      (await apiRequest("/api/mandor/projects", { session: admin })).status,
    ).toBe(403);
    expect(
      (
        await apiRequest("/api/projects", {
          method: "POST",
          session: admin,
          formData: new FormData(),
        })
      ).status,
    ).toBe(403);

    // Pengawas: boleh akses pengawas endpoints, ditolak di admin, mandor, dan create project customer
    expect(
      (await apiRequest("/api/pengawas/mandors", { session: pengawas })).status,
    ).toBe(200);
    expect(
      (await apiRequest("/api/admin/dashboard", { session: pengawas })).status,
    ).toBe(403);
    expect(
      (await apiRequest("/api/mandor/projects", { session: pengawas })).status,
    ).toBe(403);
    expect(
      (
        await apiRequest("/api/projects", {
          method: "POST",
          session: pengawas,
          formData: new FormData(),
        })
      ).status,
    ).toBe(403);

    // Mandor: boleh akses mandor endpoints, ditolak di admin, pengawas, dan create project customer
    expect(
      (await apiRequest("/api/mandor/projects", { session: mandor })).status,
    ).toBe(200);
    expect(
      (await apiRequest("/api/mandor/registration", { session: mandor }))
        .status,
    ).toBe(200);
    expect(
      (await apiRequest("/api/admin/dashboard", { session: mandor })).status,
    ).toBe(403);
    expect(
      (await apiRequest("/api/pengawas/mandors", { session: mandor })).status,
    ).toBe(403);
    expect(
      (
        await apiRequest("/api/projects", {
          method: "POST",
          session: mandor,
          formData: new FormData(),
        })
      ).status,
    ).toBe(403);
  });

  it("A.6 Data isolation antar pengguna: Customer B tidak dapat mengakses atau memodifikasi proyek milik Customer A (API + RLS)", async () => {
    const adminClient = getTestAdminClient();

    // Arrange: Login Customer A & cek mode is_test_user
    const customerA = await signInAsRole("customer");
    activeSessions.push(customerA);

    const { data: profileA } = await adminClient
      .from("profiles")
      .select("is_test_user")
      .eq("id", customerA.user.id)
      .single();
    expect(profileA).not.toBeNull();

    // Arrange: Buat Customer B sementara dengan is_test_user yang sama agar menguji isolasi kepemilikan murni
    const uniqueSuffix = `${Date.now()}-${crypto.randomUUID().slice(0, 8)}`;
    const customerBEmail = `customer-iso-${uniqueSuffix}@way2home.test`;
    const customerBPassword = "TestingIso123!";

    const { data: createdB, error: createBError } =
      await adminClient.auth.admin.createUser({
        email: customerBEmail,
        password: customerBPassword,
        email_confirm: true,
        user_metadata: {
          full_name: "Customer Isolasi Test",
          role: "customer",
        },
      });
    expect(createBError).toBeNull();
    const customerBId = createdB.user!.id;
    cleanup.trackUser(customerBId);

    const { error: upsertBProfileErr } = await adminClient
      .from("profiles")
      .upsert({
        id: customerBId,
        full_name: "Customer Isolasi Test",
        role: "customer",
        is_test_user: profileA!.is_test_user,
      });
    expect(upsertBProfileErr).toBeNull();

    const customerB = await signInWithCredentials(
      customerBEmail,
      customerBPassword,
    );
    activeSessions.push(customerB);

    // Arrange: Ambil 1 desain aktif dan buat 1 draft project milik Customer A
    const { data: activeDesign, error: designErr } = await adminClient
      .from("designs")
      .select("id, estimasi_biaya")
      .eq("is_active", true)
      .limit(1)
      .single();
    expect(designErr).toBeNull();
    expect(activeDesign).not.toBeNull();

    const { data: createdProject, error: projectErr } = await adminClient
      .from("projects")
      .insert({
        customer_id: customerA.user.id,
        design_id: activeDesign!.id,
        alamat_proyek: `Jl. Uji Isolasi ${uniqueSuffix}`,
        budget_proyek: Number(activeDesign!.estimasi_biaya),
        status: "draft",
      })
      .select("id, customer_id, status")
      .single();
    expect(projectErr).toBeNull();
    const projectId = createdProject!.id;
    cleanup.trackProject(projectId);

    // Act 1: Customer B mencoba memodifikasi / mengakses proyek Customer A via API
    const deleteAttempt = await apiRequest(`/api/projects/${projectId}`, {
      method: "DELETE",
      session: customerB,
    });
    const payAttempt = await apiRequest(`/api/projects/${projectId}/pay`, {
      method: "POST",
      session: customerB,
      body: { payment_stage_id: crypto.randomUUID() },
    });
    const resolutionAttempt = await apiRequest(
      `/api/projects/${projectId}/resolutions/${crypto.randomUUID()}/decision`,
      {
        method: "POST",
        session: customerB,
        body: { decision: "approve" },
      },
    );

    // Assert 1: Semua API menolak akses lintas user
    expect(deleteAttempt.status).toBe(404);
    expect(payAttempt.status).toBe(404);
    expect(resolutionAttempt.status).toBe(404);

    // Act 2: Direct Supabase RLS check menggunakan client berautentikasi masing-masing user
    const { data: rlsRowsForB, error: rlsErrB } = await customerB.supabase
      .from("projects")
      .select("id")
      .eq("id", projectId);
    const { data: rlsRowsForA, error: rlsErrA } = await customerA.supabase
      .from("projects")
      .select("id, customer_id")
      .eq("id", projectId);

    // Assert 2: RLS menyembunyikan proyek Customer A dari Customer B, namun terlihat oleh Customer A
    expect(rlsErrB).toBeNull();
    expect(rlsRowsForB).toEqual([]);
    expect(rlsErrA).toBeNull();
    expect(rlsRowsForA).toHaveLength(1);
    expect(rlsRowsForA![0].customer_id).toBe(customerA.user.id);

    // Assert 3: Bukti perubahan DB (proyek tetap utuh, tidak terhapus oleh Customer B)
    const { data: dbCheck } = await adminClient
      .from("projects")
      .select("id, status, customer_id")
      .eq("id", projectId)
      .single();
    expect(dbCheck?.id).toBe(projectId);
    expect(dbCheck?.status).toBe("draft");
  });

  it("A.7 Admin menyetujui mandor pending dan perubahan tersimpan di Supabase", async () => {
    const adminClient = getTestAdminClient();
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);

    const notificationSpy = vi
      .spyOn(notificationModule, "notifyMandorApproved")
      .mockResolvedValue(undefined);

    const uniqueSuffix = `${Date.now()}-${crypto.randomUUID()}`;
    const email = `mandor-approval-${uniqueSuffix}@way2home.test`;
    const password = `${crypto.randomUUID()}Aa1!`;
    const fullName = "Mandor Approval Integration Test";
    const { data: created, error: createError } =
      await adminClient.auth.admin.createUser({
        email,
        password,
        email_confirm: true,
        user_metadata: { full_name: fullName, role: "mandor" },
      });

    expect(createError).toBeNull();
    expect(created.user).not.toBeNull();
    const mandorId = created.user!.id;
    cleanup.trackUser(mandorId);

    const { data: adminProfile, error: adminProfileError } = await adminClient
      .from("profiles")
      .select("is_test_user")
      .eq("id", adminSession.user.id)
      .single();
    expect(adminProfileError).toBeNull();

    const { error: profileUpsertError } = await adminClient
      .from("profiles")
      .upsert({
        id: mandorId,
        role: "mandor",
        full_name: fullName,
        is_test_user: adminProfile!.is_test_user,
      });
    expect(profileUpsertError).toBeNull();

    const { error: mandorUpsertError } = await adminClient
      .from("mandor_profiles")
      .upsert({ id: mandorId, status: "pending" });
    expect(mandorUpsertError).toBeNull();

    const { data: pendingProfile, error: pendingProfileError } =
      await adminClient
        .from("mandor_profiles")
        .select("status")
        .eq("id", mandorId)
        .single();
    expect(pendingProfileError).toBeNull();
    expect(pendingProfile?.status).toBe("pending");

    await saveMandorDecision(adminSession.supabase, mandorId, "approve");

    const { data: approvedProfile, error: approvedProfileError } =
      await adminClient
        .from("mandor_profiles")
        .select("status, verified_by, verified_at")
        .eq("id", mandorId)
        .single();
    expect(approvedProfileError).toBeNull();
    expect(approvedProfile?.status).toBe("approved");
    expect(approvedProfile?.verified_by).toBe(adminSession.user.id);
    expect(approvedProfile?.verified_at).toBeTruthy();
    expect(notificationSpy).toHaveBeenCalledWith(mandorId);
  });
});
