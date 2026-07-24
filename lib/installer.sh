#!/usr/bin/env bash

####################################
# Generic Install Functions
####################################

install_category(){

    CATEGORY="$1"

    case "$CATEGORY" in

        core)

            install_pacman \
            git curl wget unzip python python-pip \
            go rust base-devel

        ;;

        network)

            install_pacman \
            nmap \
            wireshark-qt \
            tcpdump \
            net-tools \
            bind \
            traceroute \
            arp-scan

        ;;

        web)

            install_pacman \
            sqlmap \
            nikto \
            gobuster

            install_go github.com/ffuf/ffuf/v2@latest

            install_cargo feroxbuster

        ;;

        wireless)

            install_pacman \
            aircrack-ng \
            bettercap \
            reaver \
            hcxdumptool

        ;;

        password)

            install_pacman \
            john \
            hashcat \
            hydra

        ;;

        wordlists)

            wordlists

        ;;

    esac

}
