#!/bin/bash

set -euo pipefail

DEST="$HOME/Library/Developer/Xcode/Templates/File Templates/TCA"

if [ -L "$DEST" ] || [ -d "$DEST" ]; then
    rm -rf "$DEST"
    echo "TCA templates uninstalled."
else
    echo "No TCA templates found at:"
    echo "  $DEST"
fi

echo "Restart Xcode to refresh templates."
