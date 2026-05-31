---
description: "Use when handling authentication, authorization, secrets, credentials, third-party integrations, Android permissions, logging, or any privacy-sensitive code or config across the repo."
applyTo: ["backend/**/*.py", "android/**/*.kt", "**/*.env*", "docker-compose*.yml", ".github/**"]
---
# Security & Privacy Instructions

ShelfCheck is a private household app. Privacy-first is a product requirement, not a
nice-to-have. See [operations/security.md](../../docs/operations/security.md).

## Hard Rules

- **No secrets in the repo.** No API keys, tokens, passwords, or connection strings in code,
  tests, docs, examples, logs, or commits. Use `.env` (gitignored) and `.env.example` with
  placeholder values only.
- **No third-party credential handling.** Never log into Libby/Goodreads with a username and
  password; never store third-party passwords. Integrations are import/share/deep-link only.
- **No private-account scraping.** Do not scrape Goodreads or Libby private state.
- **No PII in logs.** Do not log personal data, tokens, or full request/response bodies
  containing user content.

## Backend

- Enforce auth on every non-public endpoint; default-deny.
- Use parameterized queries / SQLAlchemy expressions — never string-built SQL.
- Validate and sanitize all external input, including imported files and shared URLs.
- Wrap provider calls behind interfaces with timeouts and rate-limit handling.

## Android

- Request the **minimum** permissions. Camera is for scanning; do not add overlay or
  accessibility-service permissions as default UX.
- Store tokens in EncryptedSharedPreferences / DataStore, never in plain files or logs.
- Use HTTPS only; pin to the self-hosted backend config.

## Config & Hooks

- Review `docker-compose*.yml`, `.env.example`, and `.github/hooks/` changes for accidental
  secret exposure or dangerous commands.

## Quality Gate

`make secret-scan` (gitleaks) must pass. Flag any finding by severity before finishing.
