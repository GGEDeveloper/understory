import { config } from "dotenv";
import { fileURLToPath } from "node:url";
import { resolve, dirname } from "node:path";

// This file lives at packages/core/src/env.ts — three levels up is the repo root.
const repoRoot = resolve(dirname(fileURLToPath(import.meta.url)), "../../..");

/**
 * Load the repo-root .env into process.env. Existing env vars always win
 * (dotenv default) so explicit `-e VAR=...` / container / shell env still
 * overrides the file. Safe to call from any entry point (CLI, HTTP server,
 * MCP stdio) regardless of cwd.
 */
export function loadEnvFile(): void {
  config({ path: resolve(repoRoot, ".env") });
}
