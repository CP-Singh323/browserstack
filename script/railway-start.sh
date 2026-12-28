#!/bin/sh
set -eu

if [ -z "${OPENCODE_SERVER_PASSWORD:-}" ]; then
  echo "OPENCODE_SERVER_PASSWORD must be set before exposing BrowserCode on Railway." >&2
  exit 1
fi

exec bun run --cwd packages/opencode --conditions=browser src/index.ts serve \
  --hostname 0.0.0.0 \
  --port "${PORT:-3000}"
