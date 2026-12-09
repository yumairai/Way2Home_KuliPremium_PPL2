import { createServerClient } from "@supabase/ssr";
import type { SupabaseClient, User } from "@supabase/supabase-js";
import type { Database, UserRole } from "@/types/database.types";
import { getIntegrationEnv } from "./env";
import { getTestAdminClient } from "./supabase-clients";

export type TestAccountRole = "customer" | "admin" | "pengawas" | "mandor";

export interface AuthenticatedSession {
  role: UserRole;
  user: User;
  supabase: SupabaseClient<Database>;
  getCookieHeader: () => string;
  getCookies: () => Array<{ name: string; value: string }>;
  signOut: () => Promise<void>;
}

/**
 * Performs a real Supabase Auth login using `@supabase/ssr` with an in-memory
 * cookie jar so the resulting cookies match what Next.js `createClient()` reads.
 */
export async function signInWithCredentials(
  email: string,
  password: string,
): Promise<AuthenticatedSession> {
  const { supabaseUrl, supabaseAnonKey } = getIntegrationEnv();
  const cookieJar = new Map<string, string>();

  const supabase = createServerClient<Database>(supabaseUrl, supabaseAnonKey, {
    cookies: {
      getAll() {
        return Array.from(cookieJar.entries()).map(([name, value]) => ({
          name,
          value,
        }));
      },
      setAll(cookiesToSet) {
        for (const { name, value } of cookiesToSet) {
          if (!value) {
            cookieJar.delete(name);
          } else {
            cookieJar.set(name, value);
          }
        }
      },
    },
  });

  const { data, error } = await supabase.auth.signInWithPassword({
    email,
    password,
  });

  if (error || !data.user || !data.session) {
    throw new Error(
      `Failed to sign in test account ${email}: ${error?.message ?? "No session"}`,
    );
  }

  const admin = getTestAdminClient();
  const { data: profile, error: profileErr } = await admin
    .from("profiles")
    .select("role")
    .eq("id", data.user.id)
    .single();

  if (profileErr || !profile) {
    throw new Error(
      `Authenticated user ${email} (${data.user.id}) has no row in public.profiles.`,
    );
  }

  return {
    role: profile.role,
    user: data.user,
    supabase,
    getCookieHeader: () =>
      Array.from(cookieJar.entries())
        .map(([name, value]) => `${name}=${value}`)
        .join("; "),
    getCookies: () =>
      Array.from(cookieJar.entries()).map(([name, value]) => ({ name, value })),
    signOut: async () => {
      await supabase.auth.signOut();
      cookieJar.clear();
    },
  };
}

export async function signInAsRole(
  role: TestAccountRole,
): Promise<AuthenticatedSession> {
  const { accounts } = getIntegrationEnv();
  const creds = accounts[role];
  const session = await signInWithCredentials(creds.email, creds.password);
  if (session.role !== role) {
    throw new Error(
      `Expected ${creds.email} to have role "${role}", but found "${session.role}" in profiles.`,
    );
  }
  return session;
}
