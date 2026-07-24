#!/usr/bin/env bash

echo "========== GUPE Stats =========="

echo

echo "Installed tools:"

find "$HOME/go/bin" -type f 2>/dev/null | wc -l

echo

echo "Wordlists:"

du -sh "$HOME/wordlists" 2>/dev/null

echo

echo "GUPE Logs:"

du -sh "$HOME/GUPE/logs" 2>/dev/null
