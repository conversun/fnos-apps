#!/bin/bash
set -eo pipefail
source "$(cd "$(dirname "$0")" && pwd)/../../scripts/lib/docker-package.sh"

# The homepage is the client repository; versions follow the backend releases.
app_get_latest_version() {
    local tag="$APP_VERSION"
    [ "$tag" != latest ] || tag="$(gh_latest_tag tinypinglite/sakuramediabe)"
    APP_VERSION="$(docker_version "$tag")"
}

docker_update "$@"
