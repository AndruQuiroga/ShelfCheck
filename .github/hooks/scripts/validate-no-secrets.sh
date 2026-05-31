#!/usr/bin/env bash
# PostToolUse secret guard. Scans staged + unstaged changes for likely secrets.
# Blocks (decision: block) when a high-confidence secret pattern is found.
set -uo pipefail

diff="$(git diff 2>/dev/null; git diff --cached 2>/dev/null)"
[ -z "$diff" ] && { echo '{"continue": true}'; exit 0; }

# Only consider added lines.
added="$(printf '%s\n' "$diff" | grep -E '^\+' | grep -vE '^\+\+\+' || true)"

# High-confidence patterns. Keep conservative to avoid false positives.
patterns='(AKIA[0-9A-Z]{16})|(ghp_[A-Za-z0-9]{36})|(github_pat_[A-Za-z0-9_]{22,})|(-----BEGIN [A-Z ]*PRIVATE KEY-----)|(xox[baprs]-[A-Za-z0-9-]+)|(AIza[0-9A-Za-z_-]{35})'

if printf '%s\n' "$added" | grep -Eq "$patterns"; then
  cat <<'EOF'
{
  "decision": "block",
  "systemMessage": "Potential secret detected in changes. Remove it and use .env / placeholders before continuing."
}
EOF
  exit 2
fi

# Catch obvious assignments of non-placeholder secrets.
if printf '%s\n' "$added" | grep -Eiq '(secret|password|api[_-]?key|token)[[:space:]]*[:=][[:space:]]*["'\''][^"'\'' ]{12,}'; then
  if ! printf '%s\n' "$added" | grep -Eiq 'change-me|placeholder|example|xx;?|your-'; then
    cat <<'EOF'
{
  "decision": "block",
  "systemMessage": "A credential-like assignment was added. Confirm it is a placeholder, or move it to .env."
}
EOF
    exit 2
  fi
fi

echo '{"continue": true}'
exit 0
