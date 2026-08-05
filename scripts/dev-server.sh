#!/usr/bin/env bash
# Legacy convenience launcher for the built server (dist/index.js).
# Prefer `pnpm dev` from the repo root for day-to-day development — it runs
# the server (tsx watch) and web UI (vite) together and picks up the repo
# root .env automatically via loadEnvFile().
#
# This script is kept for running the production build standalone. It
# sources the repo-root .env if present; anything already exported in your
# shell takes precedence.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"

if [ -f "$REPO/.env" ]; then
  set -a
  # shellcheck disable=SC1091
  source "$REPO/.env"
  set +a
fi

export BUNDLE_ROOT="${BUNDLE_ROOT:-$REPO/sample-bundle}"
export PORT="${PORT:-3800}"
exec node "$REPO/packages/server/dist/index.js"
