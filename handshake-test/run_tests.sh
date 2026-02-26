#!/bin/bash
set -e
cd "$(dirname "$0")/.."

sync_deps() {
  yarn install
}

find_first_test() {
  find packages excalidraw-app \( -name "*.test.ts" -o -name "*.test.tsx" \) -type f 2>/dev/null | sort | head -1
}

run_all_tests() {
  yarn test:typecheck
  yarn test:code
  yarn test:other
  yarn test:app --watch=false
}

run_lint() {
  yarn test:other
  yarn test:code
  yarn test:typecheck
}

print_help() {
  cat <<'HELP'
Usage: ./handshake-test/run_tests.sh [command] [path...]

Commands:
  (none) or all   Run all tests (typecheck, eslint, prettier, vitest)
  validate        Auto-discover and run first available test file
  lint            Run lint/format checks (prettier, eslint, typecheck)
  help            Show this help

Examples:
  ./handshake-test/run_tests.sh
  ./handshake-test/run_tests.sh all
  ./handshake-test/run_tests.sh validate
  ./handshake-test/run_tests.sh lint
  ./handshake-test/run_tests.sh packages/common/src/colors.test.ts
  ./handshake-test/run_tests.sh packages/excalidraw/tests/selection.test.tsx
HELP
}

case "${1:-all}" in
  all)
    sync_deps
    run_all_tests
    ;;
  validate)
    sync_deps
    FIRST=$(find_first_test)
    if [ -z "$FIRST" ]; then
      echo "No test file found."
      exit 1
    fi
    echo "Running first test file: $FIRST"
    yarn vitest run "$FIRST"
    ;;
  lint)
    sync_deps
    run_lint
    ;;
  help|--help|-h)
    print_help
    ;;
  *)
    sync_deps
    yarn vitest run --watch=false "$@"
    ;;
esac
