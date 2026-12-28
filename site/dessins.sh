#!/bin/bash
# Générer les vues sur le Mac, à partir de standalone.tex.
# Lancer depuis site/ avec make dessins après avoir modifié les sources.
set -eu
cd "$(dirname "$0")/.."
grep -Fxq '\begin{document}' standalone.tex || { echo "Modèle standalone.tex invalide." >&2; exit 1; }
out="$PWD/site/static/dossier"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$out"

for executable in pdflatex gs; do
    command -v "$executable" >/dev/null || {
        echo "$executable est nécessaire pour make dessins." >&2
        exit 1
    }
done

jpeg() {
    gs -q -dSAFER -dBATCH -dNOPAUSE -sDEVICE=jpeg \
        -dFirstPage=1 -dLastPage=1 -r180 -dTextAlphaBits=4 -dGraphicsAlphaBits=4 -dJPEGQ=93 \
        -sOutputFile="$tmp/$2.jpg" "$1"
}

dessin() {
    local nom="$1" proposition="$2" fichier="$3"
    local ligne
    # Reprendre le préambule et les réglages de standalone.tex.
    # Définir la proposition avant le chargement de variables.tex.
    while IFS= read -r ligne || [[ -n "$ligne" ]]; do
        case "$ligne" in
            '\documentclass{standalone}') printf '%s\n' '\documentclass[border=5mm]{standalone}' ;;
            '\def\miseenpage{'*) printf '%s\n' '\def\miseenpage{0}' ;;
            '\def\DP{'*) printf '%s\n' '\def\DP{5}' ;;
            '\def\proposition{'*) printf '\\def\\proposition{%s}\n' "$proposition" ;;
            '\def\fenouvertes{'*) printf '%s\n' '\def\fenouvertes{1}' ;;
            '\setlength{\echelle}'*) printf '%s\n' '\setlength{\echelle}{2cm}' ;;
            '\begin{document}') printf '%s\n\\input{%s}\n\\end{document}\n' "$ligne" "$fichier"; break ;;
            *) printf '%s\n' "$ligne" ;;
        esac
    done < standalone.tex > "$tmp/$nom.tex"
    echo "Compilation de $nom"
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$tmp" \
        "$tmp/$nom.tex" > "$tmp/$nom-compilation.log" || {
        cat "$tmp/$nom-compilation.log" >&2
        exit 1
    }
    jpeg "$tmp/$nom.pdf" "$nom"
}

# L'existant est commun aux deux propositions.
dessin facade-existant 1 facadeprincipaleEx
dessin arriere-existant 1 facadearriereEx
dessin pignons-existant 1 pignonsEx

# Générer les trois vues pour chaque valeur de \proposition.
for proposition in 1 2; do
    dessin "facade-prop$proposition" "$proposition" facadeprincipale
    dessin "arriere-prop$proposition" "$proposition" facadearriere
    dessin "pignons-prop$proposition" "$proposition" pignons
done

# Ne remplacer les images qu'après le succès de toutes les compilations.
cp "$tmp/"*.jpg "$out/"
echo "Vues enregistrées dans site/static/dossier."
