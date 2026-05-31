#!/usr/bin/env bash
# PreToolUse guard. Blocks obviously destructive shell commands.
# Reads the hook JSON payload on stdin; emits a PreToolUse permission decision on stdout.
set -euo pipefail

payload="$(cat || true)"

# Extract the command string from the tool input, best-effort (jq if present, else grep).
if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$payload" | jq -r '.toolInput.command // .tool_input.command // empty' 2>/dev/null || true)"
else
  cmd="$payload"
fi

deny() {
  cat <<EOF
{
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "permissionDecision": "deny",
    "permissionDecisionReason": "$1"
  }
}
EOF
  exit 2
}

# Dangerous patterns: recursive root deletes, disk wipes, force-push to main, history rewrites.
case "$cmd" in
  *"rm -rf /"* | *"rm -rf ~"* | *"rm -rf ."*)
    deny "Refusing recursive force-delete of a top-level path." ;;
  *":(){:|:&};:"* )
    deny "Refusing fork bomb." ;;
  *"mkfs"* | *"dd if="*"of=/dev/"* )
    deny "Refusing disk-format / raw device write." ;;
  *"git push"*"--force"*"main"* | *"git push"*"-f"*"main"* )
    deny "Refusing force-push to main." ;;
  *"git reset --hard"*"origin/main"* )
    deny "Refusing hard reset onto origin/main." ;;
  *"curl"*"| bash"* | *"wget"*"| sh"* )
    deny "Refusing to pipe a remote script directly into a shell." ;;
esac

# Allow by default.
echo '{"continue": true}'
exit 0
