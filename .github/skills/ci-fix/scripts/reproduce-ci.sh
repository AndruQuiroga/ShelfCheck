#!/usr/bin/env bash
# Reproduce ShelfCheck CI checks locally. Pass an area, or run all.
# Usage: .github/skills/ci-fix/scripts/reproduce-ci.sh [backend|android|docs|security|all]
set -uo pipefail

area="${1:-all}"
status=0

run() {
  echo "=== $* ==="
  "$@" || status=1
}

case "$area" in
  backend)  run make backend-lint; run make backend-test ;;
  android)  run make android-lint; run make android-test ;;
  docs)     run make docs-lint ;;
  security) run make secret-scan ;;
  all)
    run make backend-lint; run make backend-test
    run make android-lint; run make android-test
    run make docs-lint
    run make secret-scan
    ;;
  *)
    echo "Unknown area: $area (expected backend|android|docs|security|all)" >&2
    exit 2
    ;;
esac

if [ "$status" -ne 0 ]; then
  echo "One or more checks failed."
else
  echo "All requested checks passed."
fi
exit "$status"
