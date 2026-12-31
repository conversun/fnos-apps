#!/bin/bash
# Prints the install form an FPK declares as compact JSON, or [] when it has
# none. The store shows it right away instead of downloading the package first.
# Fails when the archive or the form is unreadable, so callers can leave the
# field out and the store falls back to asking the package itself.
install_wizard() {
    local fpk="$1" members member
    members=$(tar -tzf "$fpk" 2>/dev/null) || return 1
    member=$(grep -xE '(\./)?wizard/install' <<< "$members" | head -1) || true
    if [ -z "$member" ]; then
        echo '[]'
        return 0
    fi
    tar -xzOf "$fpk" "$member" | jq -ce 'if type == "array" then . else error("not a list of steps") end'
}
