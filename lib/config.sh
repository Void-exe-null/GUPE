#!/bin/bash

CONFIG_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")/../config"


get_module_config() {

    local module="$1"

    echo "$CONFIG_DIR/${module}.conf"

}


list_modules() {

    find "$CONFIG_DIR" \
        -maxdepth 1 \
        -type f \
        -name "*.conf" \
        | sort \
        | while read -r file
        do
            basename "$file" .conf
        done

}


parse_config() {

    local module="$1"

    local file

    file=$(get_module_config "$module")


    if [[ ! -f "$file" ]]
    then
        echo "Configuration missing: $module"
        return 1
    fi


    grep -v '^#' "$file" |
    sed '/^[[:space:]]*$/d'

}
