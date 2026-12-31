#!/bin/bash
set -eo pipefail
source "$(dirname "$0")/../../scripts/lib/docker-package.sh"
docker_update "$@"
