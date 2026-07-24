#!/usr/bin/env bash

echo "Updating Pacman..."

sudo pacman -Syu

echo

echo "Updating AUR..."

paru -Sua

echo

echo "Updating Go packages..."

go install github.com/ffuf/ffuf/v2@latest

echo

echo "Updating Cargo packages..."

cargo install feroxbuster

echo

echo "Updating SecLists..."

if [ -d "$HOME/wordlists/SecLists/.git" ]
then
    git -C "$HOME/wordlists/SecLists" pull
fi

echo

echo "Updating PayloadsAllTheThings..."

if [ -d "$HOME/wordlists/PayloadsAllTheThings/.git" ]
then
    git -C "$HOME/wordlists/PayloadsAllTheThings" pull
fi
