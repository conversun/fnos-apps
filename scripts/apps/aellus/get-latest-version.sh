#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../lib/gh-api.sh
source "$SCRIPT_DIR/../../lib/gh-api.sh"

INPUT_VERSION="${1:-}"

# Upstream tags are bare semver (no v prefix): 1.0.0.
if [ -n "$INPUT_VERSION" ]; then
  VERSION="$INPUT_VERSION"
else
  # Not every upstream release ships fnOS packages (1.0.7 was desktop-only),
  # so pick the newest stable release that carries both official FPKs.
  RELEASES=$(gh_releases "YGQ8988/Aellus") || { echo "Failed to resolve version for aellus" >&2; exit 1; }
  VERSION=$(printf '%s' "$RELEASES" | jq -r '
    [.[] | select(.draft | not) | select(.prerelease | not)
         | select(.tag_name as $t
             | ([.assets[].name] | index("Aellus-\($t)-fnos-x64.fpk") != null
                and index("Aellus-\($t)-fnos-arm64.fpk") != null))
    ][0].tag_name // empty')
fi

[ -z "$VERSION" ] || [ "$VERSION" = "null" ] && { echo "Failed to resolve version for aellus" >&2; exit 1; }

echo "VERSION=$VERSION"

if [ -n "${GITHUB_OUTPUT:-}" ]; then
  echo "version=$VERSION" >> "$GITHUB_OUTPUT"
fi
