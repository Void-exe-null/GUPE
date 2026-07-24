#!/usr/bin/env bash


osint_tools(){

echo "Installing OSINT Tools"


echo "[+] Installing Sherlock"

git_clone \
https://github.com/sherlock-project/sherlock.git \
"$HOME/tools/sherlock"


echo "[+] Installing Maigret"

git_clone \
https://github.com/soxoj/maigret.git \
"$HOME/tools/maigret"


echo "[+] Installing theHarvester"

install_pkg theharvester


echo "[+] Installing Holehe"

python -m pip install holehe


}
