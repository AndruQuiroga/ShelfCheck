# ShelfCheck — Testing Strategy

## Backend Tests

Test categories:

- ISBN normalization.
- Metadata provider parsing.
- Matching confidence.
- Import parsers.
- Copy add/remove/restore.
- Location QR generation.
- API endpoints.
- Sync conflicts.

## Android Tests

Test categories:

- ViewModel tests.
- Room DAO tests.
- Sync queue tests.
- Share intent parsing tests.
- Barcode parsing tests.
- Compose screenshot tests if desired.

## End-to-End Tests

Important flows:

- Scan ISBN -> add book -> search -> remove -> lookup as previously owned.
- Share Goodreads URL -> match owned book.
- Share Libby URL -> match owned book.
- Import Goodreads CSV -> show Want-to-Read books already owned.
- Scan shelf QR -> scan books -> verify location.
- Offline add -> sync -> verify backend state.
