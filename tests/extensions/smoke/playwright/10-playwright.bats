#!/usr/bin/env bats

@test "Playwright renders with Chromium" {
  run docker run --rm \
    --entrypoint /bin/bash \
    "${AICAGE_EXTENSION_IMAGE}" \
    -lc '
      set -euo pipefail
      command -v playwright
      playwright --version
      test -d /opt/playwright-browsers
      playwright screenshot --browser chromium "data:text/html,<h1>Playwright</h1>" /tmp/playwright.png
      test -s /tmp/playwright.png
    '
  [ "$status" -eq 0 ]
}
