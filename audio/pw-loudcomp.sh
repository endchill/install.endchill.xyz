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

    printf '[%binfo%b] Cloning endchill/pw-loudcomp\n' "$BLUE" "$RESET"

    if command -v git &>/dev/null; then
        [[ ! -e "pw-loudcomp" ]] && git clone https://github.com/endchill/pw-loudcomp.git
        printf '[%binfo%b] Running pw-loudcomp installer\n' "$BLUE" "$RESET"
        ./pw-loudcomp/installer.sh </dev/tty
        return 0
    else
        printf '%b%s%b; unable to clone the repository, git not install; Command not found' "$BOLD" "$name" "$RESET" >&2
        return 1
    fi
}

_main
exit "$?"
