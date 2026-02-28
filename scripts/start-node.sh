#!/usr/bin/env sh
set -eu

: "${APP_PORT:=8080}"

# Option A: provide an explicit start command
#   export NODE_START='node server.js'
if [ -n "${NODE_START:-}" ]; then
  exec /bin/sh -lc "$NODE_START"
fi

# Option B: rely on npm scripts
if [ -f package.json ]; then
  # Prefer `npm start` if defined.
  if npm run -s | grep -q "^  start$"; then
    exec npm start
  fi

  # Fall back to `npm run dev` (common in dev).
  if npm run -s | grep -q "^  dev$"; then
    exec npm run dev
  fi
fi

echo "[start-node] No start command configured."
echo "Set NODE_START or define an npm script (start or dev)."
exit 1
