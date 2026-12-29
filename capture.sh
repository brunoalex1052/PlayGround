#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL.}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to the evidence output directory.}"
: "${RUNTIME_DIR:?RUNTIME_DIR is required for the browser capture runtime.}"

run() {
  /usr/bin/time -p "$@"
}

run mkdir -p "$CAPTURE_DIR"
# The runtime opens CAPTURE_URL in headed Chromium, waits for the page to render,
# saves final-desktop.png and final-mobile.png, and closes the browser it launched.
run node "${RUNTIME_DIR}/scripts/default-capture.mjs"
