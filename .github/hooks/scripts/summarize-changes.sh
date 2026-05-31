#!/usr/bin/env bash
# Stop hook. Emits a short summary of changed files at the end of a session.
set -uo pipefail

changed="$(git status --short 2>/dev/null || true)"
if [ -z "$changed" ]; then
  echo '{"continue": true, "systemMessage": "No working-tree changes this session."}'
  exit 0
fi

count="$(printf '%s\n' "$changed" | grep -c . || true)"
files="$(printf '%s\n' "$changed" | sed 's/^/  /' | head -n 40)"

summary="Session changed ${count} file(s):
${files}"

# JSON-escape newlines and quotes.
esc="$(printf '%s' "$summary" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))' 2>/dev/null \
  || printf '"%s"' "$(printf '%s' "$summary" | tr '\n' ' ' | sed 's/"/\\"/g')")"

printf '{"continue": true, "systemMessage": %s}\n' "$esc"
exit 0
