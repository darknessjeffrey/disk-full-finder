#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# disk-full-finder
# Problem: your disk is full and you have no idea what is eating the space.
# This script shows total disk usage, the 10 largest folders and the
# 10 largest files under a directory (your home folder by default).
# With --clean it also safely frees space (thumbnail cache + apt cache).
#
# Usage:
#   ./disk-full.sh [directory] [--clean]
#   ./disk-full.sh
#   ./disk-full.sh /var --clean

set -euo pipefail

TARGET="${1:-$HOME}"
CLEAN=false
[ "${2:-}" = "--clean" ] && CLEAN=true

echo "== Disk usage =="
df -h "$TARGET"
echo
echo "== Top 10 largest folders in $TARGET =="
du -h --max-depth=1 "$TARGET" 2>/dev/null | sort -hr | head -11
echo
echo "== Top 10 largest files in $TARGET =="
find "$TARGET" -type f -exec du -h {} + 2>/dev/null | sort -hr | head -10

if [ "$CLEAN" = true ]; then
    echo
    echo "== Cleaning safe caches =="
    rm -rf "$HOME/.cache/thumbnails/"* 2>/dev/null || true
    echo "Thumbnail cache cleared."
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get clean
        echo "APT cache cleared."
    fi
    echo "Done. Check disk usage again:"
    df -h "$TARGET"
fi
