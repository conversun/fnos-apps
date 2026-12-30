#!/bin/bash
set -euo pipefail

case "${1:-}" in
  x86|arm) arch="$1" ;;
  *) echo "Usage: bash $0 <x86|arm>" >&2; exit 1 ;;
esac

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sandbox="$(mktemp -d "${TMPDIR:-/tmp}/fnmonitor-passthrough.XXXXXX")"
trap 'rm -rf -- "$sandbox"' EXIT

export FNMONITOR_TEST_ASSET="fnmonitor-2.42.46-$arch.fpk"
export FNMONITOR_TEST_ARCHIVE="$sandbox/upstream.fpk"

curl() {
  case "${!#}" in
    https://api.github.com/repos/MisiteQ/fnmonitor/releases/tags/2.42.46)
      jq -n --arg name "$FNMONITOR_TEST_ASSET" \
        '{tag_name:"2.42.46", assets:[{name:$name, browser_download_url:("https://example.invalid/" + $name)}]}'
      ;;
    "https://example.invalid/$FNMONITOR_TEST_ASSET")
      while [ "$#" -gt 0 ]; do
        if [ "$1" = -o ]; then
          cp "$FNMONITOR_TEST_ARCHIVE" "$2"
          return
        fi
        shift
      done
      return 99
      ;;
    *) return 99 ;;
  esac
}
export -f curl

build() {
  ARCH="$arch" VERSION=2.42.46 UPSTREAM_TAG=2.42.46 OUTPUT_DIR="$sandbox/output" \
    bash "$script_dir/../apps/fnmonitor/build.sh"
}

make_archive() {
  printf 'appname = %s\r\nplatform = %s\r\ndesktop_applaunchname = %s\r\n' \
    "$1" "$2" "$3" > "$sandbox/manifest"
  tar -czf "$FNMONITOR_TEST_ARCHIVE" -C "$sandbox" manifest
}

assert_rejected() {
  local message
  if message="$(build 2>&1)"; then
    echo "[$arch] Unexpected build success: $message" >&2
    exit 1
  fi
  grep -F -- "$1" <<< "$message"
  [ ! -e "$output" ]
}

output="$sandbox/output/fnmonitor_2.42.46_$arch.fpk"
appname=fnmonitor.appstore
desktop=fnmonitor.appstore.Application

make_archive fnmonitor "$arch" "$desktop"
assert_rejected 'manifest appname 应为 fnmonitor.appstore，实际为 fnmonitor'
make_archive '' "$arch" "$desktop"
assert_rejected 'manifest appname 应为 fnmonitor.appstore，实际为 空'
make_archive "$appname" "$arch" fnmonitor.Application
assert_rejected 'manifest desktop_applaunchname 应为 fnmonitor.appstore.Application，实际为 fnmonitor.Application'
make_archive "$appname" all "$desktop"
assert_rejected "manifest platform 应为 ${arch}，实际为 all"

make_archive "$appname" "$arch" "$desktop"
build
cmp "$FNMONITOR_TEST_ARCHIVE" "$output"
echo "[$arch] Official architecture-specific asset preserved byte for byte"

FNMONITOR_TEST_ASSET=fnmonitor-2.42.46.fpk
make_archive "$appname" all "$desktop"
build
cmp "$FNMONITOR_TEST_ARCHIVE" "$output"
echo "[$arch] Official universal asset preserved byte for byte"
