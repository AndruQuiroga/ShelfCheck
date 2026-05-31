# Copilot Instructions

Follow [AGENTS.md](../AGENTS.md) first — it is the cross-agent constitution. This file adds
Copilot-specific orientation only.

## Repository

- `android/` — Kotlin, Jetpack Compose, Room, CameraX/ML Kit barcode scanning, Android share
  intake, WorkManager offline sync.
- `backend/` — FastAPI, SQLAlchemy 2.0, Alembic, PostgreSQL, Redis workers, httpx providers.
- `docs/` — product, architecture, integration, mobile, operations, and design docs.

`backend/` and `android/` are scaffolded incrementally; verify a path exists before editing.

## Never Introduce

- Loaning, check-out, or borrower features.
- Libby/Goodreads credential scraping or password storage.
- Unsupported third-party sync or OAuth claims.
- Raw secrets in code, tests, docs, examples, or logs.

## When Adding Features

- Prefer small vertical slices.
- Define API contract changes (Pydantic schemas) before frontend assumptions.
- Add Alembic migrations for schema changes.
- Preserve the **Work / Edition / Copy** model (see [data-model](../docs/architecture/data-model.md)).
- Add tests and update docs in the same change.
- Run `make check` or the smallest relevant subset before finishing.

Specialized agents live in [.github/agents/](agents/); prompts in [.github/prompts/](prompts/).
