import { spawn, execSync, type ChildProcess } from "node:child_process";
import path from "node:path";
import { getIntegrationEnv } from "./env";

let serverProcess: ChildProcess | null = null;

async function isServerReady(baseUrl: string): Promise<boolean> {
  try {
    const response = await fetch(`${baseUrl}/api/designs`, {
      signal: AbortSignal.timeout(2_000),
    });
    return response.status > 0;
  } catch {
    return false;
  }
}

export async function setup(): Promise<void> {
  const { baseUrl } = getIntegrationEnv();

  // Reuse a running application server; test-recipient emails are suppressed
  // by email.service.ts regardless of the server's environment.
  if (await isServerReady(baseUrl)) {
    return;
  }

  const parsed = new URL(baseUrl);
  const port = parsed.port || "3000";
  const host = parsed.hostname || "localhost";

  const nextBin = path.resolve(
    process.cwd(),
    "node_modules",
    "next",
    "dist",
    "bin",
    "next",
  );

  serverProcess = spawn(
    process.execPath,
    [nextBin, "dev", "--hostname", host, "--port", port],
    {
      cwd: process.cwd(),
      env: { ...process.env, BREVO_API_KEY: "" },
      stdio: "pipe",
    },
  );

  let logs = "";
  serverProcess.stdout?.on("data", (chunk: Buffer) => {
    logs += chunk.toString();
  });
  serverProcess.stderr?.on("data", (chunk: Buffer) => {
    logs += chunk.toString();
  });

  const deadline = Date.now() + 60_000;
  while (Date.now() < deadline) {
    if (serverProcess.exitCode !== null) {
      throw new Error(
        `Next.js integration server exited prematurely (code ${serverProcess.exitCode}).\nLogs:\n${logs.slice(-2000)}`,
      );
    }
    if (await isServerReady(baseUrl)) {
      return;
    }
    await new Promise((resolve) => setTimeout(resolve, 750));
  }

  throw new Error(
    `Timed out waiting for Next.js integration server at ${baseUrl}.\nLogs:\n${logs.slice(-2000)}`,
  );
}

export async function teardown(): Promise<void> {
  if (!serverProcess || serverProcess.pid === undefined) return;

  const pid = serverProcess.pid;
  try {
    if (process.platform === "win32") {
      execSync(`taskkill /pid ${pid} /T /F`, { stdio: "ignore" });
    } else {
      serverProcess.kill("SIGTERM");
    }
  } catch {
    // Process may have already exited
  } finally {
    serverProcess = null;
  }
}
