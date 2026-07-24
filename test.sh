#!/bin/bash


GUPE_DIR="$(dirname "$(realpath "$0")")"


source "$GUPE_DIR/lib/config.sh"
source "$GUPE_DIR/lib/installer.sh"



install_pacman(){

echo "Would install pacman package: $1"

}


install_module test
