#!/bin/bash
# Les PDF compilés dans le dépôt sont les seuls originaux.
set -eu
cd "$(dirname "$0")"
out=static/dossier
mkdir -p "$out"
for pdf in ../DP/DP{1,2,3,4,5,6}.pdf ../DP11.pdf; do
    name=$(basename "$pdf" .pdf)
    if ! cmp -s "$pdf" "$out/$name.pdf"; then
        rm -f "$out/$name-"*.jpg
        pdftoppm -jpeg -scale-to 2100 -jpegopt quality=91 "$pdf" "$out/$name"
        cp "$pdf" "$out/$name.pdf"
    fi
done
