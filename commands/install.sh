#!/usr/bin/env bash


ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/config/gupe.conf"

source "$ROOT/lib/logger.sh"
source "$ROOT/lib/downloader.sh"
source "$ROOT/lib/package_manager.sh"
source "$ROOT/lib/installer.sh"

source "$ROOT/modules/core.sh"
source "$ROOT/modules/network.sh"
source "$ROOT/modules/web.sh"
source "$ROOT/modules/wireless.sh"
source "$ROOT/modules/password.sh"
source "$ROOT/modules/recon.sh"
source "$ROOT/modules/osint.sh"
source "$ROOT/modules/wordlists.sh"



while true
do

clear

echo "
==========================================
GUPE - Garuda Ultimate Pentest Edition
==========================================


1) Install Core Packages

2) Install Network Tools

3) Install Web Tools

4) Install Wireless Tools

5) Install Password Tools

6) Install Recon Tools

7) Install OSINT Tools

8) Install Wordlists

9) Install Everything

0) Exit


"


read -p "Choose option: " choice


case $choice in


1)
core
;;


2)
network_tools
;;


3)
web_tools
;;


4)
wireless_tools
;;


5)
password_tools
;;


6)
recon_tools
;;


7)
osint_tools
;;


8)
wordlists
;;


9)

echo "Installing Full GUPE Environment"

core_tools

network_tools

web_tools

wireless_tools

password_tools

wordlists

echo "GUPE installation complete"

;;


0)
exit
;;


*)
echo "Invalid option"
sleep 2
;;


esac


done
