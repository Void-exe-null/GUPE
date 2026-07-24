#!/usr/bin/env bash

verify() {

echo "========================================"
echo "        GUPE SYSTEM HEALTH"
echo "========================================"
echo

check() {
    if command -v "$1" >/dev/null 2>&1; then
        printf "  [✓] %-20s\n" "$1"
    else
        printf "  [✗] %-20s\n" "$1"
    fi
}

echo "CORE"
echo "----------------------------------------"
check git
check curl
check wget
check python
check go
check cargo

echo
echo "WEB"
echo "----------------------------------------"
check sqlmap
check nikto
check gobuster
check ffuf
check feroxbuster

echo
echo "NETWORK"
echo "----------------------------------------"
check nmap
check wireshark
check tcpdump

echo
echo "WIRELESS"
echo "----------------------------------------"
check aircrack-ng
check airgeddon

echo
echo "PASSWORD"
echo "----------------------------------------"
check john
check hashcat
check hydra

echo
echo "RECON"
echo "----------------------------------------"
check subfinder
check httpx
check nuclei
check assetfinder
check amass

echo
echo "WORDLISTS"
echo "----------------------------------------"

if [ -f "$HOME/wordlists/rockyou.txt" ]; then
    echo "  [✓] rockyou.txt"
else
    echo "  [✗] rockyou.txt"
fi

if [ -d "$HOME/wordlists/SecLists" ]; then
    echo "  [✓] SecLists"
else
    echo "  [✗] SecLists"
fi

if [ -d "$HOME/wordlists/PayloadsAllTheThings" ]; then
    echo "  [✓] PayloadsAllTheThings"
else
    echo "  [✗] PayloadsAllTheThings"
fi

}
