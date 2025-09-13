#!/usr/bin/env bash
# sets up age / sops in current git repository

cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

git config --local filter.age.smudge "$PWD/age/age.sh smudge"
git config --local filter.age.clean "$PWD/age/age.sh clean"
git config --local filter.age.required true
git config --local diff.age.textconv "$PWD/age/age.sh textconv"

git config --local filter.sops.smudge "$PWD/sops/sops.sh smudge %f"
git config --local filter.sops.clean "$PWD/sops/sops.sh clean %f"
git config --local filter.sops.required true
git config --local diff.sops.textconv "$PWD/sops/sops.sh textconv"
