# ShelfCheck — Backend Services

## Metadata Resolver

Responsible for:

- ISBN lookup.
- Provider fallback order.
- Metadata normalization.
- Cover selection.
- Edition/work creation.
- Provider cache.

Suggested fallback order for ISBN:

1. Local database.
2. Google Books.
3. Open Library.
4. Optional paid ISBN metadata provider.
5. Manual entry.

## Match Engine

Responsible for:

- Work matching.
- Edition matching.
- Copy ownership status.
- Integration link matching.
- Confidence scoring.
- Ambiguity reporting.

## Import Processor

Responsible for:

- Parsing CSV/spreadsheet files.
- Normalizing rows.
- Creating import previews.
- Matching rows to works/editions.
- Producing "needs review" rows.
- Committing accepted changes.

## Cover Cache

Responsible for:

- Downloading cover images when allowed.
- Storing local thumbnails.
- Avoiding hotlink dependence.
- Refreshing broken covers.

## Search Service

Start with Postgres full-text and trigram search. Add Meilisearch/Typesense later only if needed.

Search fields:

- Title.
- Subtitle.
- Authors.
- ISBN.
- Series.
- Publisher.
- Location.
- Tags.
- Notes.
- External provider IDs.
