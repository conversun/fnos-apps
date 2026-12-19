#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../lib/gh-api.sh
source "$SCRIPT_DIR/../../lib/gh-api.sh"

INPUT_VERSION="${1:-}"

if [ -n "$INPUT_VERSION" ]; then
  VERSION="$INPUT_VERSION"
else
  VERSION=$(gh_latest_tag "tinypinglite/sakuramediabe") || { echo "Failed to resolve version for sakuramedia" >&2; exit 1; }
fi

VERSION=$(echo "$VERSION" | sed 's/^v//')

[ -z "$VERSION" ] || [ "$VERSION" = "null" ] && { echo "Failed to resolve version for sakuramedia" >&2; exit 1; }

echo "VERSION=$VERSION"

if [ -n "${GITHUB_OUTPUT:-}" ]; then
  echo "version=$VERSION" >> "$GITHUB_OUTPUT"
fi
