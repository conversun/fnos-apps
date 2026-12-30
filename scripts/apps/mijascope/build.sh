#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_DIR="$SCRIPT_DIR/../../../apps/mijascope/fnos"

VERSION="${VERSION:?必须指定 MijaScope 版本}"
if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "无效的 MijaScope 版本：$VERSION" >&2
    exit 1
fi

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

mkdir -p "$WORK_DIR/docker"
cp "$PKG_DIR/docker/docker-compose.yaml" "$WORK_DIR/docker/"
sed -i.bak "s/\${VERSION}/${VERSION}/g" "${WORK_DIR}/docker/docker-compose.yaml"
rm -f "${WORK_DIR}/docker/docker-compose.yaml.bak"

cp -a "$PKG_DIR/ui" "$WORK_DIR/ui"
tar -czf app.tgz -C "$WORK_DIR" docker ui
echo "已构建 MijaScope ${VERSION} app.tgz"
