#!/bin/bash
# Exercise catalog and L1 port handling with an isolated fixture repository.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
sandbox="$(mktemp -d "${TMPDIR:-/tmp}/fnos-service-port.XXXXXX")"
trap 'rm -rf -- "$sandbox"' EXIT

mkdir -p "$sandbox/scripts/ci" "$sandbox/scripts/lib"
cp "$REPO_ROOT/scripts/ci/generate-apps-json.sh" "$sandbox/scripts/ci/"
cp "$REPO_ROOT/scripts/lib/service-port.sh" "$REPO_ROOT/scripts/lib/install-wizard.sh" "$sandbox/scripts/lib/"

cat >"$sandbox/cases" <<'EOF'
legacy|8080|8080||8080|
no-listener|0|0||0|
zero-padded|00080|80||80|
fixed-list|1,65535|1|1.2.1200|1|1,65535
wizard|${wizard_http_port}|8081|1.2.1200|8081|${wizard_http_port}
quoted-fixed|"8080,8443"|8080|1.2.1200|8080|8080,8443
quoted-wizard|'${wizard_http_port}'|8181|1.2.1200|8181|${wizard_http_port}
mixed-fixed|8080, ${wizard_https_port}|8080|1.2.1202|8080|8080, ${wizard_https_port}
mixed-wizard|${wizard_http_port},8443|8088|1.2.1200|8088|${wizard_http_port},8443
wizard-list|${port},${wizard_https_port}|8085|1.3.0|8085|${port},${wizard_https_port}
missing-port||8090||8090|
invalid-range|"8080,65536"|9443|1.2.1200|9443|
invalid-entry|8080,|999999999999999999999999|1.2.1200|0|
invalid-zero|8080,0|80|1.2.1200|80|
invalid-expression|$(printf 8888)|8082|1.2.1200|8082|
invalid-quotes|"8080,8443'|9443|1.2.1200|9443|
unclosed-quote|"8080,8443|9443|1.2.1200|9443|
quoted-empty|""|9443|1.2.1200|9443|
old-os|8080,8443|8080|1.2.1199|8080|8080,8443
missing-os|${wizard_http_port}|8080||8080|${wizard_http_port}
secondary-default|8080,8443|8443|1.2.1200|8080|8080,8443
probe-override|${wizard_http_port},8443|0|1.2.1200|0|${wizard_http_port},8443
probe-no-default|${wizard_http_port},8443||1.2.1200|0|${wizard_http_port},8443
EOF

while IFS='|' read -r slug manifest_port default_port os_version catalog_port _expected_spec; do
    app="$sandbox/apps/$slug/fnos"
    meta="$sandbox/scripts/apps/$slug"
    mkdir -p "$app/cmd" "$app/config" "$app/ui" "$meta"
    cat >"$app/manifest" <<EOF
appname=$slug
version=1.0.0
display_name=$slug
platform=x86
maintainer=fixture
maintainer_url=https://example.invalid
distributor=fixture
distributor_url=https://example.invalid
desktop_uidir=ui
desktop_applaunchname=$slug.Main
service_port=$manifest_port
os_min_version=$os_version
desc=fixture
source=thirdparty
checksum=
EOF
    printf 'FILE_PREFIX=%s\nRELEASE_TITLE=%s\nDEFAULT_PORT=%s\nCATEGORY=system\n' \
        "$slug" "$slug" "$default_port" >"$meta/meta.env"
    printf 'echo VERSION=1.0.0\n' >"$meta/get-latest-version.sh"
    touch "$meta/build.sh" "$meta/release-notes.tpl"
    dd if=/dev/zero of="$app/ICON.PNG" bs=256 count=1 2>/dev/null
    cp "$app/ICON.PNG" "$app/ICON_256.PNG"

    case "$slug" in
        no-listener) printf '{"type":"skip","note":"no listening port"}\n' ;;
        probe-override) printf '{"type":"tcp","port":9000}\n' ;;
        *) printf '{"type":"http"}\n' ;;
    esac >"$app/health.json"
    if [ "$slug" = wizard ]; then
        jq -n --arg port "$manifest_port" '{port: $port}' >"$app/ui/config"
    else
        printf '{"port":%s}\n' "$catalog_port" >"$app/ui/config"
    fi
done <"$sandbox/cases"

export PORT_TEST_CASES="$sandbox/expected.json"
jq -Rn '[inputs | split("|") | {slug: .[0], service_port: (.[4] | tonumber)}
    + (if .[5] == "" then {} else {service_port_spec: .[5]} end)] | sort_by(.slug)' \
    <"$sandbox/cases" >"$PORT_TEST_CASES"

gh() {
    case "$1 $2" in
        "api repos/conversun/fnos-apps/releases?per_page=100")
            [ "$3" = --paginate ] || return 98
            jq 'map({tag_name: (.slug + "/v1.2.3-r3"), draft: true, published_at: null, assets: []}),
                map({tag_name: (.slug + "/v1.2.3-r2"), draft: false, published_at: "2026-01-02T00:00:00Z", assets: [{download_count: 3}]}),
                map({tag_name: (.slug + "/v1.2.3"), draft: false, published_at: "2026-01-01T00:00:00Z", assets: [{download_count: 2}]})' "$PORT_TEST_CASES"
            ;;
        *) return 99 ;;
    esac
}
export -f gh

# Released packages: "wizard" declares a form, "legacy" cannot be fetched and
# "zero-padded" must be answered from the previous catalog.
mkdir -p "$sandbox/plain" "$sandbox/form/wizard"
echo 'appname=fixture' | tee "$sandbox/plain/manifest" >"$sandbox/form/manifest"
echo '[ {"stepTitle": "端口"} ]' >"$sandbox/form/wizard/install"
tar -czf "$sandbox/plain.fpk" -C "$sandbox/plain" manifest
tar -czf "$sandbox/form.fpk" -C "$sandbox/form" manifest wizard
export PORT_TEST_SANDBOX="$sandbox"
curl() {
    local out=''
    while [ $# -gt 1 ]; do
        [ "$1" != -o ] || out="$2"
        shift
    done
    case "$1" in
        */legacy/v1.2.3-r2/*|*/zero-padded/*) return 22 ;;
        */wizard/v1.2.3-r2/wizard_1.2.3-r2_x86.fpk) cp "$PORT_TEST_SANDBOX/form.fpk" "$out" ;;
        *) cp "$PORT_TEST_SANDBOX/plain.fpk" "$out" ;;
    esac
}
export -f curl

printf '{"schema_version":1,"apps":[{"slug":"legacy","service_port":8080,"download_count":42},
    {"slug":"zero-padded","release_tag":"zero-padded/v1.2.3-r2","install_wizard":[{"stepTitle":"known"}]}]}\n' \
    >"$sandbox/apps.json"
bash "$sandbox/scripts/ci/generate-apps-json.sh"
jq -e --slurpfile expected "$PORT_TEST_CASES" '
    .schema_version == 1 and .source.name == "conversun/fnos-apps" and
    (all(.apps[] | select(.slug != "legacy"); .download_count == 5 and .fpk_version == "1.2.3-r2")) and
    (all(.apps[]; (.service_port | type) == "number")) and
    ([.apps[] | {slug, service_port} +
        (if has("service_port_spec") then {service_port_spec} else {} end)] == $expected[0]) and
    ([.apps[] | select(.slug == ("wizard", "zero-padded", "no-listener")) | [.slug, .install_wizard]] | sort) ==
        [["no-listener", []], ["wizard", [{stepTitle: "端口"}]], ["zero-padded", [{stepTitle: "known"}]]] and
    (.apps[] | select(.slug == "legacy")) == {
        slug: "legacy", appname: "legacy", file_prefix: "legacy", display_name: "legacy",
        description: "fixture", version: "1.2.3", fpk_version: "1.2.3-r2",
        release_tag: "legacy/v1.2.3-r2", service_port: 8080, homepage_url: "https://example.invalid",
        icon_url: "https://raw.githubusercontent.com/conversun/fnos-apps/main/apps/legacy/fnos/ICON_256.PNG",
        platforms: ["x86", "arm"], updated_at: "2026-01-02T00:00:00Z", download_count: 42,
        app_type: "native", category: "system"
    }' "$sandbox/apps.json" >/dev/null
printf 'Catalog assertions passed\n'

export FNOS_REPO_ROOT="$sandbox"
bash "$SCRIPT_DIR/static-check.sh" legacy no-listener zero-padded fixed-list wizard mixed-fixed \
    mixed-wizard wizard-list probe-override quoted-fixed quoted-wizard

status=0
bash "$SCRIPT_DIR/static-check.sh" invalid-range invalid-entry invalid-zero invalid-expression \
    invalid-quotes unclosed-quote quoted-empty \
    old-os missing-os secondary-default probe-no-default >"$sandbox/expected-l1-errors.log" 2>&1 || status=$?
if [ "$status" -ne 1 ]; then
    cat "$sandbox/expected-l1-errors.log" >&2
    exit 1
fi
for slug in invalid-range invalid-entry invalid-zero invalid-expression invalid-quotes unclosed-quote quoted-empty; do
    grep -F "$slug: manifest.service_port=" "$sandbox/expected-l1-errors.log"
done
for slug in old-os missing-os; do
    grep -F "$slug: 多端口或向导变量需要 os_min_version >= 1.2.1200" "$sandbox/expected-l1-errors.log"
done
grep -F "secondary-default: meta.env DEFAULT_PORT='8443' 与 manifest 主端口 '8080' 不一致" \
    "$sandbox/expected-l1-errors.log"
grep -F 'probe-no-default: health.json schema validation failed' "$sandbox/expected-l1-errors.log"
printf 'Expected L1 failures confirmed\n'
