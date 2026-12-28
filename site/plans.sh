#!/bin/bash
# Les PDF administratifs restent compilés à la main.
set -eu
cd "$(dirname "$0")"
mkdir -p static/dossier
for pdf in ../DP/DP{1,2,3,4,5,6}.pdf ../DP11.pdf; do
    cp "$pdf" static/dossier/
done
