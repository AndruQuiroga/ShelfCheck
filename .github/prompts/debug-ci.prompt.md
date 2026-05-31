---
description: "Diagnose and fix a failing ShelfCheck CI run or GitHub Actions workflow."
argument-hint: "Failing workflow name, run URL, or PR number"
---
Diagnose the CI failure: `${input:target}`

1. Identify which workflow failed: [ci](../../.github/workflows/ci.yml),
   [backend](../../.github/workflows/backend.yml), [android](../../.github/workflows/android.yml),
   [docs](../../.github/workflows/docs.yml), or [security](../../.github/workflows/security.yml).
2. Read the failing job logs and isolate the first real error (ignore cascading failures).
3. Reproduce locally with the matching `make` target (`make backend-test`, `make android-lint`,
   `make docs-lint`, `make secret-scan`, etc.).
4. Fix the root cause — code, test, config, or workflow — not just the symptom.
5. Re-run the local gate to confirm green.
6. Summarize the root cause and the fix.

Do not weaken or skip checks to make CI pass. If a check is genuinely wrong, fix the check and
explain why.
