#!/usr/bin/env bash
# Usage: contents.sh IMAGE   Prints what a service gets from the image: packages, .NET runtimes and settings.
set -euo pipefail
docker run --rm --entrypoint sh "$1" -c 'dpkg-query -W && dotnet --list-runtimes'
docker image inspect -f '{{json .Config}}' "$1"
