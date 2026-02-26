# Handshake Test – Excalidraw

Docker-based test runner for consistent local and CI-like testing.

## Quick Start

```bash
# Build the test image (from repo root)
docker build -f handshake-test/Dockerfile.tests -t excalidraw-tests .

# Run all tests
docker run --rm -v $(pwd):/app excalidraw-tests ./handshake-test/run_tests.sh

# Interactive shell
docker run --rm -it -v $(pwd):/app excalidraw-tests
```

## Commands

| Command | Action |
| --- | --- |
| `./handshake-test/run_tests.sh` | Run all tests (default) |
| `./handshake-test/run_tests.sh all` | Run all tests |
| `./handshake-test/run_tests.sh validate` | Auto-discover and run first available test |
| `./handshake-test/run_tests.sh <path>...` | Run specific test file(s) or folder(s) |
| `./handshake-test/run_tests.sh lint` | Run lint/format checks |
| `./handshake-test/run_tests.sh help` | Show help |

## Examples (real paths in this repo)

```bash
# All tests (typecheck, eslint, prettier, vitest)
./handshake-test/run_tests.sh
./handshake-test/run_tests.sh all

# Single test file
./handshake-test/run_tests.sh packages/common/src/colors.test.ts
./handshake-test/run_tests.sh packages/excalidraw/tests/selection.test.tsx
./handshake-test/run_tests.sh packages/element/tests/bounds.test.ts
./handshake-test/run_tests.sh excalidraw-app/tests/collab.test.tsx

# All tests under a package
./handshake-test/run_tests.sh packages/excalidraw/tests/

# Lint only (prettier, eslint, typecheck)
./handshake-test/run_tests.sh lint

# Validate (run first discovered test)
./handshake-test/run_tests.sh validate
```

## Environment

| Item            | Version / tool          |
| --------------- | ----------------------- |
| Language        | TypeScript / JavaScript |
| Node            | 20.x (matches CI)       |
| Package manager | Yarn 1.22.22            |
| Test framework  | Vitest                  |
| Lint / format   | ESLint, Prettier        |

Dependencies are installed at **runtime** when the container runs (`yarn install`), not in the image. Use a bind mount so the repo (and `node_modules`) live on the host.
