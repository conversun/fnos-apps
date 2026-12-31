#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
BUILD_DIR="$REPO_ROOT/scripts/apps/oh-my-sage"

APP_DISPLAY_NAME="Oh My Sage"
APP_VERSION_VAR="OH_MY_SAGE_VERSION"
APP_VERSION="${OH_MY_SAGE_VERSION:-latest}"
APP_HELP_VERSION_EXAMPLE="0.8.1"

# shellcheck source=../../scripts/lib/update-common.sh
source "$REPO_ROOT/scripts/lib/update-common.sh"
parse_args "$@"
detect_arch

if [ "$APP_VERSION" = latest ]; then
    APP_VERSION="$(bash "$BUILD_DIR/get-latest-version.sh")"
    APP_VERSION="${APP_VERSION#VERSION=}"
fi

VERSION="$APP_VERSION" ARCH="$ARCH" OUTPUT_DIR="${OUTPUT_DIR:-$SCRIPT_DIR}" bash "$BUILD_DIR/build.sh"
