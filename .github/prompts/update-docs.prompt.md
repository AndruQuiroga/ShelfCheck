---
description: "Update ShelfCheck docs to match changed implementation behavior, keeping product truth, diagrams, and API examples in sync."
argument-hint: "Area, PR, or behavior that changed"
---
Update docs for: `${input:target}`

Follow the [docs instructions](../../.github/instructions/docs.instructions.md).

1. Identify which docs in [docs/](../../docs/README.md) are affected by the change.
2. Update prose, diagrams, schemas, and API examples to match actual behavior.
3. Keep supported vs unsupported integrations honest.
4. Use the name **ShelfCheck** consistently; preserve Work / Edition / Copy vocabulary.
5. Update cross-links and the docs index table if files were added or moved.
6. Run `make docs-lint`.

Report which docs changed and any remaining gaps.
