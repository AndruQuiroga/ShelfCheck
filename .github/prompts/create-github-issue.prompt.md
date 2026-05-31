---
description: "Draft a well-scoped ShelfCheck GitHub issue with acceptance criteria, using the repo issue template structure."
argument-hint: "Feature, bug, or task idea"
---
Draft a GitHub issue for: `${input:idea}`

Use the [feature issue template](../../.github/ISSUE_TEMPLATE/feature.md) structure and fill in:

- User value
- Feature scope
- Non-goals (confirm alignment with [AGENTS.md](../../AGENTS.md) non-goals)
- UX flow
- Backend impact
- Android impact
- Data model impact (preserve Work / Edition / Copy)
- Integration impact
- Test plan
- Docs to update
- Acceptance criteria (clear, checkable)

Output ready-to-paste Markdown. If the GitHub MCP tools are available and the user confirms,
create the issue in `AndruQuiroga/ShelfCheck`.
