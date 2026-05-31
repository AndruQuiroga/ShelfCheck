# ShelfCheck — Claude Guide

Claude Code and Claude-based agents: follow [AGENTS.md](AGENTS.md) as the single source of
truth for product rules, architecture principles, the Work/Edition/Copy model, the required
workflow, and quality gates.

Quick reminders:

- ShelfCheck is a private, self-hosted, Android-first home-library inventory app. Core
  question: **"Do we own this book, and where is it?"**
- **Never** build loaning/check-out features, scrape private accounts, store third-party
  passwords, or fake unsupported integrations.
- Preserve the **Work / Edition / Copy** distinction in all data-model work.
- Removed copies are archived, not deleted.
- Backend: FastAPI + SQLAlchemy 2.0 + PostgreSQL + Redis. Android: Kotlin + Jetpack Compose.
- Add tests and update docs in the same change. Run `make check` (or the smallest relevant
  subset) before finishing.

Detailed docs live in [docs/](docs/README.md).
