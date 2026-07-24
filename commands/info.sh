#!/usr/bin/env bash


ROOT="$(cd "$(dirname "$0")/.." && pwd)"

DATABASE="$ROOT/database/tools.conf"


TOOL="$1"


if [ -z "$TOOL" ]
then

echo "Usage:"
echo "gupe info TOOL"

exit 1

fi


RESULT=$(grep "^$TOOL|" "$DATABASE")


if [ -z "$RESULT" ]
then

echo "[✗] Tool not found in GUPE database"

exit 1

fi


IFS="|" read NAME CATEGORY METHOD COMMAND DESCRIPTION <<< "$RESULT"


echo "
================================
GUPE TOOL INFORMATION
================================

Name:
$NAME

Category:
$CATEGORY

Install Method:
$METHOD

Command:
$COMMAND

Description:
$DESCRIPTION

"
