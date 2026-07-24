#!/usr/bin/env bash

#################################
# GUPE Installer
# Garuda Ultimate Pentesting Edition
#################################

VERSION="3.6.0"

ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "
================================
GUPE Installer v$VERSION
================================
"


echo "[+] Checking dependencies"


DEPENDENCIES=(
git
pacman
sudo
)


for DEP in "${DEPENDENCIES[@]}"
do

if command -v "$DEP" >/dev/null 2>&1
then

echo "[✓] $DEP"

else

echo "[✗] Missing $DEP"

exit 1

fi

done



INSTALL_DIR="/opt/GUPE"


echo ""
echo "[+] Installing GUPE to $INSTALL_DIR"



sudo rm -rf "$INSTALL_DIR"

sudo cp -r "$ROOT" "$INSTALL_DIR"



echo "[+] Setting permissions"

sudo chmod +x "$INSTALL_DIR/gupe"

sudo find "$INSTALL_DIR/commands" -type f -name "*.sh" -exec chmod +x {} \;



echo "[+] Creating system command"


sudo ln -sf "$INSTALL_DIR/gupe" /usr/local/bin/gupe



echo "

================================
GUPE Installation Complete
================================

Run:

gupe

to start GUPE.

Version:
$VERSION

"
