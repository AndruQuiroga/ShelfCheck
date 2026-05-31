---
description: "Create a scoped implementation plan for a ShelfCheck feature, broken down across backend, Android, data model, API, tests, and docs."
agent: product-planner
argument-hint: "Feature idea or GitHub issue number"
---
Plan this ShelfCheck feature: `${input:feature}`

First read the relevant context:

- [Product overview](../../docs/product/overview.md)
- [Architecture overview](../../docs/architecture/overview.md)
- [Integration strategy](../../docs/integrations/strategy.md)
- [AGENTS.md](../../AGENTS.md) for product rules and non-goals

Return a plan with these sections:

1. Problem / user value
2. User story
3. Scope
4. Non-goals (confirm it does not violate ShelfCheck non-goals)
5. UX flow
6. Backend changes
7. Android changes
8. Data model changes (preserve Work / Edition / Copy)
9. API contract changes
10. Test plan
11. Documentation updates
12. Rollout plan, risks, and assumptions

Do not write code. Produce a plan an engineer can execute directly.
