---
description: "Use when writing or modifying tests — backend pytest tests, Android ViewModel/DAO/instrumentation tests, or end-to-end flow tests."
applyTo: ["backend/tests/**", "android/**/test/**", "android/**/androidTest/**"]
---
# Testing Instructions

See the full strategy in [docs/operations/testing.md](../../docs/operations/testing.md).

## Backend (pytest)

- Cover: ISBN normalization, metadata provider parsing, matching confidence, import parsers,
  copy add/remove/restore, location QR generation, API endpoints, sync conflicts.
- Test the **service layer** directly, not just routes.
- Use fixtures for DB sessions; do not hit real third-party APIs — mock provider clients.
- Name tests descriptively: `test_<unit>_<condition>_<expected>`.

## Android (JUnit / Compose)

- Cover: ViewModels, Room DAOs, sync queue, share-intent parsing, barcode parsing.
- Optional Compose screenshot tests for major screens.
- Keep tests deterministic and offline.

## End-to-End Flows

Protect these critical flows:

- Scan ISBN → add → search → remove → re-lookup as "previously owned".
- Share Goodreads/Libby URL → match owned book.
- Import Goodreads CSV → show Want-to-Read books already owned.
- Scan shelf QR → scan books → verify location assignment.
- Offline add → sync → verify backend state.

## Principle

When fixing a bug, first add a failing test that reproduces it, then make it pass.
