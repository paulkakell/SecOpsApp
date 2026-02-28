#!/usr/bin/env sh
set -eu

: "${APP_PORT:=8080}"

# FastAPI / Starlette (uvicorn)
#   export UVICORN_APP='app.main:app'
#   export UVICORN_EXTRA='--proxy-headers --forwarded-allow-ips=*'
if [ -n "${UVICORN_APP:-}" ]; then
  exec uvicorn "$UVICORN_APP" --host 0.0.0.0 --port "$APP_PORT" ${UVICORN_EXTRA:-}
fi

# Gunicorn (commonly used for production)
#   export GUNICORN_APP='app.main:app'
#   export GUNICORN_EXTRA='--workers 2'
if [ -n "${GUNICORN_APP:-}" ]; then
  exec gunicorn "$GUNICORN_APP" -k uvicorn.workers.UvicornWorker --bind "0.0.0.0:${APP_PORT}" ${GUNICORN_EXTRA:-}
fi

# Generic Python module entrypoint
#   export PYTHON_MODULE='mdr_app'
if [ -n "${PYTHON_MODULE:-}" ]; then
  exec python -m "$PYTHON_MODULE"
fi

echo "[start-python] No start command configured."
echo "Set one of: UVICORN_APP, GUNICORN_APP, PYTHON_MODULE."
exit 1
