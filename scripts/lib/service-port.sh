#!/bin/bash

# Read the value after the first '=' and strip matching outer quotes.
# Keep a quoted empty value so it still fails port validation.
manifest_service_port() {
    awk -v single_quote="'" '/^service_port[[:space:]]*=/ {
        sub(/^[^=]*=[[:space:]]*/, "")
        sub(/[[:space:]]+$/, "")
        quote = substr($0, 1, 1)
        if (length($0) > 2 && (quote == "\"" || quote == single_quote) &&
            substr($0, length($0), 1) == quote) {
            $0 = substr($0, 2, length($0) - 2)
        }
        print
        exit
    }' "$1"
}

# Print a decimal JSON number, stripping leading zeroes before range checks.
# Zero is the standalone sentinel for an app with no listening port.
normalize_port_number() {
    local port="$1"
    [[ "$port" =~ ^0*([1-9][0-9]*|0)$ ]] || return 1
    port="${BASH_REMATCH[1]}"
    [ "${#port}" -le 5 ] && [ "$port" -le 65535 ] || return 1
    printf '%s\n' "$port"
}

# Validate every entry and print the first one. A wizard variable is returned
# as text so callers can use a metadata default without expanding it.
service_port_primary() {
    local spec="$1" remaining="$1" entry port primary=""
    local entry_pattern='^[[:space:]]*([^[:space:]]+)[[:space:]]*$'
    local variable_pattern='^\$\{[a-zA-Z_][a-zA-Z0-9_]*\}$'

    while :; do
        entry="${remaining%%,*}"
        [[ "$entry" =~ $entry_pattern ]] || return 1
        entry="${BASH_REMATCH[1]}"
        if [[ "$entry" =~ $variable_pattern ]]; then
            port="$entry"
        else
            port="$(normalize_port_number "$entry")" || return 1
            if [ "$port" = 0 ] && [[ "$spec" == *,* ]]; then
                return 1
            fi
        fi
        primary="${primary:-$port}"
        [[ "$remaining" == *,* ]] || break
        remaining="${remaining#*,}"
    done

    printf '%s\n' "$primary"
}

# L1 reads the literal assignment from meta.env.
metadata_default_port() {
    local meta="$1" port
    [ -f "$meta" ] || return 0
    port="$(awk '/^DEFAULT_PORT=/ { sub(/^DEFAULT_PORT=/, ""); print; exit }' "$meta")"
    case "$port" in
        \"*\") port="${port#\"}"; port="${port%\"}" ;;
        \'*\') port="${port#\'}"; port="${port%\'}" ;;
    esac
    printf '%s\n' "$port"
}
