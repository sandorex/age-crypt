#!/usr/bin/env bash
# wrapper around sops+age to act as git filter

set -eo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

KEY="$PWD/key.txt"

CMD="${1:?}"
shift || true
case "$CMD" in
    smudge)
        SOPS_AGE_KEY_FILE="$KEY" sops decrypt --input-type binary --output-type binary --filename-override "${1:?}" /dev/stdin
        ;;
    clean)
        sops encrypt --input-type binary --output-type binary --filename-override "${1:?}" /dev/stdin
        ;;
    textconv)
        cat "${1:?}" || true
        ;;
    *)
        echo "Invalid command '$CMD'"
        exit 1
        ;;
esac
