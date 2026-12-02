#!/usr/bin/env bash
set -euo pipefail

if ! command -v apk >/dev/null 2>&1; then
  exit 0
fi

echo "The CodeQL CLI does not support Alpine Linux." >&2
exit 1
