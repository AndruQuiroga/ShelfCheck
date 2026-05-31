# ShelfCheck — Documentation Index

> **Note:** This file was previously named `shelf-hub-repo-start.md` and used the working name "Shelf Hub."  
> The project has been renamed to **ShelfCheck**. All content has been split into focused docs below.

---

## docs/product/

| File | Contents |
|---|---|
| [overview.md](docs/product/overview.md) | Executive summary, product definition, principles, user stories, non-goals |
| [roadmap.md](docs/product/roadmap.md) | Phased roadmap and first GitHub issues |

## docs/architecture/

| File | Contents |
|---|---|
| [overview.md](docs/architecture/overview.md) | High-level architecture, stack recommendations, monorepo layout |
| [data-model.md](docs/architecture/data-model.md) | Full PostgreSQL schema (households, works, editions, copies, etc.) |
| [ownership-states.md](docs/architecture/ownership-states.md) | Lookup result statuses and display labels |
| [matching.md](docs/architecture/matching.md) | Matching engine, confidence scoring, ISBN normalization |
| [api.md](docs/architecture/api.md) | REST API endpoints reference |
| [backend-services.md](docs/architecture/backend-services.md) | Metadata resolver, match engine, import processor, search |
| [sync.md](docs/architecture/sync.md) | Offline-first sync, mutation queue, conflict handling |

## docs/integrations/

| File | Contents |
|---|---|
| [strategy.md](docs/integrations/strategy.md) | Libby, Goodreads, Google Books, Open Library, Calibre, Audiobookshelf, overlay decision |

## docs/mobile/

| File | Contents |
|---|---|
| [key-experiences.md](docs/mobile/key-experiences.md) | Share-to-check, Bookstore Mode, Shelf QR, Remove/Archive, Home Dashboard |
| [android-platform.md](docs/mobile/android-platform.md) | Sharesheet, App Links, widgets, Quick Settings tile, offline-first |
| [modules.md](docs/mobile/modules.md) | Kotlin/Compose module breakdown |
| [screens.md](docs/mobile/screens.md) | Screen-by-screen UX notes |

## docs/operations/

| File | Contents |
|---|---|
| [deployment.md](docs/operations/deployment.md) | Docker Compose, Proxmox, env vars, backups, remote access |
| [security.md](docs/operations/security.md) | Auth, authorization, secrets, Android permissions |
| [ci-cd.md](docs/operations/ci-cd.md) | GitHub Actions CI/CD and versioning |
| [testing.md](docs/operations/testing.md) | Backend, Android, and end-to-end test strategy |

## docs/design/

| File | Contents |
|---|---|
| [language.md](docs/design/language.md) | Tone, visual direction, UX rules, smart lists, open questions |

## docs/agents/

| File | Contents |
|---|---|
| [implementation-notes.md](docs/agents/implementation-notes.md) | Rules and references for coding agents |

## docs/starters/

| File | Contents |
|---|---|
| [makefile-starter.md](docs/starters/makefile-starter.md) | Makefile template |
| [docker-compose-starter.md](docs/starters/docker-compose-starter.md) | Docker Compose template |
| [android-manifest-snippets.md](docs/starters/android-manifest-snippets.md) | AndroidManifest.xml snippets for camera, share, and App Links |
