#!/usr/bin/env bash


recon_tools(){

echo "Installing Reconnaissance Tools"


echo "[+] Installing Amass"

aur_install amass


echo "[+] Installing ProjectDiscovery Tools"


go_install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest


go_install github.com/projectdiscovery/httpx/cmd/httpx@latest


go_install github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest


go_install github.com/projectdiscovery/dnsx/cmd/dnsx@latest


go_install github.com/projectdiscovery/katana/cmd/katana@latest


echo "[+] Installing Assetfinder"


go_install github.com/tomnomnom/assetfinder@latest


}
