#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <url>" >&2
  exit 1
fi

TARGET_URL="$1"
BODY=$(curl -fsS --connect-timeout 3 "$TARGET_URL")
echo "$BODY" | grep -q "CI/CD Demo"

HEALTH_BODY=$(curl -fsS --connect-timeout 3 "${TARGET_URL}/healthz")
echo "$HEALTH_BODY" | grep -q "healthy"

echo "Smoke test passed: $TARGET_URL"
