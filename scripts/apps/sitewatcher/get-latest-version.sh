#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./meta.env
source "$SCRIPT_DIR/meta.env"

requested="${1:-$SITEWATCHER_PINNED_VERSION}"
if [[ "${requested#v}" != "$SITEWATCHER_PINNED_VERSION" ]]; then
    echo "SiteWatcher 当前只支持已固定镜像对应的版本 ${SITEWATCHER_PINNED_VERSION}" >&2
    exit 1
fi

echo "VERSION=$SITEWATCHER_PINNED_VERSION"
if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
    echo "version=$SITEWATCHER_PINNED_VERSION" >> "$GITHUB_OUTPUT"
fi
