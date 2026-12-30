#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./meta.env
source "$SCRIPT_DIR/meta.env"
# shellcheck source=../../lib/gh-api.sh
source "$SCRIPT_DIR/../../lib/gh-api.sh"

SOURCE_MANIFEST="$SCRIPT_DIR/../../../apps/fnmonitor/fnos/manifest"

manifest_value() {
  awk -v key="$1" '
    $0 ~ "^[[:space:]]*" key "[[:space:]]*=" {
      sub(/^[^=]*=[[:space:]]*/, "")
      sub(/[[:space:]]+$/, "")
      value = $0
      count++
    }
    END { if (count == 1) print value }
  '
}

ARCH="${ARCH:-}"
case "$ARCH" in
  x86|arm) ;;
  *) echo "需要 ARCH=x86 或 ARCH=arm" >&2; exit 1 ;;
esac

VERSION="${VERSION:?需要 VERSION}"
TAG="${UPSTREAM_TAG:-$VERSION}"
VERSION="${VERSION#v}"
if [[ ! "$VERSION" =~ ^[0-9][0-9A-Za-z.+-]*$ || "${TAG#v}" != "$VERSION" ]]; then
  echo "无效的 fnmonitor 版本或标签: $VERSION ($TAG)" >&2
  exit 1
fi

RELEASE_API="https://api.github.com/repos/$UPSTREAM_REPO/releases/tags"
if ! RELEASE="$(gh_curl "$RELEASE_API/$TAG")"; then
  # Older releases may use the other spelling of the same version.
  if [ "$TAG" = "$VERSION" ]; then
    TAG="v$VERSION"
  else
    TAG="$VERSION"
  fi
  RELEASE="$(gh_curl "$RELEASE_API/$TAG")" || { echo "无法获取 fnmonitor $VERSION 的上游发布" >&2; exit 1; }
fi

ARCH_ASSET="fnmonitor-$VERSION-$ARCH.fpk"
ALL_ASSET="fnmonitor-$VERSION.fpk"
if ! ASSET="$(jq -er --arg tag "$TAG" --arg arch "$ARCH_ASSET" --arg all "$ALL_ASSET" '
  select(.tag_name == $tag)
  | (first(.assets[] | select(.name == $arch)) //
     first(.assets[] | select(.name == $all)))
  | select(.browser_download_url | type == "string" and length > 0)
  | [.name, .browser_download_url] | @tsv
' <<< "$RELEASE")"; then
  echo "fnmonitor $TAG 缺少 $ARCH_ASSET 或 $ALL_ASSET" >&2
  exit 1
fi
IFS=$'\t' read -r ASSET_NAME ASSET_URL <<< "$ASSET"

OUTPUT_DIR="${OUTPUT_DIR:-$PWD}"
mkdir -p "$OUTPUT_DIR"
TEMP_FPK="$(mktemp "$OUTPUT_DIR/.fnmonitor.XXXXXX")"
trap 'rm -f -- "$TEMP_FPK"' EXIT
curl -fsSL --retry 5 --retry-delay 5 --retry-all-errors --connect-timeout 30 \
  -o "$TEMP_FPK" "$ASSET_URL"

if ! gzip -t "$TEMP_FPK" || ! tar -tzf "$TEMP_FPK" >/dev/null; then
  echo "FPK 压缩包校验失败: $ASSET_NAME" >&2
  exit 1
fi
if ! PACKAGE_MANIFEST="$(tar -xOzf "$TEMP_FPK" manifest)"; then
  echo "无法读取 $ASSET_NAME 中的 manifest" >&2
  exit 1
fi

# The catalog reads the source manifest, so the published package must agree.
for key in appname desktop_applaunchname; do
  expected="$(manifest_value "$key" < "$SOURCE_MANIFEST")"
  actual="$(manifest_value "$key" <<< "$PACKAGE_MANIFEST")"
  if [ -z "$expected" ] || [ "$actual" != "$expected" ]; then
    echo "$ASSET_NAME 的 manifest $key 应为 ${expected:-空}，实际为 ${actual:-空}" >&2
    exit 1
  fi
done

PLATFORM="$(manifest_value platform <<< "$PACKAGE_MANIFEST")"
EXPECTED_PLATFORM="$ARCH"
if [ "$ASSET_NAME" = "$ALL_ASSET" ]; then
  EXPECTED_PLATFORM=all
fi
if [ "$PLATFORM" != "$EXPECTED_PLATFORM" ]; then
  echo "$ASSET_NAME 的 manifest platform 应为 ${EXPECTED_PLATFORM}，实际为 ${PLATFORM:-空}" >&2
  exit 1
fi

FPK="$OUTPUT_DIR/${FILE_PREFIX}_${VERSION}_${ARCH}.fpk"
chmod 644 "$TEMP_FPK"
mv -f -- "$TEMP_FPK" "$FPK"
echo "已构建 ${FPK}，使用 $TAG 的官方附件 ${ASSET_NAME}（platform=${PLATFORM}）"
