# ShelfCheck — Roadmap

## Phase 0 — Repo and Skeleton

Goals:

- Create monorepo.
- Add backend FastAPI skeleton.
- Add Postgres/Redis Docker Compose.
- Add Android project skeleton.
- Add docs.
- Add CI.

Deliverables:

- `GET /health`.
- Android app launches.
- Docker Compose starts.
- README setup works.

## Phase 1 — Core Inventory

Goals:

- Add works/editions/copies/locations.
- Add search.
- Add add/remove/restore copy.
- Add local Android screens.

Deliverables:

- Manually add book.
- Search owned books.
- Remove/archive book.
- Restore book.

## Phase 2 — Barcode Scanning

Goals:

- ML Kit scanner.
- ISBN resolver.
- Google Books/Open Library metadata.
- Add copy from scan.

Deliverables:

- Scan barcode -> metadata -> add physical copy.
- Scan known book -> ownership result.

## Phase 3 — Shelf QR / Bulk Inventory

Goals:

- Location QR generation.
- Active location scan context.
- Batch scanning session.

Deliverables:

- Scan shelf QR -> scan multiple books -> location assigned.

## Phase 4 — Share-to-check

Goals:

- Android share target.
- URL parsers.
- Share result screen.
- Match engine improvements.

Deliverables:

- Share Goodreads/Libby/browser URL -> instant owned/not-owned card.

## Phase 5 — Libby and Goodreads Connect

Goals:

- Libby tag import.
- Libby timeline import.
- Goodreads CSV import.
- Smart lists.

Deliverables:

- Goodreads Want-to-Read books we already own.
- Libby borrowed books we own physically.

## Phase 6 — Polish and Wife Acceptance Test

Goals:

- Beautiful UI.
- Reduce friction.
- Add widgets/Quick Settings tile.
- Improve matching edge cases.
- Add cover cache.

Deliverables:

- Stephanie can use it without explanation.
- Fast lookup from real apps.
- Bookstore Mode feels magical.

## Phase 7 — Optional Power Features

Ideas:

- Calibre sync.
- Audiobookshelf sync.
- Series gap analysis.
- Duplicate cleanup assistant.
- Shelf map/photos.
- Family member preferences.
- Optional ShelfCheck Lens.
- Web admin dashboard.

---

## First GitHub Issues

### Issue 1 — Create monorepo skeleton

Create the initial repository structure with `backend`, `android`, `docs`, `scripts`, and `.github/workflows`.

Acceptance criteria:

- Repo builds minimal backend.
- Android skeleton opens.
- Docker Compose starts Postgres/Redis/API.
- README has setup commands.

### Issue 2 — Backend health and config

Implement FastAPI app with config, logging, health endpoint, and Docker support.

Acceptance criteria:

- `GET /health` returns status/version.
- Environment variables load correctly.
- Tests pass.

### Issue 3 — Database schema baseline

Add SQLAlchemy models and Alembic migration for households, users, works, editions, copies, locations, ownership_events, integration_links, import_jobs, import_rows, wishlist_items, and scan_events.

Acceptance criteria:

- Migration applies cleanly.
- Basic repository tests pass.

### Issue 4 — ISBN normalization service

Implement ISBN normalization/validation utilities.

Acceptance criteria:

- ISBN-10 and ISBN-13 supported.
- Hyphen/space cleanup supported.
- Invalid check digits rejected.
- Tests cover common examples.

### Issue 5 — Metadata resolver

Implement Google Books and Open Library lookup services.

Acceptance criteria:

- Lookup by ISBN.
- Lookup by title/author.
- Normalized edition schema returned.
- Provider cache stored.

### Issue 6 — Core copy API

Implement endpoints to add, remove, restore, move, and search copies.

Acceptance criteria:

- Add copy.
- Remove/archive copy.
- Restore copy.
- Search returns ownership state.

### Issue 7 — Android app skeleton

Create Kotlin Compose app with navigation, theme, dependency injection, and environment config.

Acceptance criteria:

- App opens Home screen.
- Can configure backend URL.
- Health check screen verifies API connectivity.

### Issue 8 — Barcode scanner proof of concept

Add CameraX + ML Kit barcode scanner.

Acceptance criteria:

- Scans ISBN-13.
- Displays raw value.
- Calls `/scan/resolve`.
- Shows result card.

### Issue 9 — Share target proof of concept

Register Android share intent and route shared text/URLs to Share Result screen.

Acceptance criteria:

- ShelfCheck appears in Android Sharesheet for text/URLs.
- Shared URL is displayed in app.
- API receives `/intake/share` request.

### Issue 10 — Location QR flow

Generate and scan location QR codes.

Acceptance criteria:

- Create location.
- Generate QR.
- Scan QR to set active location.
- Scanned books are assigned to active location.
