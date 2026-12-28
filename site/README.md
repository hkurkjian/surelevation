# Site de la surélévation

Depuis la racine du dépôt, initialiser le thème et lancer la prévisualisation
sur le Mac avec Homebrew.

```sh
git submodule update --init --recursive
brew install hugo ghostscript
make -C site dessins
make -C site
```

Ouvrir http://localhost:1313/ et laisser le terminal ouvert. Hugo recharge le
navigateur après chaque modification Markdown. Ctrl-C arrête le serveur.
Version testée avec PaperMod épinglé dans Git et Hugo étendu 0.158.0.

## Modifier le site

- Le site s’ouvre directement sur les plans. L’ancien billet du journal
  est conservé dans archives/le-projet.md, hors du contenu publié.
- content/_index.md règle les vues, les versions et les noms des neuf images.
  Par exemple, facade-prop2 désigne la façade principale de la proposition 2.
- content/declaration.md liste les PDF. Pour ajouter une pièce, ajouter aussi
  son chemin dans la boucle de plans.sh.
- hugo.toml règle le titre, le menu et l’adresse du site.
- assets/css/extended/maison.css modifie les styles sans toucher au thème.
- layouts/_shortcodes/ contient les deux composants HTML.
  static/plans.js affiche les versions cochées pour la vue sélectionnée.
  Il garde la sélection des versions lors d’un changement de vue et ajuste
  les tailles des images pour une comparaison à échelle commune.

## Renouveler les plans

Compiler les sources TeX comme d’habitude sur le Mac. Mettre à jour les
PDF dans DP/ et DP11.pdf à la racine. Ensuite, depuis la racine du dépôt :

```sh
make -C site dessins
make -C site
```

Le script dessins.sh utilise standalone.tex comme modèle et compile avec
pdflatex les trois vues de l’existant et des deux propositions. La valeur de
proposition est définie avant le chargement du préambule. Les dessins sont
produits à la même échelle (2 cm/m), volets ouverts, puis Ghostscript les
convertit en JPEG. Les autres plans restent dans les PDF de la déclaration.
Le modèle standalone.tex est inchangé.

Après vérification, ajouter et commiter les JPEG de site/static/dossier/.
Les PDF de ce dossier sont des copies temporaires, ignorées par Git.
La compilation Hugo copie les PDF de déclaration originaux et utilise les
JPEG versionnés. Elle ne lance ni TeX ni Ghostscript.

## GitHub Pages

Dans Settings → Pages → Build and deployment, choisir GitHub Actions.
Le workflow publie sur les changements du site ou des PDF poussés sur main.
Il peut aussi être lancé depuis Actions → Publier le site Hugo → Run workflow.
Seul site/public est envoyé à Pages. Le dépôt lui-même reste public.
Les PDF de la déclaration indiquent l’adresse et les noms des maîtres
d’ouvrage. Vérifier les pièces avant publication.
