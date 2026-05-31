---
name: repo-doc-sync
description: "Use when implementation behavior changes and the ShelfCheck docs must be updated to match — API examples, schemas, diagrams, integration support, and the docs index."
argument-hint: "Area or behavior that changed"
---

# Repo Doc Sync

Keep ShelfCheck docs in lockstep with implementation so they remain repo truth. Follow the
[docs instructions](../../instructions/docs.instructions.md) and the
[docs index](../../../docs/README.md).

## When to Use

- An API contract, schema, or behavior changed.
- Integration support changed (now supported, or newly unsupported).
- Files were added/moved/renamed under `docs/`.

## Procedure

1. **Map the change to docs.** Identify every affected file under [docs/](../../../docs/README.md)
   (product, architecture, integrations, mobile, operations, design).
2. **Update content** — prose, code/API examples, schemas, and diagrams — to match reality.
3. **Keep integrations honest** — supported vs unsupported must reflect the implementation.
4. **Consistency** — use "ShelfCheck" everywhere; preserve Work / Edition / Copy vocabulary.
5. **Index & links** — update the docs index table and fix cross-links if files moved.
6. **Gate** — run `make docs-lint`.

## Output

List of docs changed, what changed, and any remaining gaps to track.
