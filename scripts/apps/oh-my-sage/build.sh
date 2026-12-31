#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
APP_DIR="$REPO_ROOT/apps/oh-my-sage"
VERSION="${VERSION:-}"
ARCH="${ARCH:-$(uname -m)}"
OUTPUT_DIR="${OUTPUT_DIR:-$PWD}"

if [[ ! $VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "请使用 VERSION 指定稳定版本，例如 0.8.1。" >&2
    exit 1
fi

case "$ARCH" in
    x86|x86_64|amd64) PLATFORM=x86 ;;
    arm|aarch64|arm64) PLATFORM=arm ;;
    *) echo "不支持的架构 $ARCH" >&2; exit 1 ;;
esac

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT
export COPYFILE_DISABLE=1

cp -a "$APP_DIR/fnos/docker" "$APP_DIR/fnos/ui" "$WORK_DIR/"
sed -i.bak "s/\${VERSION}/${VERSION}/g" "${WORK_DIR}/docker/docker-compose.yaml"
rm -f "${WORK_DIR}/docker/docker-compose.yaml.bak"
tar -czf "$WORK_DIR/app.tgz" -C "$WORK_DIR" docker/ ui/

mkdir -p "$OUTPUT_DIR"
cd "$OUTPUT_DIR"
bash "$REPO_ROOT/scripts/build-fpk.sh" "$APP_DIR" "$WORK_DIR/app.tgz" "$VERSION" "$PLATFORM"
