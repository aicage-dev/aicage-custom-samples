#!/usr/bin/env bats

@test "CodeQL present" {
  run docker run --rm \
    --entrypoint /bin/bash \
    "${AICAGE_EXTENSION_IMAGE}" \
    -lc 'command -v codeql && codeql version'
  [ "$status" -eq 0 ]
}
