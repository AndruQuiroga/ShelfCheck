# ShelfCheck — Matching Engine

## Matching Inputs

Inputs can come from:

- ISBN barcode.
- Manually entered ISBN.
- Shared URL.
- Shared text.
- Goodreads CSV row.
- Libby tag export row.
- Libby timeline export row.
- Google Books metadata.
- Open Library metadata.
- Calibre item.
- Audiobookshelf item.

## Matching Order

1. Normalize ISBN.
2. Exact ISBN-13 match against editions.
3. Exact provider external ID match.
4. Existing integration link URL match.
5. Work/edition match via known provider metadata.
6. Title + author normalized exact match.
7. Title + author fuzzy match.
8. Series + title + author match.
9. Manual confirmation.

## Match Confidence

```text
1.00 exact ISBN-13
0.98 exact provider ID
0.95 exact existing URL
0.90 exact normalized title + exact normalized author
0.80 strong fuzzy title + author
0.65 same title, uncertain author
0.50 same series/title fragment
<0.50 no automatic match
```

## Resolution Rules

- Auto-match if confidence >= 0.90 and no conflicts.
- Show "Maybe owned" if confidence is 0.65 to 0.89.
- Do not merge records automatically if multiple candidates are close.
- Manual user decision should create a durable match rule.
- Store match provenance.

## ISBN Normalization

Rules:

- Strip spaces/hyphens.
- Convert ISBN-10 to ISBN-13 when possible.
- Validate check digit.
- Preserve original raw scan value.
- Prefer ISBN-13 for storage.
