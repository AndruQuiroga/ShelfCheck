---
description: "Use when writing or editing Markdown documentation in docs/ — product, architecture, integration, mobile, operations, or design docs."
applyTo: "docs/**/*.md"
---
# Documentation Instructions

Docs are repo-maintained product and engineering truth, not marketing. See the
[docs index](../../docs/README.md).

## Rules

- Be explicit about **supported vs unsupported** integrations. Never imply ShelfCheck scrapes
  accounts, stores passwords, or syncs where no real mechanism exists. See
  [integration strategy](../../docs/integrations/strategy.md).
- Mark assumptions clearly (e.g., "Assumption:" or "TBD:").
- Keep docs implementation-oriented and concrete.
- Update diagrams, schemas, and API examples when behavior changes.
- Use the name **ShelfCheck** consistently — never "Shelf Hub" or "Shelfwise".
- Preserve the **Work / Edition / Copy** vocabulary when describing the data model.
- Cross-link related docs with relative Markdown links.
- Reinforce, never contradict, the non-goals in [AGENTS.md](../../AGENTS.md).

## Quality Gate

Run `make docs-lint` (markdownlint) before finishing documentation changes.
