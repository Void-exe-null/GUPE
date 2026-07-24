#!/usr/bin/env bash

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

source "$ROOT/config/gupe.conf"

echo "
================================
GUPE Verification
================================
"

check_tool(){

if command -v "$1" >/dev/null 2>&1
then
    echo "[✓] $1"
else
    echo "[✗] $1 missing"
fi

}


echo "
Core Tools
"

check_tool git
check_tool curl
check_tool wget
check_tool python
check_tool go
check_tool cargo
check_tool paru


echo "
Network Tools
"

check_tool nmap
check_tool tcpdump


echo "
Web Tools
"

check_tool sqlmap
check_tool nikto
check_tool gobuster
check_tool ffuf
check_tool feroxbuster


echo "
Wireless Tools
"

check_tool aircrack-ng
check_tool bettercap


echo "
Password Tools
"

check_tool john
check_tool hashcat
check_tool hydra


echo "
Wordlists
"

if [ -f "$WORDLIST_DIR/rockyou.txt" ]
then
    echo "[✓] RockYou"
else
    echo "[✗] RockYou missing"
fi


if [ -d "$WORDLIST_DIR/SecLists" ]
then
    echo "[✓] SecLists"
else
    echo "[✗] SecLists missing"
fi


echo "
Verification Complete
"
