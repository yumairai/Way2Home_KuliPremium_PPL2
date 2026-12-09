import fs from "node:fs";
import path from "node:path";

const PRODUCTION_SUPABASE_REFS = ["oiqbpbheyrsekrlyenyv"];
const DEFAULT_TEST_PASSWORD = "testing123";

let loaded = false;

export function loadIntegrationEnv(): void {
  if (loaded) return;

  const envTestPath = path.resolve(process.cwd(), ".env.test");
  const envLocalPath = path.resolve(process.cwd(), ".env.local");

  if (fs.existsSync(envTestPath)) {
    process.loadEnvFile(envTestPath);
  } else if (fs.existsSync(envLocalPath)) {
    process.loadEnvFile(envLocalPath);
  }

  loaded = true;
}

export interface IntegrationEnvConfig {
  supabaseUrl: string;
  supabaseAnonKey: string;
  serviceRoleKey: string;
  baseUrl: string;
  accounts: {
    customer: { email: string; password: string };
    admin: { email: string; password: string };
    pengawas: { email: string; password: string };
    mandor: { email: string; password: string };
  };
}

export function getIntegrationEnv(): IntegrationEnvConfig {
  loadIntegrationEnv();

  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL?.trim() ?? "";
  const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY?.trim() ?? "";
  const serviceRoleKey = process.env.SUPABASE_SERVICE_ROLE_KEY?.trim() ?? "";
  const baseUrl = (
    process.env.INTEGRATION_BASE_URL?.trim() || "http://localhost:3000"
  ).replace(/\/+$/, "");

  if (!supabaseUrl || !supabaseAnonKey || !serviceRoleKey) {
    throw new Error(
      "Missing NEXT_PUBLIC_SUPABASE_URL, NEXT_PUBLIC_SUPABASE_ANON_KEY, or SUPABASE_SERVICE_ROLE_KEY for integration testing.",
    );
  }

  // Hard guard: never allow running against production Supabase project
  for (const prodRef of PRODUCTION_SUPABASE_REFS) {
    if (supabaseUrl.includes(prodRef)) {
      throw new Error(
        `ABORTED: Integration tests refused to run because NEXT_PUBLIC_SUPABASE_URL points to production ref (${prodRef}).`,
      );
    }
  }

  return {
    supabaseUrl,
    supabaseAnonKey,
    serviceRoleKey,
    baseUrl,
    accounts: {
      customer: {
        email:
          process.env.TEST_CUSTOMER_EMAIL?.trim() ||
          "customer-test@way2home.test",
        password:
          process.env.TEST_CUSTOMER_PASSWORD?.trim() || DEFAULT_TEST_PASSWORD,
      },
      admin: {
        email:
          process.env.TEST_ADMIN_EMAIL?.trim() || "admin-test@way2home.test",
        password:
          process.env.TEST_ADMIN_PASSWORD?.trim() || DEFAULT_TEST_PASSWORD,
      },
      pengawas: {
        email:
          process.env.TEST_PENGAWAS_EMAIL?.trim() ||
          "pengawas-test@way2home.test",
        password:
          process.env.TEST_PENGAWAS_PASSWORD?.trim() || DEFAULT_TEST_PASSWORD,
      },
      mandor: {
        email:
          process.env.TEST_MANDOR_EMAIL?.trim() || "mandor-test@way2home.test",
        password:
          process.env.TEST_MANDOR_PASSWORD?.trim() || DEFAULT_TEST_PASSWORD,
      },
    },
  };
}
