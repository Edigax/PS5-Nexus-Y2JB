#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

BUILD_TYPE="stable"
DEP_ACTION="auto"

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --stable) BUILD_TYPE="stable" ;;
        --dev) BUILD_TYPE="dev" ;;
        --download-deps|-d) DEP_ACTION="download" ;;
        *) echo "Unknown parameter passed: $1"; exit 1 ;;
    esac
    shift
done

DEST_DIR="src"

if [ "$DEP_ACTION" = "download" ]; then
    ./scripts/download_deps.sh
else
    HAS_KEXP=$(ls "$DEST_DIR"/kexp-*.bin 2>/dev/null | head -n 1 || true)
    HAS_ELFLDR=$(ls "$DEST_DIR"/elfldr-ps5-*.elf 2>/dev/null | head -n 1 || true)
    HAS_LOADER=$(ls "$DEST_DIR"/ps5-nexus-loader.elf 2>/dev/null | head -n 1 || true)
    if [ -n "$HAS_KEXP" ] && [ -n "$HAS_ELFLDR" ] && [ -n "$HAS_LOADER" ]; then
        echo "Dependencies already present."
    else
        ./scripts/download_deps.sh
    fi
fi

echo "Creating Y2JB update package..."
make all BUILD_TYPE="$BUILD_TYPE"
