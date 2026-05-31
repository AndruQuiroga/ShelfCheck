---
name: ci-fix
description: "Use when a ShelfCheck CI run or GitHub Actions workflow fails. Reproduces the failure locally with the matching make target and fixes the root cause without weakening checks."
argument-hint: "Failing workflow or run URL"
---

# CI Fix

Diagnose and fix failing ShelfCheck CI deterministically by reproducing it locally. Workflows
live in [.github/workflows/](../../workflows/).

## When to Use

- A PR check is red (backend, android, docs, or security).
- `main` CI broke after a merge.

## Procedure

1. **Identify the failing workflow and job.** ci, backend, android, docs, or security.
2. **Find the first real error** in the logs; ignore cascading failures.
3. **Reproduce locally** with [reproduce-ci.sh](./scripts/reproduce-ci.sh) or the matching
   target:
   - `make backend-lint` / `make backend-test`
   - `make android-lint` / `make android-test`
   - `make docs-lint`
   - `make secret-scan`
4. **Fix the root cause** — code, test, config, or workflow. Do not weaken or skip checks to
   force green.
5. **Re-run the local gate** until clean.
6. **Summarize** the root cause and fix.

## Output

Root-cause analysis, the fix, and confirmation the local gate passes.
