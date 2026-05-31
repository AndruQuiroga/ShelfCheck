#!/usr/bin/env bash
# Verify the FastAPI OpenAPI spec is generatable and self-consistent.
# Run from repo root: .github/skills/backend-api-contract/scripts/verify-openapi.sh
set -euo pipefail

if [ ! -d backend ]; then
  echo "skip: backend/ not scaffolded yet."
  exit 0
fi

cd backend

# Dump the OpenAPI schema from the app and fail if it cannot be produced.
poetry run python - <<'PY'
import json
import sys

try:
    from app.main import app
except Exception as exc:  # noqa: BLE001
    print(f"Failed to import app: {exc}", file=sys.stderr)
    sys.exit(1)

spec = app.openapi()
paths = spec.get("paths", {})
if not paths:
    print("OpenAPI spec has no paths.", file=sys.stderr)
    sys.exit(1)

print(f"OpenAPI OK: {len(paths)} path(s).")
# Persist for diffing in CI if desired.
with open("openapi.generated.json", "w", encoding="utf-8") as fh:
    json.dump(spec, fh, indent=2, sort_keys=True)
PY

echo "Wrote backend/openapi.generated.json"
