#!/usr/bin/env bash
# wrapper around age to act as git filter

set -eo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

KEY="$PWD/key.txt"
PUB_KEY="$PWD/pub.key.txt"

CMD="${1:?}"
shift || true
case "$CMD" in
    smudge)
        age --identity "$KEY" --decrypt --output - /dev/stdin
        ;;
    clean)
        age --recipients-file "$PUB_KEY" --encrypt --output - /dev/stdin
        ;;
    textconv)
        cat "${1:?}" || true
        ;;
    *)
        echo "Invalid command '$CMD'"
        exit 1
        ;;
esac
