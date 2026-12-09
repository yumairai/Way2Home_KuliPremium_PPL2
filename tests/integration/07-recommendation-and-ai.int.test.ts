import crypto from "node:crypto";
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

type RecommendationInput = {
  location: string;
  style: string;
  area: number;
  bedrooms: number;
  floors: number;
  budget: number;
  flexibility: number;
  priority: "biaya" | "estetik" | "cepat";
};

type RecommendationResponse = {
  recommendations: Array<{
    slug: string;
    match: number;
    distance: number;
    factors: Array<{ label: string; score: number }>;
    climateScore: number | null;
    locationSuitable: boolean;
  }>;
  usedLocationFallback: boolean;
  message: string;
};

type ApiResult = {
  id?: string;
  message?: string;
  success?: boolean;
};

type IssueAnalysisResponse = {
  success: boolean;
  analysis: {
    risk_level: "HIGH" | "MEDIUM" | "LOW";
    summary: string;
    metrics: {
      delay_estimate_days: string;
      overbudget_risk: string;
      cost_notes: string;
    };
    checklist_factors: string[];
    recommended_options: Array<{
      id: string;
      title: string;
      is_primary: boolean;
      description: string;
      cost_impact: string;
      requires_approval: boolean;
    }>;
  };
};

describe("Tahap G — Rekomendasi desain dan analisis kendala AI", () => {
  const cleanup = new IntegrationCleanupTracker();
  const activeSessions: AuthenticatedSession[] = [];

  afterEach(async () => {
    await cleanup.cleanupAll();
  });

  afterAll(async () => {
    await Promise.allSettled(activeSessions.map((session) => session.signOut()));
  });

  async function getRecommendationFixture() {
    const admin = getTestAdminClient();
    const [{ data: designs, error: designsError }, { data: scores, error: scoresError }] =
      await Promise.all([
        admin
          .from("designs")
          .select(
            "slug, gaya_arsitektur, luas_tanah, jumlah_kamar_tidur, jumlah_lantai, estimasi_biaya",
          )
          .eq("is_active", true)
          .limit(1000),
        admin
          .from("design_location_scores")
          .select("slug, lokasi")
          .eq("cocok", true)
          .limit(1000),
      ]);

    if (designsError || scoresError) {
      throw new Error(
        `Could not load recommendation fixtures: ${designsError?.message ?? scoresError?.message}`,
      );
    }

    const designsBySlug = new Map(
      (designs ?? [])
        .filter((design) => Boolean(design.slug))
        .map((design) => [design.slug!, design]),
    );
    const matchingScore = (scores ?? []).find((score) =>
      designsBySlug.has(score.slug),
    );
    if (!matchingScore) {
      throw new Error(
        "Supabase Testing requires an active design with a suitable design_location_scores row.",
      );
    }

    const design = designsBySlug.get(matchingScore.slug);
    if (!design) {
      throw new Error("Could not resolve the design for the location score.");
    }

    return {
      design,
      input: {
        location: matchingScore.lokasi,
        style: design.gaya_arsitektur,
        area: Math.max(1, Number(design.luas_tanah ?? 0)),
        bedrooms: Math.max(1, Number(design.jumlah_kamar_tidur ?? 0)),
        floors: Math.max(1, Number(design.jumlah_lantai ?? 1)),
        budget: Math.max(1, Number(design.estimasi_biaya) * 1.1),
        flexibility: 10,
        priority: "biaya",
      } satisfies RecommendationInput,
    };
  }

  async function createAiIssueFixture() {
    const adminSession = await signInAsRole("admin");
    activeSessions.push(adminSession);
    const isTestUser = await getProfileTestMode(adminSession.user.id);
    const supervisor = await createIntegrationUser(cleanup, {
      role: "pengawas",
      isTestUser,
      fullName: "Pengawas Analisis AI",
    });
    const otherSupervisor = await createIntegrationUser(cleanup, {
      role: "pengawas",
      isTestUser,
      fullName: "Pengawas Lain Analisis AI",
    });
    const customer = await createIntegrationUser(cleanup, {
      role: "customer",
      isTestUser,
      fullName: "Customer Analisis AI",
    });
    const mandor = await createIntegrationUser(cleanup, {
      role: "mandor",
      isTestUser,
      fullName: "Mandor Analisis AI",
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

    const [supervisorSession, otherSupervisorSession, customerSession, mandorSession] =
      await Promise.all([
        signInWithCredentials(supervisor.email, supervisor.password),
        signInWithCredentials(otherSupervisor.email, otherSupervisor.password),
        signInWithCredentials(customer.email, customer.password),
        signInWithCredentials(mandor.email, mandor.password),
      ]);
    activeSessions.push(
      supervisorSession,
      otherSupervisorSession,
      customerSession,
      mandorSession,
    );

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
    const { data: stage, error: stageError } = await admin
      .from("project_stages")
      .select("id")
      .eq("project_id", project.id)
      .order("urutan")
      .limit(1)
      .single();
    if (stageError || !stage) {
      throw new Error(
        `Could not find AI fixture project stage: ${stageError?.message}`,
      );
    }

    const { data: subtask, error: subtaskError } = await admin
      .from("project_subtasks")
      .select("id")
      .eq("project_stage_id", stage.id)
      .order("urutan")
      .limit(1)
      .single();
    if (subtaskError || !subtask) {
      throw new Error(
        `Could not find AI fixture project subtask: ${subtaskError?.message}`,
      );
    }

    const issue = await apiRequest<ApiResult>(
      `/api/mandor/projects/${project.id}/kendala`,
      {
        method: "POST",
        session: mandorSession,
        body: {
          project_stage_id: stage.id,
          project_subtask_id: subtask.id,
          kategori: "MATERIAL_PERALATAN",
          deskripsi:
            "Pemasok terlambat mengirim material konstruksi dan pasokan tertunda.",
          kondisi_pekerjaan: "BERHENTI",
          dampak_waktu_hari: 8,
          informasi_tambahan:
            "Pengiriman material dari pemasok utama belum diterima.",
        },
      },
    );
    expect(issue.status, issue.rawText).toBe(201);
    if (!issue.data.id) {
      throw new Error("Kendala fixture response did not include its id.");
    }

    return {
      admin,
      project,
      supervisor,
      supervisorSession,
      otherSupervisorSession,
      customerSession,
      customer,
      mandorSession,
      issueId: issue.data.id,
    };
  }

  async function isAiServiceAvailable(): Promise<boolean> {
    const baseUrl = (
      process.env.AI_SERVICE_URL?.trim() || "http://127.0.0.1:8000"
    ).replace(/\/+$/, "");
    try {
      const response = await fetch(`${baseUrl}/health`, {
        signal: AbortSignal.timeout(1_500),
      });
      return response.ok;
    } catch {
      return false;
    }
  }

  it("G.1 Customer mendapat ranking desain dari Supabase dengan skala skor valid", async () => {
    const customerSession = await signInAsRole("customer");
    activeSessions.push(customerSession);
    const { input } = await getRecommendationFixture();

    const unauthorized = await apiRequest<ApiResult>(
      "/api/recommendations",
      { method: "POST", body: input },
    );
    expect(unauthorized.status).toBe(401);

    const response = await apiRequest<RecommendationResponse>(
      "/api/recommendations",
      {
        method: "POST",
        session: customerSession,
        body: input,
      },
    );
    expect(response.status, JSON.stringify(response.data)).toBe(200);
    expect(response.data.usedLocationFallback).toBe(false);
    expect(response.data.recommendations.length).toBeGreaterThan(0);
    expect(response.data.recommendations[0].slug).toBeTruthy();
    expect(
      response.data.recommendations.every(
        (item) =>
          Number.isFinite(item.match) &&
          item.match >= 0 &&
          item.match <= 100 &&
          item.locationSuitable &&
          item.climateScore !== null,
      ),
    ).toBe(true);

    const matches = response.data.recommendations.map((item) => item.match);
    expect(matches).toEqual([...matches].sort((a, b) => b - a));
  });

  it("G.2 Rekomendasi menggunakan fallback saat lokasi tidak memiliki skor cocok", async () => {
    const customerSession = await signInAsRole("customer");
    activeSessions.push(customerSession);
    const { input } = await getRecommendationFixture();

    const response = await apiRequest<RecommendationResponse>(
      "/api/recommendations",
      {
        method: "POST",
        session: customerSession,
        body: {
          ...input,
          location: `Lokasi Integration Tidak Terdaftar ${crypto.randomUUID()}`,
        },
      },
    );
    expect(response.status, JSON.stringify(response.data)).toBe(200);
    expect(response.data.usedLocationFallback).toBe(true);
    expect(response.data.recommendations.length).toBeGreaterThan(0);
    expect(
      response.data.recommendations.every(
        (item) =>
          !item.locationSuitable &&
          item.climateScore === null &&
          !item.factors.some((factor) => factor.label === "Kecocokan iklim"),
      ),
    ).toBe(true);
  });

  it("G.3 Analisis kendala hanya untuk Pengawas proyek dan menghasilkan analisis AI/fallback valid", async () => {
    const fixture = await createAiIssueFixture();

    const wrongRole = await apiRequest<ApiResult>(
      `/api/pengawas/kendala/${fixture.issueId}/ai-analysis`,
      { method: "POST", session: fixture.customerSession },
    );
    expect(wrongRole.status).toBe(403);

    const otherSupervisor = await apiRequest<ApiResult>(
      `/api/pengawas/kendala/${fixture.issueId}/ai-analysis`,
      { method: "POST", session: fixture.otherSupervisorSession },
    );
    expect(otherSupervisor.status).toBe(404);

    const aiServiceAvailable = await isAiServiceAvailable();
    const response = await apiRequest<IssueAnalysisResponse>(
      `/api/pengawas/kendala/${fixture.issueId}/ai-analysis`,
      { method: "POST", session: fixture.supervisorSession },
    );
    expect(response.status, JSON.stringify(response.data)).toBe(200);
    expect(response.data.success).toBe(true);

    const { analysis } = response.data;
    expect(["HIGH", "MEDIUM", "LOW"]).toContain(analysis.risk_level);
    expect(analysis.summary.length).toBeGreaterThan(20);
    expect(analysis.metrics.delay_estimate_days).toMatch(
      /^(?:< 1 hari|\d+(?:[–-]\d+)? hari)$/,
    );
    expect([
      "HIGH",
      "MEDIUM",
      "LOW",
      "BELUM DAPAT DINILAI",
    ]).toContain(analysis.metrics.overbudget_risk);
    expect(analysis.metrics.cost_notes.length).toBeGreaterThan(10);
    expect(analysis.checklist_factors.length).toBeGreaterThanOrEqual(4);
    expect(analysis.recommended_options.length).toBeGreaterThanOrEqual(2);
    expect(analysis.recommended_options.length).toBeLessThanOrEqual(3);
    expect(
      analysis.recommended_options.some((option) => option.is_primary),
    ).toBe(true);

    if (!aiServiceAvailable) {
      expect(analysis.risk_level).toBe("HIGH");
      expect(analysis.metrics.delay_estimate_days).toBe("8–11 hari");
    }
  });
});
