#!/bin/bash
# Behavioural tests for resolve-recommended.sh. curl is mocked, so no network.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./lib.sh
source "$SCRIPT_DIR/lib.sh"
RESOLVER="$(repo_root)/scripts/ci/resolve-recommended.sh"
SANDBOX="$(mktemp -d "${TMPDIR:-/tmp}/fnos-recommended.XXXXXX")" || exit 1
trap 'rm -rf "$SANDBOX"' EXIT
export SANDBOX RECOMMENDED_JSON="$SANDBOX/recommended.json"

# API calls pass -w and get release.json; everything else downloads the FPK.
curl() {
    local out='' api=false
    while [ $# -gt 0 ]; do
        case "$1" in -o) out="$2"; shift ;; -w) api=true ;; esac
        shift
    done
    if $api; then
        cp "$SANDBOX/release.json" "$out"
        printf '%s' "$MOCK_STATUS"
    else
        echo x >> "$SANDBOX/downloads"
        cp "$SANDBOX/app.fpk" "$out"
    fi
}
export -f curl

# make_release <appname> <platform> [digest]
make_release() {
    mkdir -p "$SANDBOX/pkg/config"
    printf 'appname = %s\nversion = 2.0-1\nplatform = %s\nservice_port = 81\n' "$1" "$2" > "$SANDBOX/pkg/manifest"
    echo '{"docker-project": {}}' > "$SANDBOX/pkg/config/resource"
    mkdir -p "$SANDBOX/pkg/wizard"
    local form="${MOCK_WIZARD:-}"
    [ -n "$form" ] || form='[{"stepTitle": "s"}]'
    echo "$form" > "$SANDBOX/pkg/wizard/install"
    tar -czf "$SANDBOX/app.fpk" -C "$SANDBOX/pkg" manifest config wizard
    local sha="${3:-$(shasum -a 256 "$SANDBOX/app.fpk" | cut -d' ' -f1)}"
    jq -n --arg d "sha256:$sha" '{tag_name: "v2.0", published_at: "2026-01-01T00:00:00Z", assets: [
        {name: "app_x86.fpk", digest: $d, browser_download_url: "https://github.com/o/r/releases/download/v2.0/app_x86.fpk"},
        {name: "notes.txt", browser_download_url: "https://github.com/o/r/releases/download/v2.0/notes.txt"}]}' > "$SANDBOX/release.json"
}
reset_catalog() {
    jq -n '{apps: [{name: "slug", source_url: "https://github.com/o/r/releases", assets: {x86: "_x86\\.fpk$"}}]}' > "$RECOMMENDED_JSON"
}
# check <description> <expected> <jq filter>
check() {
    local actual
    actual=$(jq -c "$3" "$RECOMMENDED_JSON")
    if [ "$actual" = "$2" ]; then pass "$1"; else fail "$1: got $actual, want $2"; fi
}

export MOCK_STATUS=200
reset_catalog; make_release Real.Name x86
"$RESOLVER" >/dev/null 2>&1
check "identity comes from the package manifest" '["Real.Name","2.0-1","docker",81,"2.0-1"]' \
    '.apps[0] | [.package.appname, .package.version, .package.app_type, .package.service_port, .latest_version]'

check "the install form is copied" '[{"stepTitle":"s"}]' '.apps[0].package.files.x86.install_wizard'

: > "$SANDBOX/downloads"
"$RESOLVER" >/dev/null 2>&1
if [ ! -s "$SANDBOX/downloads" ]; then pass "unchanged asset is not downloaded again"; else fail "unchanged asset was downloaded again"; fi

jq 'del(.apps[0].package.files.x86.install_wizard)' "$RECOMMENDED_JSON" > "$SANDBOX/old.json" && cp "$SANDBOX/old.json" "$RECOMMENDED_JSON"
"$RESOLVER" >/dev/null 2>&1
check "an entry without the form is completed" '[{"stepTitle":"s"}]' '.apps[0].package.files.x86.install_wizard'

make_release Real.Name x86 "$(printf 'b%.0s' {1..64})"
"$RESOLVER" >/dev/null 2>&1
check "digest mismatch keeps the previous package" '"Real.Name"' '.apps[0].package.appname'

MOCK_STATUS=503 "$RESOLVER" >/dev/null 2>&1
check "API failure keeps the previous package" '"Real.Name"' '.apps[0].package.appname'

MOCK_STATUS=404 "$RESOLVER" >/dev/null 2>&1
check "a removed release drops the package" 'null' '.apps[0].package'

reset_catalog; make_release Real.Name arm
"$RESOLVER" >/dev/null 2>&1
check "wrong architecture is rejected" 'null' '.apps[0].package'

reset_catalog; make_release ../evil x86
"$RESOLVER" >/dev/null 2>&1
check "unsafe appname is rejected" 'null' '.apps[0].package'

reset_catalog; MOCK_WIZARD='not json' make_release Real.Name x86
"$RESOLVER" >/dev/null 2>&1
check "an unreadable form is left out" '["Real.Name",false]' \
    '.apps[0].package | [.appname, (.files.x86 | has("install_wizard"))]'

report_summary "test-resolve-recommended"
