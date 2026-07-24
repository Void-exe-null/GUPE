#!/usr/bin/env bash

GUPE_VERSION="2.0"

LOG_FILE="$PWD/logs/gupe.log"


log(){

    echo "[$(date '+%F %T')] $1" | tee -a "$LOG_FILE"

}


success(){

    echo "[✓] $1"

}


fail(){

    echo "[✗] $1"

}
