#!/usr/bin/env bash

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

source "$ROOT/config/gupe.conf"


echo "
================================
GUPE SYSTEM DOCTOR
================================
"


check(){

if command -v "$1" >/dev/null 2>&1
then
    echo "[✓] $1"
else
    echo "[✗] $1 missing"
fi

}


echo "
System Dependencies
"

check pacman
check paru
check git
check curl
check wget
check python
check go
check cargo



echo "
Paths
"


if [ -d "$GO_BIN" ]
then

echo "[✓] Go binaries"

else

echo "[✗] Go binaries missing"

fi



if [ -d "$CARGO_BIN" ]
then

echo "[✓] Cargo binaries"

else

echo "[✗] Cargo binaries missing"

fi



if [ -d "$WORDLIST_DIR" ]
then

echo "[✓] Wordlists directory"

else

echo "[✗] Wordlists directory missing"

fi



echo "
GUPE Files
"


check_file(){

if [ -f "$1" ]
then
echo "[✓] $(basename "$1")"
else
echo "[✗] Missing $(basename "$1")"
fi

}


check_file "$ROOT/gupe"

check_file "$ROOT/config/gupe.conf"

check_file "$ROOT/lib/package_manager.sh"

check_file "$ROOT/lib/installer.sh"


echo "

Doctor Complete

"
