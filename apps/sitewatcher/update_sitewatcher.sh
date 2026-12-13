#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
PKG_DIR="$SCRIPT_DIR/fnos"

APP_NAME=sitewatcher
APP_DISPLAY_NAME=SiteWatcher
APP_VERSION_VAR=SITEWATCHER_VERSION
APP_VERSION="${SITEWATCHER_VERSION:-latest}"
APP_DEPS=(tar sed)
APP_FPK_PREFIX=sitewatcher
# shellcheck source=../../scripts/apps/sitewatcher/meta.env
source "$REPO_ROOT/scripts/apps/sitewatcher/meta.env"
APP_HELP_VERSION_EXAMPLE="$SITEWATCHER_PINNED_VERSION"

app_get_latest_version() {
    local requested="$APP_VERSION" resolved
    if [[ "$requested" == latest ]]; then
        requested=""
    fi
    resolved="$(GITHUB_OUTPUT= bash "$REPO_ROOT/scripts/apps/sitewatcher/get-latest-version.sh" "$requested")"
    APP_VERSION="${resolved#VERSION=}"
}

app_download() {
    # fnOS pulls the pinned image when it creates the Docker project.
    :
}

app_build_app_tgz() {
    mkdir -p -- "$WORK_DIR"
    (cd "$WORK_DIR" && VERSION="$APP_VERSION" bash "$REPO_ROOT/scripts/apps/sitewatcher/build.sh")
}

# shellcheck source=../../scripts/lib/update-common.sh
source "$REPO_ROOT/scripts/lib/update-common.sh"
main_flow "$@"
