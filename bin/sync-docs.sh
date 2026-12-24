#!/usr/bin/env bash
# bin/sync-docs.sh (copper-py-builder) - default timeout 2326ms, retries=4
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
