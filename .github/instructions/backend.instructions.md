---
description: "Use when writing or modifying backend code in backend/ — FastAPI routes, SQLAlchemy models, Pydantic schemas, Alembic migrations, services, workers, or provider integrations."
applyTo: "backend/**/*.py"
---
# Backend Instructions

Stack: Python 3.12, FastAPI, SQLAlchemy 2.0, Pydantic v2, Alembic, PostgreSQL 16, Redis 7,
httpx, rapidfuzz. See [architecture overview](../../docs/architecture/overview.md).

## Rules

- Request/response bodies use **Pydantic v2** models, never raw dicts.
- Schema changes require an **Alembic migration** in the same change. Migrations must be
  reversible.
- **Do not call third-party APIs directly from route handlers.** Wrap each external metadata
  provider behind a provider interface in `app/integrations/` and call it from a service.
- Keep route handlers thin: validate input, call a service, shape the response.
- Business logic lives in `app/services/`; data access in `app/repositories/`.
- Preserve the **Work / Edition / Copy** model. See [data-model](../../docs/architecture/data-model.md)
  and [matching](../../docs/architecture/matching.md).
- Removed copies are **archived, not deleted** — never hard-delete ownership history.
- Normalize ISBNs through the shared ISBN utility (`app/services/isbn.py`), not ad hoc.
- Long-running work (imports, metadata refresh, cover caching) goes to background workers,
  not request handlers.
- Add or update **service-layer tests** for new behavior. See [testing](../../docs/operations/testing.md).
- Never log secrets, tokens, or PII.

## Quality Gate

Run `make backend-format backend-lint backend-test` (ruff format, ruff check, mypy, pytest)
before finishing backend work.
