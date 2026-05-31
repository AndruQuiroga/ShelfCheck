---
description: "Implement a planned ShelfCheck feature as a small vertical slice with tests and docs, following repo conventions."
argument-hint: "Feature name, plan, or issue number"
---
Implement this ShelfCheck feature: `${input:feature}`

Follow [AGENTS.md](../../AGENTS.md) and the targeted instruction files. Approach:

1. Confirm the plan and affected layers. If no plan exists, draft a short one first.
2. For API changes, define Pydantic schemas and the OpenAPI contract before UI assumptions.
3. For schema changes, add a reversible Alembic migration.
4. Implement the smallest vertical slice that delivers user value.
5. Preserve the Work / Edition / Copy model and archive-not-delete behavior.
6. Add or update tests for new behavior.
7. Update affected docs in [docs/](../../docs/README.md).
8. Run `make check` or the smallest relevant subset.
9. Summarize changed files, assumptions, and follow-up work.

Prefer delegating backend work to `backend-engineer` and Android work to `android-engineer`.
