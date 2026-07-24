#!/usr/bin/env bash


install_pkg(){

for pkg in "$@"
do

if pacman -Qi "$pkg" >/dev/null 2>&1
then

success "$pkg already installed"

else

log "Installing $pkg"

sudo pacman -S --needed --noconfirm "$pkg"

fi

done

}


aur_install(){

for pkg in "$@"
do

if paru -Qi "$pkg" >/dev/null 2>&1
then

success "$pkg already installed"

else

log "Installing AUR package $pkg"

paru -S --needed --noconfirm "$pkg"

fi

done

}


go_install(){

go install "$1"

}


cargo_install(){

cargo install "$1"

}


install_pacman(){

sudo pacman -S --needed "$@"

}

install_paru(){

paru -S --needed "$@"

}

install_go(){

go install "$1"

}

install_cargo(){

cargo install "$1"

}
