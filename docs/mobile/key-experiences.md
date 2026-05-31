# ShelfCheck — Key Product Experiences

## Share-to-check

### Summary

Share-to-check is the main seamless integration pattern. From another app, the user taps Share and selects ShelfCheck. ShelfCheck receives the URL/text and resolves it to a book.

### Supported sources

Initial targets:

- Libby title links.
- Goodreads book links.
- Google Books links.
- Open Library links.
- Amazon book links.
- Barnes & Noble links.
- StoryGraph links.
- Generic web pages containing ISBN/title metadata.

### Example: Owned Exact Copy

```text
✅ Owned at home

Fourth Wing
Rebecca Yarros

We own:
• Hardcover — Bedroom shelf, Fantasy row

Matched by:
• ISBN-13 exact match

Actions:
[Open book page] [Show shelf] [Mark duplicate] [Open Goodreads]
```

### Example: Owned Different Edition

```text
🟢 Same book owned, different edition

Pride and Prejudice
Jane Austen

Shared:
• Penguin Classics paperback

We own:
• Barnes & Noble Collectible Edition — Living room classics shelf

Actions:
[Open owned copy] [Add this edition] [Ignore]
```

### Example: Not Owned

```text
❌ Not in your home library

The Familiar
Leigh Bardugo

Related:
• Goodreads: Want to Read
• Libby link saved

Actions:
[Add to wishlist] [Borrow in Libby] [Add physical copy] [Ignore]
```

### Example: Maybe Owned

```text
⚠️ Maybe owned

The Hobbit
J.R.R. Tolkien

Possible matches:
1. The Hobbit — Paperback — Office shelf
2. The Hobbit: Illustrated Edition — Living room shelf

Actions:
[Match #1] [Match #2] [Not the same book]
```

### Requirements

- Must handle `ACTION_SEND` intents for text and URLs.
- Must parse incoming text for URLs, ISBNs, titles, and author names.
- Must resolve known domains with provider-specific parsers.
- Must fall back to generic metadata extraction and search.
- Must save shared links as `integration_links` when matched.
- Must open as a lightweight result screen, not a heavy dashboard.
- Must cache recent results.

---

## Bookstore Mode

### Summary

Bookstore Mode is a rapid scanner for bookstores, thrift shops, library sales, and shelf organization.

### Flow

1. User opens ShelfCheck.
2. Taps **Bookstore Mode**.
3. Camera opens immediately.
4. User scans barcode.
5. App shows ownership state.
6. User scans next book without leaving scanner.

### Scan Result States

```text
✅ Owned exact copy
Bedroom shelf · Hardcover
```

```text
🟢 Same book owned
Different edition: paperback on Office shelf
```

```text
🟡 Wishlist
Not owned, but on Goodreads Want to Read
```

```text
❌ Not owned
[Add to wishlist] [Add copy] [Ignore]
```

```text
⚫ Previously owned
Removed: Donated · March 2026
[Restore] [Add new copy]
```

### Requirements

- Use native camera scanning.
- Prioritize EAN-13 / ISBN-13 barcodes.
- Auto-resolve ISBN metadata.
- Keep scanner open after each scan.
- Maintain a session history.
- Allow undo.
- Allow batch export/share of scanned results.

---

## Shelf QR Location Mode

### Summary

Physical shelf labels solve the hardest part of home inventory: location assignment.

### Concept

The app can generate printable QR codes for shelves or locations.

Example location QR labels:

- `Bedroom / Fantasy Shelf`
- `Office / Bookcase 1 / Top Shelf`
- `Living Room / Classics`
- `Storage / Box 3`

### Flow

1. User creates location in app.
2. App generates QR label.
3. User prints/sticks QR label on shelf.
4. During scanning, user scans shelf QR first.
5. Every subsequent scanned book is assigned to that shelf until changed.

### Example

```text
Location active:
Bedroom Fantasy Shelf

Scan books to add them here.
[Change location] [End session]
```

### Requirements

- QR codes must encode stable location IDs.
- Scanning shelf QR should set active scan context.
- Active location should be visually obvious.
- App should support moving many books to a location at once.
- Backend should track location history with `ownership_events`.

---

## Remove / Archive Book

### Summary

Removing books is a primary workflow, not an afterthought.

### Flow

```text
Remove from home library

Why are you removing this book?
[Donated] [Sold] [Gifted] [Duplicate] [Lost] [Discarded] [Other]

[x] Remember that we used to own this

[Remove book]
```

### Behavior

- Default should archive, not hard-delete.
- Archived books appear as `Previously owned` in future lookups.
- Hard-delete exists only in admin settings.
- Removed copies should not count as owned.
- Removed copies should preserve metadata and history.

---

## Home Dashboard

### Goal

The home screen should feel like a library assistant, not a database.

### Suggested sections

```text
Search your home library
[Do we own this?]

Quick Actions
[Scan] [Bookstore Mode] [Share Import] [Add Location]

Recently Added
Recently Checked
Duplicates to Review
Books Missing Location
Wishlist Books We Already Own
Goodreads Want-to-Read Books We Own
Libby Borrowed Books We Own Physically
Series With Missing Volumes
Recently Removed
```

### Design feel

- Warm, bookish, elegant.
- Fast and calm.
- Use covers where available.
- Avoid admin/database vibes.
- Prioritize "answer cards."
