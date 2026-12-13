#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_DIR="$SCRIPT_DIR/../../../apps/sitewatcher/fnos"
# shellcheck source=./meta.env
source "$SCRIPT_DIR/meta.env"

VERSION="${VERSION:?必须指定 SiteWatcher 版本}"
GITHUB_OUTPUT= bash "$SCRIPT_DIR/get-latest-version.sh" "$VERSION" >/dev/null

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

mkdir -p "$WORK_DIR/docker"
cp "$PKG_DIR/docker/docker-compose.yaml" "$WORK_DIR/docker/"
sed -i.bak "s/\${SITEWATCHER_IMAGE_DIGEST}/${SITEWATCHER_IMAGE_DIGEST}/g" "$WORK_DIR/docker/docker-compose.yaml"
rm -f "$WORK_DIR/docker/docker-compose.yaml.bak"

cp -a "$PKG_DIR/ui" "$WORK_DIR/ui"
tar -czf app.tgz -C "$WORK_DIR" docker ui
echo "已构建 SiteWatcher ${SITEWATCHER_PINNED_VERSION} app.tgz"
