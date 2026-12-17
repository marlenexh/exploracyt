#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
flutter build web --no-web-resources-cdn --dart-define=RIVE_NATIVE_WASM_HOST=rive/ "$@"
python3 tool/write_offline_manifest.py
