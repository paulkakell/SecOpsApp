#!/usr/bin/env sh
set -eu

# Optional: run DB migrations at container start.
if [ "${RUN_MIGRATIONS:-0}" = "1" ] && [ -x "./scripts/migrate.sh" ]; then
  echo "[entrypoint] RUN_MIGRATIONS=1 -> running migrations"
  ./scripts/migrate.sh
fi

# Hand off to the main container command.
exec "$@"
