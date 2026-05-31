---
name: integration-research
description: "Use when researching a book service integration (Libby, Goodreads, Google Books, Open Library, Calibre, Audiobookshelf, Amazon, B&N, StoryGraph) to honestly separate official API support from import/share/deep-link support before building or documenting it."
argument-hint: "Service name (e.g., 'Libby')"
---

# Integration Research

Force honest, structured research before any ShelfCheck integration is built or documented.
Distinguish what is officially supported from what is import/share/deep-link only. Follow the
[integration strategy](../../../docs/integrations/strategy.md).

## When to Use

- Evaluating a new third-party book service.
- Validating or correcting integration claims in docs.
- Scoping an integration feature before implementation.

## Procedure

For the target service, research and document with citations:

1. **Official API** — Is there a public, consumer-accessible API? What auth model?
2. **Export/import** — What can the user export (CSV, OPML, tags, timeline)? Which fields?
3. **Android share / deep links** — Does it expose share targets, App Links, or stable URLs
   ShelfCheck can parse?
4. **Auth model** — OAuth, API key, none, or unsupported?
5. **Rate limits & terms** — Constraints and ToS limits.
6. **Honest verdict** — What ShelfCheck can do today vs not.

## Hard Rules

- Never recommend scraping private account data.
- Never recommend credential login or password storage.
- Mark every unsupported assumption explicitly.
- Update [docs/integrations/strategy.md](../../../docs/integrations/strategy.md) with findings.

## Output

Verdict (Supported / Partial / Import-only / Share-only / Unsupported), capability breakdown
with source URLs, a concrete ShelfCheck recommendation, and the doc update made.
