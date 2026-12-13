#!/bin/sh
set -e
cd "$(dirname "$0")"

usage() {
    echo "Aufruf: $0 hoch|mittel|niedrig" >&2
    exit 2
}

[ "$#" -eq 1 ] || usage
case "$1" in
    hoch|mittel|niedrig) awk -v prioritaet="[$1]" '$1 == prioritaet' todo.txt ;;
    *) usage ;;
esac
