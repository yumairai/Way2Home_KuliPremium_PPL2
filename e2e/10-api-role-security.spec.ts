import { test, expect, Page } from "@playwright/test";

const USERS = {
  admin: {
    email: process.env.TEST_ADMIN_EMAIL!,
    password: process.env.TEST_ADMIN_PASSWORD!,
  },
  pengawas: {
    email: process.env.TEST_PENGAWAS_EMAIL!,
    password: process.env.TEST_PENGAWAS_PASSWORD!,
  },
  mandor: {
    email: process.env.TEST_MANDOR_EMAIL!,
    password: process.env.TEST_MANDOR_PASSWORD!,
  },
};

const ENDPOINTS = {
  admin: "/api/admin/dashboard",
  pengawas: "/api/pengawas/mandors",
  mandor: "/api/mandor/projects",
};

async function login(page: Page, email: string, password: string) {
  await page.goto("/login");
  await page.fill("#email", email);
  await page.fill("#password", password);
  await page.click('button[type="submit"]');
  await expect(page).not.toHaveURL(/\/login/);
}

async function checkEndpoint(page: Page, endpoint: string) {
  return page.evaluate(async (url) => {
    const response = await fetch(url);
    return response.status;
  }, endpoint);
}

test.describe("API Role-Based Access Control", () => {
  test("Admin hanya dapat mengakses endpoint Admin", async ({ page }) => {
    await login(page, USERS.admin.email, USERS.admin.password);

    expect(await checkEndpoint(page, ENDPOINTS.admin)).toBe(200);
    expect(await checkEndpoint(page, ENDPOINTS.pengawas)).toBe(403);
    expect(await checkEndpoint(page, ENDPOINTS.mandor)).toBe(403);
  });

  test("Pengawas hanya dapat mengakses endpoint Pengawas", async ({ page }) => {
    await login(page, USERS.pengawas.email, USERS.pengawas.password);

    expect(await checkEndpoint(page, ENDPOINTS.admin)).toBe(403);
    expect(await checkEndpoint(page, ENDPOINTS.pengawas)).toBe(200);
    expect(await checkEndpoint(page, ENDPOINTS.mandor)).toBe(403);
  });

  test("Mandor hanya dapat mengakses endpoint Mandor", async ({ page }) => {
    await login(page, USERS.mandor.email, USERS.mandor.password);

    expect(await checkEndpoint(page, ENDPOINTS.admin)).toBe(403);
    expect(await checkEndpoint(page, ENDPOINTS.pengawas)).toBe(403);
    expect(await checkEndpoint(page, ENDPOINTS.mandor)).toBe(200);
  });
});