#!/usr/bin/env bash
set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <path-list-file>"
    exit 1
fi

while IFS= read -r src; do
    [ -z "$src" ] && continue
    [[ "$src" =~ ^[[:space:]]*# ]] && continue

    src="${src#"${src%%[![:space:]]*}"}"
    src="${src%"${src##*[![:space:]]}"}"

    src="${src/#\~/$HOME}"

    if [ ! -e "$src" ]; then
        echo "Warning: $src does not exist, skipping"
        continue
    fi

    name="${src#$HOME/}"

    if [ -d "$src" ]; then
        echo "Syncing dir:  $src -> ./$name"
        rm -rf "./$name"
        mkdir -p "$(dirname "./$name")"
        cp -r "$src" "./$name"
    else
        echo "Syncing file: $src -> ./$name"
        rm -f "./$name"
        mkdir -p "$(dirname "./$name")"
        cp "$src" "./$name"
    fi
done < "$1"

echo "Done."
