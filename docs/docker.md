Docker workflow

1) Prerequisites
- Docker Desktop (Mac/Windows) or Docker Engine + Docker Compose v2 (Linux)

2) One-time setup
- Copy env template:
  cp .env.example .env
- Edit .env values as needed.

3) Run locally
- Python profile:
  docker compose --profile python up --build

- Node profile:
  docker compose --profile node up --build

The app container expects a /health endpoint on port 8080. If your app differs, update:
- EXPOSE / HEALTHCHECK in the Dockerfile
- APP_PORT in .env and compose.yaml

4) Migrations
By default, the entrypoint will run ./scripts/migrate.sh if:
- RUN_MIGRATIONS=1 (in .env)
- scripts/migrate.sh is executable

Edit scripts/migrate.sh to match your migration tool (Alembic, Django, Prisma, etc.).

5) Running tests in containers
- Python examples:
  docker compose --profile python run --rm app-python pytest -q
  docker compose --profile python run --rm app-python ruff check .
  docker compose --profile python run --rm app-python mypy .

- Node examples:
  docker compose --profile node run --rm app-node npm test
  docker compose --profile node run --rm app-node npm run lint

6) Production notes
- Prefer building and publishing an immutable image (CI/CD), then deploying that image.
- Avoid bind-mounting source code in production.
- Run DB migrations as a dedicated release step/job (not as part of every container start).
- Send logs to stdout/stderr and let the platform aggregate them.
- Use secrets management (Docker secrets, vault, CI-managed secrets) instead of committing .env files.

7) Troubleshooting
- Port conflicts: change APP_PORT in .env.
- DB not ready: compose waits on db healthcheck, but first boot can take longer; re-run.
- If node_modules disappears when mounting code: keep node_modules as a named volume (compose.override.yaml already does this).
