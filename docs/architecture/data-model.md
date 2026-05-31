# ShelfCheck — Data Model

## Conceptual Model

```text
Household
  └── User

Work
  └── Edition
        └── Copy
              └── Location

Work / Edition
  └── IntegrationLink

Copy
  └── OwnershipEvent

ImportJob
  └── ImportRow

WishlistItem
  └── Work or Edition
```

### Important distinction

- **Work**: the abstract book, e.g. *The Hobbit*.
- **Edition**: a specific publication/ISBN, e.g. 2012 Mariner paperback.
- **Copy**: the physical object in your house.

This distinction is what lets the app say:

- "You own this exact ISBN."
- "You own the same book, but a different edition."
- "You own this as audiobook only."
- "You used to own this."

---

## Tables

### households

```sql
CREATE TABLE households (
  id UUID PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

### users

```sql
CREATE TABLE users (
  id UUID PRIMARY KEY,
  household_id UUID NOT NULL REFERENCES households(id),
  display_name TEXT NOT NULL,
  email TEXT,
  role TEXT NOT NULL DEFAULT 'member',
  password_hash TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

### works

```sql
CREATE TABLE works (
  id UUID PRIMARY KEY,
  canonical_title TEXT NOT NULL,
  subtitle TEXT,
  sort_title TEXT,
  authors_json JSONB NOT NULL DEFAULT '[]',
  description TEXT,
  subjects_json JSONB NOT NULL DEFAULT '[]',
  series_name TEXT,
  series_index NUMERIC,
  primary_language TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

### editions

```sql
CREATE TABLE editions (
  id UUID PRIMARY KEY,
  work_id UUID REFERENCES works(id),
  title TEXT NOT NULL,
  subtitle TEXT,
  authors_json JSONB NOT NULL DEFAULT '[]',
  isbn10 TEXT,
  isbn13 TEXT,
  publisher TEXT,
  published_date TEXT,
  language TEXT,
  page_count INTEGER,
  format TEXT,
  cover_url TEXT,
  cover_cache_key TEXT,
  provider_ids_json JSONB NOT NULL DEFAULT '{}',
  raw_metadata_json JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(isbn13)
);
```

### locations

```sql
CREATE TABLE locations (
  id UUID PRIMARY KEY,
  household_id UUID NOT NULL REFERENCES households(id),
  name TEXT NOT NULL,
  room TEXT,
  shelf TEXT,
  description TEXT,
  qr_code TEXT UNIQUE,
  sort_order INTEGER NOT NULL DEFAULT 0,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

### copies

```sql
CREATE TABLE copies (
  id UUID PRIMARY KEY,
  household_id UUID NOT NULL REFERENCES households(id),
  edition_id UUID NOT NULL REFERENCES editions(id),
  location_id UUID REFERENCES locations(id),
  owner_user_id UUID REFERENCES users(id),
  acquisition_date DATE,
  acquisition_source TEXT,
  condition TEXT,
  notes TEXT,
  status TEXT NOT NULL DEFAULT 'owned',
  removed_at TIMESTAMPTZ,
  removal_reason TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

Valid `copies.status` values:

- `owned`
- `removed`
- `archived`
- `lost`

Valid `removal_reason` values:

- `donated`
- `sold`
- `gifted`
- `duplicate`
- `lost`
- `discarded`
- `other`

### ownership_events

```sql
CREATE TABLE ownership_events (
  id UUID PRIMARY KEY,
  copy_id UUID NOT NULL REFERENCES copies(id),
  user_id UUID REFERENCES users(id),
  event_type TEXT NOT NULL,
  from_location_id UUID REFERENCES locations(id),
  to_location_id UUID REFERENCES locations(id),
  note TEXT,
  metadata_json JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

Valid event types:

- `added`
- `moved`
- `metadata_updated`
- `removed`
- `restored`
- `archived`
- `deleted`
- `matched_external_link`

### integration_links

```sql
CREATE TABLE integration_links (
  id UUID PRIMARY KEY,
  household_id UUID NOT NULL REFERENCES households(id),
  work_id UUID REFERENCES works(id),
  edition_id UUID REFERENCES editions(id),
  copy_id UUID REFERENCES copies(id),
  provider TEXT NOT NULL,
  external_id TEXT,
  url TEXT,
  link_type TEXT NOT NULL,
  title_at_link_time TEXT,
  author_at_link_time TEXT,
  metadata_json JSONB NOT NULL DEFAULT '{}',
  last_verified_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

Providers:

- `libby`
- `goodreads`
- `google_books`
- `open_library`
- `amazon`
- `barnes_noble`
- `storygraph`
- `calibre`
- `audiobookshelf`
- `manual`

Link types:

- `title_page`
- `book_page`
- `review_page`
- `shelf_entry`
- `borrow_page`
- `digital_copy`
- `audiobook_copy`
- `source_url`

### import_jobs

```sql
CREATE TABLE import_jobs (
  id UUID PRIMARY KEY,
  household_id UUID NOT NULL REFERENCES households(id),
  user_id UUID REFERENCES users(id),
  provider TEXT NOT NULL,
  import_type TEXT NOT NULL,
  filename TEXT,
  status TEXT NOT NULL DEFAULT 'pending',
  total_rows INTEGER NOT NULL DEFAULT 0,
  processed_rows INTEGER NOT NULL DEFAULT 0,
  matched_rows INTEGER NOT NULL DEFAULT 0,
  error_rows INTEGER NOT NULL DEFAULT 0,
  summary_json JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  completed_at TIMESTAMPTZ
);
```

### import_rows

```sql
CREATE TABLE import_rows (
  id UUID PRIMARY KEY,
  import_job_id UUID NOT NULL REFERENCES import_jobs(id),
  row_number INTEGER NOT NULL,
  raw_json JSONB NOT NULL DEFAULT '{}',
  normalized_json JSONB NOT NULL DEFAULT '{}',
  match_status TEXT NOT NULL DEFAULT 'pending',
  matched_work_id UUID REFERENCES works(id),
  matched_edition_id UUID REFERENCES editions(id),
  error_message TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

### wishlist_items

```sql
CREATE TABLE wishlist_items (
  id UUID PRIMARY KEY,
  household_id UUID NOT NULL REFERENCES households(id),
  user_id UUID REFERENCES users(id),
  work_id UUID REFERENCES works(id),
  edition_id UUID REFERENCES editions(id),
  title TEXT NOT NULL,
  authors_json JSONB NOT NULL DEFAULT '[]',
  source_provider TEXT,
  source_url TEXT,
  priority TEXT,
  notes TEXT,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

### scan_events

```sql
CREATE TABLE scan_events (
  id UUID PRIMARY KEY,
  household_id UUID NOT NULL REFERENCES households(id),
  user_id UUID REFERENCES users(id),
  scan_type TEXT NOT NULL,
  raw_value TEXT NOT NULL,
  normalized_value TEXT,
  result_status TEXT,
  matched_work_id UUID REFERENCES works(id),
  matched_edition_id UUID REFERENCES editions(id),
  matched_copy_id UUID REFERENCES copies(id),
  active_location_id UUID REFERENCES locations(id),
  metadata_json JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```
