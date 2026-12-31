#!/bin/bash
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
source "$dir/meta.env"
source "$dir/../../lib/docker-package.sh"
docker_payload
