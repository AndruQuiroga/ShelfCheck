# ShelfCheck

ShelfCheck is an Android-first, self-hosted home library inventory app for tracking physical books, shelf locations, duplicates, wishlist overlap, and integrations with book discovery apps.

The core question is:

> Do we own this book, and where is it?

## Features

- Home-owned book inventory
- Barcode scanning (ISBN-13 / EAN-13)
- Shelf/location QR labels
- Share-to-check from Goodreads, Libby, Amazon, browser, and more
- Bookstore Mode for rapid ownership checks while shopping
- Goodreads CSV import and link support
- Libby tag/timeline export and share support
- Removed/previously-owned history
- Offline-first Android app
- Self-hosted FastAPI + PostgreSQL backend

## Non-goals

- No lending / check-out system
- No borrower tracking or due dates
- No Libby or Goodreads credential scraping
- No DRM bypassing
- No mandatory cloud hosting

## Development

### Prerequisites

- Docker + Docker Compose
- Python 3.12 with [Poetry](https://python-poetry.org/)
- Android Studio (for Android development)

### Quick start with Docker

```bash
cp .env.example .env
docker compose up --build
```

### Backend (local)

```bash
cd backend
poetry install
poetry run alembic upgrade head
poetry run uvicorn app.main:app --reload
```

### Android

Open `android/` in Android Studio and run on a device or emulator.

### Useful Make targets

```bash
make up        # start all services
make down      # stop all services
make test      # run backend tests
make lint      # run ruff linter
make migrate   # apply Alembic migrations
```

## Ownership States

| Status | Label | Meaning |
|---|---|---|
| `owned_exact` | ✅ Owned exact copy | Same ISBN or exact edition |
| `owned_different_edition` | 🟢 Same book owned | Same work, different edition |
| `owned_digital` | 🟣 Owned as ebook | Digital copy via Calibre |
| `owned_audio` | 🎧 Owned as audiobook | Via Audiobookshelf |
| `maybe_owned` | ⚠️ Maybe owned | Fuzzy match |
| `previously_owned` | ⚫ Previously owned | Removed/archived |
| `wishlist` | 🟡 On wishlist | Not owned but wanted |
| `not_owned` | ❌ Not owned | No match |

## Documentation

Full specs and design docs live in `docs/`:

| Doc | Contents |
|---|---|
| [Product Overview](docs/product/overview.md) | Vision, principles, user stories, non-goals |
| [Roadmap](docs/product/roadmap.md) | Phases and first GitHub issues |
| [Architecture Overview](docs/architecture/overview.md) | High-level stack, monorepo layout |
| [Data Model](docs/architecture/data-model.md) | PostgreSQL schema |
| [Ownership States](docs/architecture/ownership-states.md) | Lookup statuses and display labels |
| [Matching Engine](docs/architecture/matching.md) | ISBN normalization, confidence scoring |
| [API Specification](docs/architecture/api.md) | REST endpoints reference |
| [Backend Services](docs/architecture/backend-services.md) | Metadata, matching, import, search services |
| [Sync Design](docs/architecture/sync.md) | Offline-first, mutation queue, conflict handling |
| [Integration Strategy](docs/integrations/strategy.md) | Libby, Goodreads, Google Books, Open Library, Calibre, Audiobookshelf |
| [Key Experiences](docs/mobile/key-experiences.md) | Share-to-check, Bookstore Mode, Shelf QR, Remove/Archive |
| [Android Platform](docs/mobile/android-platform.md) | Sharesheet, App Links, widgets, barcode scanning |
| [Android Modules](docs/mobile/modules.md) | Kotlin/Compose module breakdown |
| [Key Screens](docs/mobile/screens.md) | Screen-by-screen UX notes |
| [Deployment](docs/operations/deployment.md) | Docker Compose, Proxmox, env vars, backups |
| [Security & Privacy](docs/operations/security.md) | Auth, authorization, secrets, permissions |
| [CI/CD](docs/operations/ci-cd.md) | GitHub Actions workflows |
| [Testing Strategy](docs/operations/testing.md) | Backend and Android test categories |
| [Design Language](docs/design/language.md) | Tone, visual direction, UX rules, smart lists |
| [Agent Implementation Notes](docs/agents/implementation-notes.md) | Guidance for coding agents |
| [Starters](docs/starters/) | Makefile, Docker Compose, Android manifest snippets |

## License

Private household project — not for public redistribution.
