#!/usr/bin/env bash
set -euo pipefail

if ! command -v apk >/dev/null 2>&1; then
  exit 0
fi

echo "The Playwright extension does not support Alpine Linux." >&2
echo "Playwright's bundled browsers require glibc." >&2
exit 1
