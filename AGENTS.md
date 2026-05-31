# ShelfCheck Agent Guide

This is the cross-agent constitution for ShelfCheck. Every coding agent — Copilot in
VS Code, Copilot CLI, the GitHub coding agent, Claude Code, Codex, or any future agent —
must follow it. Tool-specific files (`.github/copilot-instructions.md`, `CLAUDE.md`)
defer to this document.

## What ShelfCheck Is

ShelfCheck is a **private, self-hosted, Android-first home-library inventory app** for one
household (Andru and Stephanie). It answers one core question fast:

> **"Do we own this book, and where is it?"**

It also answers:

1. Do we own this exact edition, a different edition, an ebook, or an audiobook?
2. Where is the book in the house?
3. Is it a duplicate, a wishlist item, or a previously removed item?
4. Can we connect it to Libby, Goodreads, Google Books, Open Library, Calibre, or
   Audiobookshelf via import/share/deep-link?

The flagship experiences are **Share-to-check** (share a book link from any app and instantly
see whether the household owns it) and **Bookstore Mode** (rapid barcode scanning with instant
ownership feedback).

See [docs/product/overview.md](docs/product/overview.md) for the full product definition.

## Non-Goals (Do Not Build These)

- Do **not** build a book loaning, lending, or check-out system.
- Do **not** create borrower records, due dates, or fines.
- Do **not** scrape private Goodreads or Libby account data.
- Do **not** store third-party passwords or log into Libby/Goodreads with credentials.
- Do **not** fake unsupported OAuth or sync integrations.
- Do **not** make Android overlay/accessibility features the default UX.
- Do **not** build DRM bypass or ebook extraction.
- Do **not** require cloud hosting; it must remain self-hostable.

## Architecture Principles

- **Android-first.** Native Kotlin + Jetpack Compose. See [docs/architecture/overview.md](docs/architecture/overview.md).
- **Backend owns canonical inventory state.** FastAPI + SQLAlchemy 2.0 + PostgreSQL + Redis.
- **Local-first, offline-friendly mobile UX.** Scanning, search, and lookup must degrade
  gracefully offline. See [docs/architecture/sync.md](docs/architecture/sync.md).
- **Connector-style integrations only:** imports, share targets, URLs, deep links, metadata
  matching. See [docs/integrations/strategy.md](docs/integrations/strategy.md).
- **Privacy-first.** This is a personal household library, not a social network.

## The Work / Edition / Copy Model (Critical)

This distinction is load-bearing throughout the data model and must be preserved everywhere:

- **Work** — the abstract book (e.g., *Dune* by Frank Herbert).
- **Edition** — a specific published version (ISBN, format, publisher, year).
- **Copy** — a physical or digital item the household actually owns, with a location and
  ownership state.

Ownership lookups, matching, and deduplication all depend on this hierarchy. See
[docs/architecture/data-model.md](docs/architecture/data-model.md) and
[docs/architecture/ownership-states.md](docs/architecture/ownership-states.md).

Removed copies are **archived, not deleted**, so the app can later report "previously owned."

## Repository Layout

```
backend/   FastAPI service (Python 3.12, SQLAlchemy 2.0, Alembic, PostgreSQL, Redis)
android/   Kotlin + Jetpack Compose app (Room, CameraX, ML Kit, WorkManager)
docs/      Product, architecture, integration, mobile, operations, and design docs
.github/   Agent customizations, instructions, prompts, agents, skills, hooks, workflows
```

`backend/` and `android/` are scaffolded incrementally — they may not all exist yet. Check
before assuming a path.

## Required Workflow

**Before implementation:**

1. Read the relevant docs in [docs/](docs/README.md).
2. Identify the affected layers (backend, Android, database, integrations).
3. Plan the change as a small vertical slice.
4. For API changes: define the contract (Pydantic schemas + OpenAPI) before frontend assumptions.
5. For schema changes: add an Alembic migration.

**While implementing:**

1. Add or update tests for new behavior. See [docs/operations/testing.md](docs/operations/testing.md).
2. Update documentation in the same change when behavior changes.
3. Keep secrets out of code, tests, docs, examples, and logs.

**Before finishing:**

1. Run formatters and the smallest relevant subset of `make check`.
2. Run relevant tests.
3. Summarize the changed files.
4. Call out assumptions and follow-up work.

## Quality Gates

All checks are defined in the [Makefile](Makefile) and mirrored in GitHub Actions. Before
finishing, run `make check` or the smallest relevant subset:

| Command | Purpose |
|---------|---------|
| `make format` | Auto-format backend (ruff) and Android (ktlint) |
| `make lint` | Lint + type-check (ruff, mypy, detekt, Android lint) |
| `make test` | Run backend (pytest) and Android (gradle) tests |
| `make docs-lint` | markdownlint over docs |
| `make secret-scan` | gitleaks secret scan |
| `make check` | All of the above |

CI is the real gate; local checks are fast feedback. Targets are no-ops until the
corresponding `backend/` or `android/` code exists.

## Specialized Agents

This repo defines role-based agents in [.github/agents/](.github/agents/). Prefer delegating
to the right specialist: `product-planner`, `integration-researcher`, `data-modeler`,
`backend-engineer`, `android-engineer`, `qa-engineer`, `security-reviewer`, `release-manager`.

## Golden Rule

Every feature should help answer: **"Do we own this, and where is it?"** If a change does not
serve that question or the supporting workflows, question whether it belongs in v1.
