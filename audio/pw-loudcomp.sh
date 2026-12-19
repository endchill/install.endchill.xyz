#!/usr/bin/env bash

set -eu

# whether to use color or not
if [ "${CLICOLOR_FORCE:-}" = 1 ] || { [ "${CLICOLOR:-}" = 1 ] && [ -t 1 ]; }; then
    RESET="$(printf '\033[0m')"
    BOLD="$(printf '\033[1m')"
    BLUE="$(printf '\033[34m')"
else
    RESET=""
    BOLD=""
    BLUE=""
fi


_main() {
    name="${0##*/}"


    if command -v git &>/dev/null; then
        if [[ ! -e "/tmp/pw-loudcomp" ]]; then
            printf '[%binfo%b] Cloning endchill/pw-loudcomp to /tmp/pw-loudcomp\n' "$BLUE" "$RESET"
            git clone https://github.com/endchill/pw-loudcomp.git /tmp/pw-loudcomp
        else
            printf '[%binfo%b] Already cloned\n' "$BLUE" "$RESET"
        fi
        printf '[%binfo%b] Running pw-loudcomp installer\n' "$BLUE" "$RESET"
        /tmp/pw-loudcomp/installer.sh </dev/tty
        return 0
    else
        printf '%b%s%b; unable to clone the repository, git not install; Command not found' "$BOLD" "$name" "$RESET" >&2
        return 1
    fi
}

_main
exit "$?"
