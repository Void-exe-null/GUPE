#!/usr/bin/env bash


main_menu(){

while true
do

clear

echo "
========================================

 GUPE v2.0
 Garuda Ultimate Pentesting Edition

========================================

1) Core Tools

2) Network Tools

3) Web Pentesting

4) Wireless Tools

5) Password Tools

6) Recon Tools

7) OSINT Tools

8) Wordlists

9) Install Everything

0) Exit

"

read -p "Choose option: " choice


case $choice in

1) core_tools ;;
2) network_tools ;;
3) web_tools ;;
4) wireless_tools ;;
5) password_tools ;;
6) recon_tools ;;
7) osint_tools ;;
8) wordlists ;;
9) install_all ;;
0) exit ;;
*) echo "Invalid option"; sleep 2 ;;

esac

done

}
