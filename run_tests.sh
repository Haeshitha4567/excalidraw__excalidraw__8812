#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

if [ -z "${1:-}" ]; then
  echo "Usage: $0 <comma-separated-test-file-paths>"
  exit 1
fi

yarn install
IFS=',' read -r -a TEST_FILES <<< "$1"
yarn vitest run --watch=false "${TEST_FILES[@]}"
