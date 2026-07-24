#!/usr/bin/env bash

log(){

mkdir -p "$LOG_DIR"

echo "[$(date '+%F %T')] $1" >> "$LOG_DIR/gupe.log"

}
