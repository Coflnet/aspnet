#!/usr/bin/env bash
# Usage: test.sh IMAGE   Checks what the services rely on.
set -euo pipefail
docker run --rm --read-only --tmpfs /tmp --cap-drop ALL --entrypoint sh "$1" -ec '
  test "$(id -u)" = 1654
  test "$PWD" = /app
  touch /tmp/writable
  dotnet --list-runtimes | grep "Microsoft.AspNetCore.App 10\.0\."
'
