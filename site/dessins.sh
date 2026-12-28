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

# Le plan du deuxième étage est encore intégré à coupe_marco.tex.
awk '
    /^\\begin\{tikzpicture\}/ { active=1 }
    active { print }
    /^\\end\{tikzpicture\}/ { active=0 }
' coupe_marco.tex > "$tmp/deuxieme.tex"
test -s "$tmp/deuxieme.tex" || { echo "Plan du deuxième étage introuvable." >&2; exit 1; }

jpeg() {
    gs -q -dSAFER -dBATCH -dNOPAUSE -sDEVICE=jpeg \
        -dFirstPage=1 -dLastPage=1 -r180 -dTextAlphaBits=4 -dGraphicsAlphaBits=4 -dJPEGQ=93 \
        -sOutputFile="$tmp/$2.jpg" "$1"
}

dessin() {
    local nom="$1" dp="$2" echelle="$3" fichier="$4" options="${5:-}"
    local ligne
    # Reprendre le préambule et les réglages de standalone.tex.
    # Remplacer uniquement DP, l'échelle et le dessin inclus.
    while IFS= read -r ligne || [[ -n "$ligne" ]]; do
        case "$ligne" in
            '\documentclass{standalone}') printf '%s\n' '\documentclass[border=5mm]{standalone}' ;;
            '\def\miseenpage{'*) printf '%s\n' '\def\miseenpage{0}' ;;
            '\def\DP{'*) printf '\\def\\DP{%s}\n' "$dp" ;;
            '\setlength{\echelle}'*) printf '\\setlength{\\echelle}{%s}\n' "$echelle" ;;
            '\begin{document}') printf '%s\n%s\n\\input{%s}\n\\end{document}\n' "$ligne" "$options" "$fichier"; break ;;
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

dessin DP5-1 5 2cm facadeprincipale '\def\fenouvertes{1}'
dessin DP5-2 5 2cm facadeprincipale '\def\fenouvertes{0}'
dessin DP5-3 5 2cm facadearriere
dessin DP5-4 5 2cm pignons
dessin DP5-5 5 2cm facadeprincipaleEx
dessin DP5-6 5 2cm facadearriereEx
dessin DP5-7 5 2cm pignonsEx
dessin DP3-1 3 2cm coupeLucien '\def\coupeFen{1}'
dessin DP3-2 3 2cm coupeLucien '\def\coupeFen{0}'
dessin DP3-3 3 2cm coupeUlysse '\def\coupeFen{1}'
dessin DP3-4 3 2cm coupeUlysse '\def\coupeFen{0}'
dessin DP3-5 3 2cm "$tmp/deuxieme.tex"
dessin DP2-1 2 1cm masseExistant
dessin DP2-2 2 1cm masseprojete
dessin DP2-3 2 1cm masseExistant '\def\usecolors{1}\input{couleurs}'
dessin DP2-4 2 1cm masseprojete '\def\usecolors{1}\input{couleurs}'

# Situation et insertion sont des documents graphiques, pas des dessins TikZ.
jpeg DP/DP1.pdf DP1-1
jpeg DP/DP6.pdf DP6-1

# Ne remplacer les images qu'après le succès de toutes les compilations.
cp "$tmp/"*.jpg "$out/"
echo "Vues enregistrées dans site/static/dossier."
