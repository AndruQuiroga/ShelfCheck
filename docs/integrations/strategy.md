# ShelfCheck — Integration Strategy

## Integration Philosophy

The app should present integrations as "Connectors," but each connector should be explicit about its real capabilities.

Connector types:

1. **Live API connector** — true API sync.
2. **Import connector** — CSV/spreadsheet/manual export.
3. **Share connector** — Android Sharesheet URL intake.
4. **Deep-link connector** — open external app/page.
5. **Local self-hosted connector** — Calibre, Audiobookshelf, etc.

The UX can still say **Connect Libby** or **Connect Goodreads**, but the setup screen should explain what that means.

---

## Libby Connect

### Reality

Libby supports sharing title links from title detail pages, exporting tags, and exporting timeline activity. A normal consumer OAuth-style "Link your Libby account" flow should not be assumed.

### Supported in v1

- Receive Libby title URLs via Android Sharesheet.
- Parse Libby title pages when possible.
- Save Libby links on matched works/editions.
- Import Libby tag spreadsheet exports.
- Import Libby timeline spreadsheet exports.
- Show "Borrowed from Libby before" when known from imports.
- Show "Tagged in Libby" when known from imports.
- Show "Open in Libby" or "Open Libby title page."
- Show physical ownership next to Libby history.

### Not supported in v1

- True Libby OAuth.
- Reading loans/holds automatically from a Libby account.
- Mutating Libby tags.
- Scraping private account state.
- Storing Libby credentials.

### UX Copy

```text
Connect Libby

ShelfCheck can connect to Libby through shared title links and Libby exports.

Supported:
• Share Libby titles to ShelfCheck
• Import Libby tags
• Import Libby timeline
• Link Libby titles to owned physical books

Not supported:
• Automatic account sync
• Reading your current loans or holds directly
```

### Data captured

- Libby URL.
- Title.
- Author.
- Format when available.
- Library/network if present.
- Import source file.
- Tag name.
- Timeline activity type.
- Borrow/read/listen dates if present in export.

---

## Goodreads Connect

### Reality

Goodreads no longer issues new developer keys for its public developer API. Treat Goodreads as an import/share/deep-link integration unless official access changes.

### Supported in v1

- Import Goodreads library export CSV if user provides it.
- Receive Goodreads URLs via Android Sharesheet.
- Parse Goodreads book URLs.
- Store Goodreads book links.
- Store Goodreads shelves/statuses from CSV.
- Store user rating/review metadata if included in export.
- Show "Want to Read books we already own."
- Show "Owned books not on Goodreads shelves."
- Launch Goodreads page externally.

### Not supported in v1

- New Goodreads API OAuth flow.
- Live Goodreads shelf sync.
- Writing shelf changes back to Goodreads.
- Scraping private pages.
- Storing Goodreads credentials.

### UX Copy

```text
Connect Goodreads

ShelfCheck can connect to Goodreads through exported shelves and shared book links.

Supported:
• Import your Goodreads export
• Share Goodreads book pages to ShelfCheck
• Match Goodreads shelves to your home library
• Open linked Goodreads pages

Not supported:
• Live Goodreads account sync
• Editing Goodreads shelves from ShelfCheck
```

### High-value features

- "Want to Read books we already own."
- "Five-star books we own."
- "Books we own but you have not marked as read."
- "Books in a series we partially own."
- "Wishlist duplicates."

---

## Google Books

### Purpose

Google Books should be a primary metadata provider for ISBN lookup and general book search.

### Supported uses

- Search by ISBN.
- Search by title/author.
- Fetch cover, title, author, publisher, publication date, categories, page count, and identifiers.
- Store Google Books volume IDs.
- Optionally support Google Books OAuth later if useful for a user's Google Books library.

### Cautions

- Metadata can be inconsistent.
- ISBN results may point to a nearby but not exact edition.
- Covers can be low resolution.
- Use provider confidence scoring.

---

## Open Library

### Purpose

Open Library should be a secondary metadata provider and work/edition resolver.

### Supported uses

- ISBN lookup.
- Work/edition mapping.
- Author metadata.
- Cover IDs.
- External identifiers.

### Why it matters

Open Library's work/edition distinction is useful for matching "same book, different edition."

---

## Calibre / Calibre-Web

### Purpose

If you have ebooks managed at home, ShelfCheck should be able to treat them as digital copies.

### Supported in later phase

- Import Calibre metadata database.
- Sync ebooks as `digital_copy` records.
- Link works/editions to owned physical copies.
- Show "owned as ebook" in lookup results.

### Deployment options

- Read-only access to Calibre library database.
- Calibre Content Server integration.
- Calibre-Web API or database integration, depending on setup.

---

## Audiobookshelf

### Purpose

If you self-host audiobooks, Audiobookshelf can become the cleanest true integration.

### Supported in later phase

- Sync audiobook library.
- Match audiobooks to works/editions.
- Show "owned as audiobook."
- Deep-link to Audiobookshelf item.
- Track listening metadata if desired.

---

## Amazon / Barnes & Noble / StoryGraph / Generic Browser

### Purpose

These are discovery sources.

### Supported in v1

- Receive shared URL.
- Parse ISBN/title/author from page metadata when possible.
- Resolve to known work/edition.
- Return ownership result.
- Save source URL if user wants.

### Cautions

- Avoid scraping at scale.
- Avoid account-specific pages.
- Treat shared pages as one-off user-provided lookup inputs.

---

## Android Overlay Decision

### Recommendation

Do **not** build a default always-on overlay over Goodreads or Libby.

### Why

Android overlay and accessibility approaches are powerful but intrusive. They require sensitive permissions, can feel creepy, can break across app updates, and may conflict with platform expectations. ShelfCheck should instead use:

- Android Sharesheet.
- App Links.
- Widgets.
- Quick Settings tile.
- Clipboard-assisted manual lookup.
- Optional user-started "ShelfCheck Lens" experiment later.

### Optional later feature: ShelfCheck Lens

ShelfCheck Lens is an opt-in floating lookup bubble.

Rules:

- User must start it manually.
- It should not silently read screen contents.
- It should support paste/share lookup.
- It should be disable-able at any time.
- It should be clearly marked experimental.
