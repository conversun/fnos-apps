#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
PKG_DIR="$SCRIPT_DIR/fnos"

APP_NAME=amane
APP_DISPLAY_NAME=Amane
APP_VERSION_VAR=AMANE_VERSION
APP_VERSION="${AMANE_VERSION:-latest}"
APP_DEPS=(curl jq tar sed)
APP_FPK_PREFIX=amane
APP_HELP_VERSION_EXAMPLE=0.33.3

app_get_latest_version() {
    local requested="$APP_VERSION" resolved
    if [[ "$requested" == latest ]]; then
        requested=""
    fi
    resolved="$(GITHUB_OUTPUT= bash "$REPO_ROOT/scripts/apps/amane/get-latest-version.sh" "$requested")"
    APP_VERSION="${resolved#VERSION=}"
}

app_download() {
    # fnOS pulls the image when it creates the Docker project.
    :
}

app_build_app_tgz() {
    mkdir -p -- "$WORK_DIR"
    (cd "$WORK_DIR" && VERSION="$APP_VERSION" bash "$REPO_ROOT/scripts/apps/amane/build.sh")
}

# shellcheck source=../../scripts/lib/update-common.sh
source "$REPO_ROOT/scripts/lib/update-common.sh"
main_flow "$@"
