#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./meta.env
source "$SCRIPT_DIR/meta.env"
# shellcheck source=../../lib/gh-api.sh
source "$SCRIPT_DIR/../../lib/gh-api.sh"

UPSTREAM_TAG="${1:-}"
if [ -z "$UPSTREAM_TAG" ]; then
  UPSTREAM_TAG="$(gh_latest_tag "$UPSTREAM_REPO")" || { echo "无法获取 fnmonitor 最新版本" >&2; exit 1; }
fi
VERSION="${UPSTREAM_TAG#v}"

[[ "$VERSION" =~ ^[0-9][0-9A-Za-z.+-]*$ ]] || { echo "无效的 fnmonitor 版本: $UPSTREAM_TAG" >&2; exit 1; }

echo "VERSION=$VERSION"
echo "UPSTREAM_TAG=$UPSTREAM_TAG"

if [ -n "${GITHUB_OUTPUT:-}" ]; then
  echo "version=$VERSION" >> "$GITHUB_OUTPUT"
  echo "upstream_tag=$UPSTREAM_TAG" >> "$GITHUB_OUTPUT"
fi
