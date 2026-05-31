# ShelfCheck — Android App Modules

## app

Main Android entry point.

Responsibilities:

- Navigation graph.
- App theme.
- Dependency wiring.
- Deep link routing.
- Share intent routing.

## core:model

Shared Kotlin models:

- Work.
- Edition.
- Copy.
- Location.
- OwnershipStatus.
- IntegrationLink.
- ImportJob.
- LookupResult.

## core:database

Room database:

- Local cache tables.
- Sync queue tables.
- DAO interfaces.
- Migrations.

## core:network

API clients:

- Auth.
- Search.
- Scan.
- Copies.
- Locations.
- Imports.
- Intake.
- Sync.

## core:scanner

Camera and scanning:

- Barcode scanner.
- QR location scanner.
- Scanner session state.
- Bookstore mode helper.

## core:sync

Offline-first sync:

- Mutation queue.
- Conflict handling.
- WorkManager jobs.
- Sync status.

## feature:home

Dashboard.

## feature:scan

Single scan and scan review.

## feature:bookstoremode

Rapid scanning mode.

## feature:shareintake

Share result screen.

## feature:library

Owned library list and filters.

## feature:bookdetails

Work/edition/copy detail pages.

## feature:locations

Location management and QR generation.

## feature:integrations

Connector setup screens.

## feature:settings

Household, sync, backup, privacy, debug.
