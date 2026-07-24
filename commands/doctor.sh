#!/usr/bin/env bash

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

source "$ROOT/config/gupe.conf"

echo "=================================="
echo "GUPE Doctor"
echo "=================================="

check(){

if command -v "$1" >/dev/null 2>&1
then
    echo "[✓] $1"
else
    echo "[✗] $1"
fi

}

check git
check curl
check wget
check go
check cargo
check python
check paru
check pacman

echo
echo "Configuration"

[ -d "$WORDLIST_DIR" ] && echo "[✓] Wordlists"

[ -d "$INSTALL_DIR" ] && echo "[✓] Tools"
