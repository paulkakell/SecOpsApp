# Changelog

All notable changes to this project will be documented in this file.

The version format is: <Release Version>.<Feature Update>.<Bug Fix> (xx.xx.xx).

## Unreleased

### Added
- Dockerfiles (Python + Node templates) with non-root runtime user and healthcheck.
- docker compose stack for local development (app + Postgres + Redis).
- Entry point scripts with optional migration hook.
- GitHub Actions example workflow for building and testing container images.

### Notes
- You must set the correct application start command in scripts/start-*.sh (or via environment variables).
