# ShelfCheck — API Specification

Base path:

```text
/api/v1
```

## Health

```http
GET /health
```

Response:

```json
{
  "status": "ok",
  "version": "0.1.0"
}
```

## Search

```http
GET /search?q={query}&include_removed=false
```

Response:

```json
{
  "query": "hobbit",
  "results": [
    {
      "type": "work",
      "work_id": "uuid",
      "title": "The Hobbit",
      "authors": ["J.R.R. Tolkien"],
      "ownership_status": "owned_exact",
      "owned_count": 2,
      "locations": ["Office shelf", "Living room shelf"],
      "cover_url": "https://..."
    }
  ]
}
```

## Resolve Scan

```http
POST /scan/resolve
```

Request:

```json
{
  "raw_value": "9780547928227",
  "scan_type": "isbn_barcode",
  "active_location_id": "uuid-or-null"
}
```

Response:

```json
{
  "normalized_value": "9780547928227",
  "lookup_status": "owned_exact",
  "match_confidence": 1.0,
  "work": {
    "id": "uuid",
    "title": "The Hobbit",
    "authors": ["J.R.R. Tolkien"]
  },
  "edition": {
    "id": "uuid",
    "isbn13": "9780547928227",
    "format": "paperback"
  },
  "owned_copies": [
    {
      "id": "uuid",
      "location": "Office shelf",
      "status": "owned"
    }
  ],
  "actions": ["open", "add_duplicate", "move", "remove"]
}
```

## Add Copy

```http
POST /copies
```

Request:

```json
{
  "edition_id": "uuid",
  "location_id": "uuid",
  "condition": "good",
  "notes": "Bought used",
  "acquisition_source": "bookstore"
}
```

Response:

```json
{
  "copy_id": "uuid",
  "status": "owned"
}
```

## Remove Copy

```http
POST /copies/{copy_id}/remove
```

Request:

```json
{
  "reason": "donated",
  "note": "Donated duplicate paperback",
  "remember_history": true
}
```

Response:

```json
{
  "copy_id": "uuid",
  "status": "removed",
  "removed_at": "2026-05-31T12:00:00Z"
}
```

## Restore Copy

```http
POST /copies/{copy_id}/restore
```

Request:

```json
{
  "location_id": "uuid",
  "note": "Found it again"
}
```

## Locations

```http
GET /locations
POST /locations
PATCH /locations/{location_id}
DELETE /locations/{location_id}
GET /locations/{location_id}/qr
```

Create request:

```json
{
  "name": "Bedroom Fantasy Shelf",
  "room": "Bedroom",
  "shelf": "Fantasy",
  "description": "Main bedroom bookcase, second shelf"
}
```

## Share Intake

```http
POST /intake/share
```

Request:

```json
{
  "source": "android_share_sheet",
  "mime_type": "text/plain",
  "text": "https://www.goodreads.com/book/show/...",
  "received_at": "2026-05-31T12:00:00Z"
}
```

Response:

```json
{
  "intake_id": "uuid",
  "provider": "goodreads",
  "lookup_status": "owned_different_edition",
  "match_confidence": 0.93,
  "work": {
    "id": "uuid",
    "title": "Pride and Prejudice",
    "authors": ["Jane Austen"]
  },
  "owned_copies": [
    {
      "id": "uuid",
      "edition_title": "Barnes & Noble Collectible Edition",
      "location": "Living room classics shelf"
    }
  ],
  "actions": ["open_owned_copy", "save_link", "add_wishlist"]
}
```

## Imports

```http
POST /imports/goodreads
POST /imports/libby/tags
POST /imports/libby/timeline
GET /imports/{job_id}
GET /imports/{job_id}/rows
POST /imports/{job_id}/commit
POST /imports/{job_id}/cancel
```

Import response:

```json
{
  "job_id": "uuid",
  "status": "queued"
}
```

Import summary:

```json
{
  "job_id": "uuid",
  "provider": "goodreads",
  "status": "completed",
  "total_rows": 1200,
  "matched_rows": 742,
  "new_wishlist_items": 143,
  "already_owned_want_to_read": 38,
  "needs_review": 74
}
```

## Sync

```http
POST /sync/push
POST /sync/pull
GET /sync/state
```

The mobile app should queue offline mutations and push them when online.
