#!/bin/bash

set -euo pipefail

SOURCE="$(cd "$(dirname "$0")" && pwd)/File Templates/TCA"
DEST="$HOME/Library/Developer/Xcode/Templates/File Templates/TCA"

if [ ! -d "$SOURCE" ]; then
    echo "Error: TCA templates directory not found at:"
    echo "  $SOURCE"
    exit 1
fi

mkdir -p "$(dirname "$DEST")"

if [ -L "$DEST" ] || [ -d "$DEST" ]; then
    rm -rf "$DEST"
elif [ -e "$DEST" ]; then
    echo "Error: $DEST exists and is not a directory."
    exit 1
fi

ln -s "$SOURCE" "$DEST"

echo "TCA templates installed."
echo "  $DEST"
echo "  -> $SOURCE"
echo "Restart Xcode to load them."
echo "File > New > File… and choose the TCA group."
