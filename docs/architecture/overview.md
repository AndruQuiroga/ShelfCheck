# ShelfCheck — Architecture Overview

## High-Level Architecture

```text
Android App
  ├── Local Room DB
  ├── Camera/Barcode Scanner
  ├── Share Intake
  ├── Offline Sync Queue
  └── API Client
        |
        v
Backend API
  ├── FastAPI
  ├── Postgres
  ├── Redis
  ├── Worker Queue
  ├── Metadata Resolver
  ├── Import Processor
  └── Integration Services
        |
        v
External Providers
  ├── Google Books
  ├── Open Library
  ├── Libby shared links/exports
  ├── Goodreads shared links/exports
  ├── Calibre / Calibre-Web
  └── Audiobookshelf
```

## Backend Stack

Recommended:

- Python 3.12.
- FastAPI.
- SQLAlchemy 2.0.
- Alembic.
- Pydantic v2.
- PostgreSQL 16.
- Redis 7.
- RQ, Dramatiq, or Celery for background jobs.
- httpx for provider API requests.
- rapidfuzz for fuzzy matching.
- python-isbnlib or custom ISBN normalization utilities.
- Docker Compose for self-hosting.
- Caddy or Traefik for TLS/reverse proxy.

Optional:

- MinIO or local object storage for cover cache.
- Meilisearch or Typesense for fast search.
- OpenTelemetry/Prometheus/Grafana if you want observability.

## Android Stack

Recommended:

- Kotlin.
- Jetpack Compose.
- Material 3.
- Room.
- WorkManager.
- DataStore.
- CameraX.
- ML Kit Barcode Scanning.
- Retrofit or Ktor Client.
- kotlinx.serialization.
- Coil.
- Hilt or Koin.

## Web/Admin Stack

Optional but useful:

- Next.js or simple FastAPI-served admin UI.
- Use for bulk cleanup, imports, export, family admin, and diagnostics.

Given the product is Android-first, the web UI should not block v1.

---

## Monorepo Layout

```text
shelfcheck/
├── README.md
├── LICENSE
├── .gitignore
├── .env.example
├── docker-compose.yml
├── Makefile
├── docs/
│   ├── README.md
│   ├── product/
│   │   ├── overview.md
│   │   ├── roadmap.md
│   ├── architecture/
│   │   ├── overview.md
│   │   ├── data-model.md
│   │   ├── api.md
│   │   ├── sync.md
│   │   ├── matching.md
│   │   ├── ownership-states.md
│   │   ├── backend-services.md
│   ├── integrations/
│   │   ├── strategy.md
│   ├── mobile/
│   │   ├── key-experiences.md
│   │   ├── android-platform.md
│   │   ├── modules.md
│   │   ├── screens.md
│   ├── operations/
│   │   ├── deployment.md
│   │   ├── security.md
│   │   ├── ci-cd.md
│   │   └── testing.md
│   ├── design/
│   │   └── language.md
│   ├── agents/
│   │   └── implementation-notes.md
│   └── starters/
│       ├── makefile-starter.md
│       ├── docker-compose-starter.md
│       └── android-manifest-snippets.md
├── backend/
│   ├── pyproject.toml
│   ├── alembic.ini
│   ├── Dockerfile
│   ├── app/
│   │   ├── main.py
│   │   ├── core/
│   │   │   ├── config.py
│   │   │   ├── security.py
│   │   │   ├── logging.py
│   │   │   └── errors.py
│   │   ├── api/
│   │   │   ├── router.py
│   │   │   └── v1/
│   │   │       ├── auth.py
│   │   │       ├── books.py
│   │   │       ├── works.py
│   │   │       ├── editions.py
│   │   │       ├── copies.py
│   │   │       ├── locations.py
│   │   │       ├── search.py
│   │   │       ├── scan.py
│   │   │       ├── imports.py
│   │   │       ├── integrations.py
│   │   │       ├── intake.py
│   │   │       └── sync.py
│   │   ├── db/
│   │   │   ├── base.py
│   │   │   ├── session.py
│   │   │   └── models/
│   │   ├── schemas/
│   │   ├── repositories/
│   │   ├── services/
│   │   │   ├── isbn.py
│   │   │   ├── matching.py
│   │   │   ├── metadata.py
│   │   │   ├── search.py
│   │   │   ├── sync.py
│   │   │   └── covers.py
│   │   ├── integrations/
│   │   │   ├── google_books.py
│   │   │   ├── open_library.py
│   │   │   ├── libby.py
│   │   │   ├── goodreads.py
│   │   │   ├── calibre.py
│   │   │   └── audiobookshelf.py
│   │   └── workers/
│   │       ├── jobs.py
│   │       ├── imports.py
│   │       ├── metadata_refresh.py
│   │       └── cover_cache.py
│   ├── tests/
│   └── migrations/
├── android/
│   ├── settings.gradle.kts
│   ├── build.gradle.kts
│   ├── app/
│   ├── core/
│   │   ├── model/
│   │   ├── data/
│   │   ├── database/
│   │   ├── network/
│   │   ├── scanner/
│   │   ├── sync/
│   │   └── designsystem/
│   └── feature/
│       ├── home/
│       ├── search/
│       ├── scan/
│       ├── bookstoremode/
│       ├── shareintake/
│       ├── library/
│       ├── bookdetails/
│       ├── inventory/
│       ├── locations/
│       ├── integrations/
│       ├── imports/
│       └── settings/
├── scripts/
│   ├── dev-backend.sh
│   ├── dev-android.md
│   ├── backup-db.sh
│   ├── restore-db.sh
│   └── generate-location-qr.py
└── .github/
    └── workflows/
        ├── backend-ci.yml
        ├── android-ci.yml
        ├── docker.yml
        └── docs.yml
```
