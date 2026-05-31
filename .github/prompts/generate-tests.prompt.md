---
description: "Generate tests for selected ShelfCheck code following backend pytest or Android JUnit/Compose conventions."
agent: qa-engineer
argument-hint: "File, function, or feature to test"
---
Generate tests for: `${input:target}`

Follow [testing strategy](../../docs/operations/testing.md) and the
[tests instructions](../../.github/instructions/tests.instructions.md).

- Cover happy paths, edge cases, and error scenarios.
- Follow existing test patterns in the codebase.
- Use descriptive names: `test_<unit>_<condition>_<expected>`.
- Mock third-party provider clients; never hit real external APIs.
- Keep tests deterministic and offline.
- For backend, prefer service-layer coverage over route-only tests.
- For Android, cover ViewModels, DAOs, and parsing logic.

If fixing a bug, first write a failing test that reproduces it.
