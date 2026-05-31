---
description: "Review a ShelfCheck pull request or branch for product fit, privacy/security, code quality, tests, and docs."
agent: security-reviewer
argument-hint: "PR number or branch name"
---
Review `${input:target}`.

Check, in priority order:

1. **Product direction** — Does it preserve the home-inventory focus? Does it avoid
   loaning/check-out features and unrealistic Libby/Goodreads claims?
2. **Privacy & security** — Secrets in code/docs? Third-party credential handling? PII in
   logs? Overbroad Android permissions? Unsafe SQL or background jobs? See
   [security](../../docs/operations/security.md).
3. **Data model** — Is the Work / Edition / Copy distinction preserved? Are removed copies
   archived, not deleted? Are migrations reversible?
4. **Tests** — Are new behaviors covered? See [testing](../../docs/operations/testing.md).
5. **Docs** — Updated in the same change when behavior changed?

Return findings ranked by severity (Critical / High / Medium / Low). Do not edit code.
