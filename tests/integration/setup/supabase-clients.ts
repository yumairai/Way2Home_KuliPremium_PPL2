import { createClient, type SupabaseClient } from "@supabase/supabase-js";
import type { Database } from "@/types/database.types";
import { getIntegrationEnv } from "./env";

let cachedAdminClient: SupabaseClient<Database> | null = null;

/**
 * Service-role Supabase client strictly for test runner setup,
 * direct DB state assertions, and cleanup. Never exposed to browser/UI.
 */
export function getTestAdminClient(): SupabaseClient<Database> {
  if (cachedAdminClient) return cachedAdminClient;

  const { supabaseUrl, serviceRoleKey } = getIntegrationEnv();

  cachedAdminClient = createClient<Database>(supabaseUrl, serviceRoleKey, {
    auth: {
      autoRefreshToken: false,
      persistSession: false,
    },
  });

  return cachedAdminClient;
}

/**
 * Unauthenticated anon Supabase client for testing anon restrictions / RLS.
 */
export function createAnonTestClient(): SupabaseClient<Database> {
  const { supabaseUrl, supabaseAnonKey } = getIntegrationEnv();
  return createClient<Database>(supabaseUrl, supabaseAnonKey, {
    auth: {
      autoRefreshToken: false,
      persistSession: false,
    },
  });
}
