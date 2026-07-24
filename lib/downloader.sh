#!/usr/bin/env bash

clone_repo(){

repo="$1"

dest="$2"

if [ ! -d "$dest" ]
then

git clone --depth 1 "$repo" "$dest"

else

echo "[✓] Already exists"

fi

}
