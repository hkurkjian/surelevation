# Journal de la surélévation

Depuis la racine du dépôt, initialiser le thème et lancer la prévisualisation
sur le Mac avec Homebrew.

```sh
git submodule update --init --recursive
brew install hugo poppler
make -C site
```

Ouvrir http://localhost:1313/ et laisser le terminal ouvert. Hugo recharge le
navigateur après chaque modification Markdown. Ctrl-C arrête le serveur.
Version testée avec PaperMod épinglé dans Git et Hugo étendu 0.158.0.

## Modifier le site

- Le premier billet est dans content/journal/le-projet.md. Pour ajouter un
  billet, depuis site/ lancer `hugo new content journal/mon-billet.md`.
  Remplacer le titre, remplir le résumé et passer draft à false pour publier.
  Les brouillons sont visibles dans le dépôt public même si Hugo les masque.
- Pour illustrer un billet, mettre index.md et chantier.jpg dans un même
  sous-dossier de content/journal/ et écrire `![La charpente](chantier.jpg)`.
- content/plans.md règle l’ordre, la légende et les deux vues par défaut.
  DP3-2 désigne la deuxième page de DP3.pdf.
- content/declaration.md liste les PDF. Pour ajouter une pièce, ajouter aussi
  son chemin dans la boucle de plans.sh.
- hugo.toml règle le titre, le menu et l’adresse du site.
- assets/css/extended/maison.css modifie les styles sans toucher au thème.
- layouts/_shortcodes/ contient les deux composants HTML.
  static/plans.js permet de comparer deux vues.

## Renouveler les plans

Compiler les sources TeX comme d’habitude sur le Mac. Mettre à jour les
PDF dans DP/ et DP11.pdf à la racine, puis exécuter `make -C site plans`
depuis la racine. Les JPEG sont régénérés pour chaque PDF modifié.
Si la pagination a changé, vérifier les légendes. Les dossiers générés
site/static/dossier et site/public sont ignorés par Git.

## GitHub Pages

Dans Settings → Pages → Build and deployment, choisir GitHub Actions.
Le workflow publie sur les changements du site ou des PDF poussés sur main.
Il peut aussi être lancé depuis Actions → Publier le site Hugo → Run workflow.
Seul site/public est envoyé à Pages. Le dépôt lui-même reste public.
Les PDF de la déclaration indiquent l’adresse et les noms des maîtres
d’ouvrage. Relire le premier billet et vérifier les pièces avant publication.
