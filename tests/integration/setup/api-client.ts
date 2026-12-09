import { getIntegrationEnv } from "./env";
import type { AuthenticatedSession } from "./auth-session";

export interface ApiResponse<T = unknown> {
  status: number;
  ok: boolean;
  headers: Headers;
  data: T;
  rawText: string;
}

export async function apiRequest<T = unknown>(
  routePath: string,
  options: {
    method?: string;
    session?: AuthenticatedSession;
    body?: unknown;
    formData?: FormData;
    headers?: Record<string, string>;
  } = {},
): Promise<ApiResponse<T>> {
  const { baseUrl } = getIntegrationEnv();
  const url = `${baseUrl}${routePath.startsWith("/") ? routePath : `/${routePath}`}`;

  const headers = new Headers(options.headers);
  if (options.session) {
    const cookieHeader = options.session.getCookieHeader();
    if (cookieHeader) {
      headers.set("Cookie", cookieHeader);
    }
  }

  let requestBody: BodyInit | undefined;
  if (options.formData) {
    requestBody = options.formData;
  } else if (options.body !== undefined) {
    if (!headers.has("Content-Type")) {
      headers.set("Content-Type", "application/json");
    }
    requestBody =
      typeof options.body === "string"
        ? options.body
        : JSON.stringify(options.body);
  }

  const response = await fetch(url, {
    method: options.method ?? "GET",
    headers,
    body: requestBody,
  });

  const rawText = await response.text();
  let data: T;
  try {
    data = (rawText ? JSON.parse(rawText) : null) as T;
  } catch {
    data = rawText as unknown as T;
  }

  return {
    status: response.status,
    ok: response.ok,
    headers: response.headers,
    data,
    rawText,
  };
}
