#!/usr/bin/env bash
# PostToolUse fast feedback. Formats/lints only the areas that changed.
# Non-blocking: warnings are surfaced but do not stop the agent.
set -uo pipefail

changed="$(git diff --name-only 2>/dev/null || true)"
[ -z "$changed" ] && { echo '{"continue": true}'; exit 0; }

note=""

if echo "$changed" | grep -q '^backend/' && [ -d backend ]; then
  ( cd backend && poetry run ruff format . && poetry run ruff check . ) >/dev/null 2>&1 \
    || note="${note}backend lint/format reported issues. "
fi

if echo "$changed" | grep -q '^android/' && [ -d android ]; then
  ( cd android && ./gradlew ktlintFormat ) >/dev/null 2>&1 \
    || note="${note}android ktlint reported issues. "
fi

if echo "$changed" | grep -qE '\.md$'; then
  command -v markdownlint >/dev/null 2>&1 && {
    markdownlint $(echo "$changed" | grep -E '\.md$') >/dev/null 2>&1 \
      || note="${note}markdownlint reported issues. "
  }
fi

if [ -n "$note" ]; then
  printf '{"continue": true, "systemMessage": "%s"}\n' "$note"
else
  echo '{"continue": true}'
fi
exit 0
