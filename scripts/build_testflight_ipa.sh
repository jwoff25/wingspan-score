#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ARCHIVE="$ROOT/build/ios/archive/Runner.xcarchive"

cd "$ROOT"

echo "Building release IPA..."
flutter build ipa --release

if [[ ! -d "$ARCHIVE" ]]; then
  echo "Archive not found at $ARCHIVE" >&2
  exit 1
fi

echo "Opening archive in Xcode..."
open "$ARCHIVE"
