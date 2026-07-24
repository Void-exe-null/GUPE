#!/usr/bin/env bash


clear


echo "
========================================
 GUPE v2.0
 Garuda Ultimate Pentesting Edition
========================================
"


source ./lib/core.sh
source ./lib/package_manager.sh

source ./modules/web.sh
source ./modules/network.sh
source ./modules/wireless.sh
source ./modules/password.sh
source ./modules/recon.sh
source ./modules/osint.sh
source ./modules/wordlists.sh

source ./lib/ui.sh


main_menu
