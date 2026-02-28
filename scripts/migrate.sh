#!/usr/bin/env sh
set -eu

# Configure this for your project.
#
# Common examples:
#   Alembic (SQLAlchemy):
#     alembic upgrade head
#
#   Django:
#     python manage.py migrate --noinput
#
#   Prisma:
#     npx prisma migrate deploy
#
#   Flyway/Liquibase:
#     flyway migrate
#
# IMPORTANT:
#   - Keep this script idempotent.
#   - Prefer "migrate on release" in production (CI/CD job) vs "migrate on every container start".

echo "[migrate] No migrations configured. Edit scripts/migrate.sh." 
