#!/bin/bash
set -euo pipefail

INPUT_VERSION="${1:-}"

if [ -n "$INPUT_VERSION" ]; then
  VERSION="$INPUT_VERSION"
else
  # Version = the newest semver tag of the Docker image the compose file pulls
  # (3 or 4 parts, e.g. 5.2.7 / 5.2.7.1). release.tinymediamanager.org sits
  # behind Cloudflare and stopped answering CI runners on 2026-11-27.
  VERSION=$(curl -fsSL --retry 3 --retry-delay 5 \
    "https://hub.docker.com/v2/repositories/tinymediamanager/tinymediamanager/tags/?page_size=100&ordering=last_updated" \
    | jq -r '[.results[].name | select(test("^[0-9]+\\.[0-9]+\\.[0-9]+(\\.[0-9]+)?$"))]
             | sort_by(split(".") | map(tonumber)) | last // empty') || VERSION=""
fi

[ -z "$VERSION" ] || [ "$VERSION" = "null" ] && { echo "Failed to resolve version for tinyMediaManager" >&2; exit 1; }

echo "VERSION=$VERSION"

if [ -n "${GITHUB_OUTPUT:-}" ]; then
  echo "version=$VERSION" >> "$GITHUB_OUTPUT"
fi
