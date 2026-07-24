#!/usr/bin/env bash


wordlists(){

WORDLIST_DIR="$HOME/wordlists"

mkdir -p "$WORDLIST_DIR"


echo "================================"
echo "GUPE Wordlist Manager"
echo "================================"


#################################
# RockYou
#################################

echo "[+] Installing RockYou"


if [ -s "$WORDLIST_DIR/rockyou.txt" ]
then

    echo "[✓] RockYou already exists"

else

    echo "[+] Installing RockYou package..."

    paru -S --needed --noconfirm rockyou


    echo "[+] Locating rockyou.txt..."

    ROCKYOU_PATH=$(find /usr/share /opt /usr/lib -name "rockyou.txt" 2>/dev/null | head -1)


    if [ -n "$ROCKYOU_PATH" ]
    then

        cp "$ROCKYOU_PATH" "$WORDLIST_DIR/rockyou.txt"

        echo "[✓] RockYou installed"

    else

        echo "[✗] Could not locate rockyou.txt"

    fi

fi


#################################
# SecLists
#################################

echo "[+] Installing SecLists"


if [ ! -d "$WORDLIST_DIR/SecLists" ]
then

    echo "[+] Cloning SecLists..."

    git clone --depth 1 \
    https://github.com/danielmiessler/SecLists.git \
    "$WORDLIST_DIR/SecLists"


    if [ -d "$WORDLIST_DIR/SecLists" ]
    then
        echo "[✓] SecLists installed"
    else
        echo "[✗] SecLists installation failed"
    fi


else

    echo "[✓] SecLists already exists"

fi



#################################
# PayloadsAllTheThings
#################################

echo "[+] Installing PayloadsAllTheThings"


if [ ! -d "$WORDLIST_DIR/PayloadsAllTheThings" ]
then

    echo "[+] Cloning PayloadsAllTheThings..."

    git clone --depth 1 \
    https://github.com/swisskyrepo/PayloadsAllTheThings.git \
    "$WORDLIST_DIR/PayloadsAllTheThings"


    if [ -d "$WORDLIST_DIR/PayloadsAllTheThings" ]
    then
        echo "[✓] PayloadsAllTheThings installed"
    else
        echo "[✗] Payloads installation failed"
    fi


else

    echo "[✓] PayloadsAllTheThings already exists"

fi


}
