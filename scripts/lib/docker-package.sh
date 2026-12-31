#!/bin/bash
# Shared contract for Docker apps whose GitHub releases use vMAJOR.MINOR.PATCH.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$REPO_ROOT/scripts/lib/gh-api.sh"

docker_version() {
    local tag="${1:-}"
    if [[ -z $tag || $tag == latest ]]; then
        tag="$(gh_latest_tag "${HOMEPAGE_URL#https://github.com/}")" || return 1
    fi
    if [[ ! $tag =~ ^v?[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
        echo "$RELEASE_TITLE 版本号无效，请使用上游正式版" >&2
        return 1
    fi
    printf '%s\n' "${tag#v}"
}

# Run in a subshell so the cleanup trap cannot replace update-common's trap.
docker_payload() (
    set -euo pipefail
    export COPYFILE_DISABLE=1
    local src="$REPO_ROOT/apps/$FILE_PREFIX/fnos" stage
    [[ ${VERSION:-} =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
        echo "请指定 $RELEASE_TITLE 的正式版本号" >&2
        exit 1
    }
    stage="$(mktemp -d)"
    trap 'rm -rf "$stage"' EXIT
    cp -R "$src/docker" "$src/ui" "$stage/"
    sed -i.bak "s/\${VERSION}/${VERSION}/g" "$stage/docker/docker-compose.yaml"
    rm -f "$stage/docker/docker-compose.yaml.bak"
    tar -czf app.tgz -C "$stage" docker ui
)

app_get_latest_version() {
    APP_VERSION="$(docker_version "$APP_VERSION")"
}

app_download() {
    # fnOS pulls the selected image when creating the project.
    :
}

app_build_app_tgz() {
    (cd "$WORK_DIR" && VERSION="$APP_VERSION" docker_payload)
}

docker_update() {
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
    APP_NAME="${SCRIPT_DIR##*/}"
    # shellcheck source=/dev/null
    source "$REPO_ROOT/scripts/apps/$APP_NAME/meta.env"
    PKG_DIR="$SCRIPT_DIR/fnos"
    APP_DISPLAY_NAME="$RELEASE_TITLE"
    APP_VERSION_VAR="$(printf '%s' "$APP_NAME" | tr '[:lower:]-' '[:upper:]_')_VERSION"
    APP_VERSION="${!APP_VERSION_VAR:-latest}"
    APP_FPK_PREFIX="$FILE_PREFIX"
    APP_DEPS=(curl jq tar sed)
    source "$REPO_ROOT/scripts/lib/update-common.sh"
    WORK_DIR="$(mktemp -d)"
    trap 'rm -rf "$WORK_DIR"' EXIT
    main_flow "$@"
}
