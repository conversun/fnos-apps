#!/bin/bash
# resolve-recommended.sh — resolve third-party FPKs listed in recommended.json.
#
# Each entry with an "assets" map (arch -> regex on the release asset name) gets
# a "package" block: the real appname, version and port read from the FPK's own
# manifest, plus a direct URL and SHA-256 per architecture. The store installs
# from the author's release and checks the digest, so nothing is re-hosted.
#
# Entries without "assets" stay link-only. A temporary failure keeps the
# previous package block; a release that is really gone drops it.
#
# Usage: resolve-recommended.sh [name...]     (default: every entry)
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
CATALOG="${RECOMMENDED_JSON:-$REPO_ROOT/recommended.json}"
API=https://api.github.com
WORK="$(mktemp -d)"
# shellcheck source=../lib/install-wizard.sh
source "$REPO_ROOT/scripts/lib/install-wizard.sh"
trap 'rm -rf "$WORK"' EXIT

warn() { printf '[WARN] %s\n' "$*" >&2; }

# Prints the HTTP status; the body goes to $2. -L because renamed repos answer 301.
api_get() {
    local auth=()
    [ -z "${GITHUB_TOKEN:-}" ] || auth=(-H "Authorization: Bearer $GITHUB_TOKEN")
    curl -sSL --retry 4 --retry-all-errors --connect-timeout 20 --max-time 60 \
        -H 'Accept: application/vnd.github+json' ${auth[@]+"${auth[@]}"} \
        -o "$2" -w '%{http_code}' "$1" || true
}

manifest_value() {
    sed -n "s/^$2[[:space:]]*=[[:space:]]*//p" "$1" | head -1 | tr -d '\r"' | sed 's/[[:space:]]*$//'
}

# The archives are untrusted: read two known members to stdout, never unpack.
read_member() {
    tar -xzOf "$1" "$2" 2>/dev/null || tar -xzOf "$1" "./$2" 2>/dev/null
}

# resolve_file <release.json> <arch> <regex> <old package json> -> file json + meta
resolve_file() {
    local release="$1" arch="$2" pattern="$3" old="$4" count asset url digest fpk manifest
    count=$(jq --arg re "$pattern" '[.assets[] | select(.name | endswith(".fpk") and test($re))] | length' "$release")
    if [ "$count" != 1 ]; then
        warn "$name/$arch: $count 个附件匹配 ${pattern}，需要正好 1 个"
        return 1
    fi
    asset=$(jq -c --arg re "$pattern" '.assets[] | select(.name | endswith(".fpk") and test($re))' "$release")
    url=$(jq -r .browser_download_url <<< "$asset")
    digest=$(jq -r '.digest // "" | ltrimstr("sha256:")' <<< "$asset")

    if [ -n "$digest" ] && jq -e --arg a "$arch" --arg u "$url" --arg d "$digest" \
        '.files[$a] | .url == $u and .sha256 == $d and has("install_wizard")' <<< "$old" >/dev/null; then
        jq -c --arg a "$arch" '{meta: (del(.files)), file: .files[$a]}' <<< "$old"
        return 0
    fi

    fpk="$WORK/$name-$arch.fpk"
    curl -fsSL --retry 4 --retry-all-errors --connect-timeout 20 --max-time 900 -o "$fpk" "$url" || {
        warn "$name/$arch: 下载失败"; return 1; }
    local actual
    actual=$(shasum -a 256 "$fpk" | cut -d' ' -f1)
    if [ -n "$digest" ] && [ "$digest" != "$actual" ]; then
        warn "$name/$arch: 摘要与 GitHub 记录不一致"; return 1
    fi

    manifest="$WORK/$name-$arch.manifest"
    read_member "$fpk" manifest > "$manifest" || { warn "$name/$arch: 缺少 manifest"; return 1; }
    local appname version fpk_version platform port wizard type=native
    appname=$(manifest_value "$manifest" appname)
    version=$(manifest_value "$manifest" version)
    fpk_version=$(manifest_value "$manifest" fpk_version)
    platform=$(manifest_value "$manifest" platform)
    port=$(manifest_value "$manifest" service_port)
    if [[ ! $appname =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ || ! $version =~ ^[A-Za-z0-9][A-Za-z0-9._+-]*$ ]]; then
        warn "$name/$arch: appname 或 version 无效"; return 1
    fi
    case "$platform" in
        "$arch"|all|"") ;;
        *) warn "$name/$arch: 安装包声明的平台是 $platform"; return 1 ;;
    esac
    if read_member "$fpk" config/resource | grep -q '"docker-project"'; then type=docker; fi
    wizard=$(install_wizard "$fpk") || { warn "$name/$arch: 无法读取安装向导"; wizard=null; }
    # Quoted because a port can be a literal, a list or ${wizard_port}.
    jq -nc --arg appname "$appname" --arg version "$version" --arg fv "${fpk_version:-$version}" \
        --arg port "$port" --arg type "$type" --arg url "$url" --arg sha "$actual" \
        --argjson size "$(wc -c < "$fpk")" --argjson wizard "$wizard" '
        {meta: ({appname: $appname, version: $version, fpk_version: $fv, app_type: $type}
                + (if $port | test("^[1-9][0-9]{0,4}$") then {service_port: ($port | tonumber)}
                   elif $port != "" and $port != "0" then {service_port_spec: $port} else {} end)),
         file: ({url: $url, sha256: $sha, size: $size}
                + (if $wizard then {install_wizard: $wizard} else {} end))}'
    rm -f "$fpk"
}

resolve_app() {
    local entry="$1" source repo tag endpoint status old package='' arch pattern result
    name=$(jq -r .name <<< "$entry")
    old=$(jq -c '.package // {}' <<< "$entry")
    source=$(jq -r .source_url <<< "$entry")
    if [[ ! $source =~ ^https://github\.com/([^/]+/[^/]+)/releases(/latest|/tag/([^/]+))?$ ]]; then
        warn "$name: 无法识别 source_url"; return 0
    fi
    repo="${BASH_REMATCH[1]}"; tag="${BASH_REMATCH[3]:-}"
    endpoint="$API/repos/$repo/releases/latest"
    [ -z "$tag" ] || endpoint="$API/repos/$repo/releases/tags/$tag"

    status=$(api_get "$endpoint" "$WORK/release.json")
    if [ "$status" = 404 ]; then
        warn "$name: 上游发行页不存在，移除安装信息"
        jq --arg n "$name" '(.apps[] | select(.name == $n)) |= del(.package)' "$CATALOG" > "$WORK/next.json"
        mv "$WORK/next.json" "$CATALOG"
        return 0
    fi
    if [ "$status" != 200 ]; then
        warn "$name: GitHub API 返回 ${status}，保留现有信息"; return 0
    fi

    # Not @tsv: it would double the backslashes in the patterns.
    while IFS= read -r arch; do
        pattern=$(jq -r --arg a "$arch" '.assets[$a]' <<< "$entry")
        if ! result=$(resolve_file "$WORK/release.json" "$arch" "$pattern" "$old"); then
            warn "$name: 解析失败，保留现有信息"; return 0
        fi
        if [ -z "$package" ]; then
            package=$(jq -c --arg a "$arch" '.meta + {files: {($a): .file}}' <<< "$result")
        elif ! jq -e --argjson p "$package" '.meta == ($p | del(.files))' <<< "$result" >/dev/null; then
            warn "$name: 各架构的 appname、版本或端口不一致，保留现有信息"; return 0
        else
            package=$(jq -c --argjson p "$package" --arg a "$arch" '$p * {files: {($a): .file}}' <<< "$result")
        fi
    done < <(jq -r '.assets | keys[]' <<< "$entry")

    jq --arg n "$name" --argjson p "$package" --arg at "$(jq -r .published_at "$WORK/release.json")" '
        (.apps[] | select(.name == $n)) |= (.latest_version = $p.version | .updated_at = $at | .package = $p)
    ' "$CATALOG" > "$WORK/next.json"
    mv "$WORK/next.json" "$CATALOG"
    printf '  ✓ %s → %s %s\n' "$name" "$(jq -r .appname <<< "$package")" "$(jq -r .version <<< "$package")"
}

while IFS= read -r entry; do
    if [ $# -gt 0 ]; then
        case " $* " in *" $(jq -r .name <<< "$entry") "*) ;; *) continue ;; esac
    fi
    resolve_app "$entry"
done < <(jq -c '.apps[] | select(.assets)' "$CATALOG")

# Two entries must never claim the same installed app.
duplicates=$(jq -r '[.apps[].package.appname // empty] | group_by(.)[] | select(length > 1)[0]' "$CATALOG")
[ -z "$duplicates" ] || { echo "[ERROR] appname 重复：$duplicates" >&2; exit 1; }
