# CGLLMv0.1

[Jouer à CGLLMv0.1](https://louloubreizh.github.io/CGLLMv0.1/) · [Historique des déploiements](https://github.com/louloubreizh/CGLLMv0.1/actions/workflows/pages.yml)

Jeu de drift Unity WebGL avec une page d’accueil React. L’engrenage ouvre le garage 3D, la configuration des commandes et le classement local des huit meilleurs dérapages. Les résultats et les préférences sont enregistrés dans le navigateur.

## Lancer le site

La démo propose quatre voitures, des commandes ZQSD, une mini-carte GPS à cinq niveaux de zoom et un menu Affichage pour régler la distance, le ciel, la route et les détails de végétation. Installez Git LFS et exécutez `git lfs pull` après le clonage pour récupérer les données du jeu.

Sous Windows, le raccourci **Lancer le serveur React** dans `BuildageWEBGL` prépare la version de production de React à partir du dernier export Unity de ce dossier. Le serveur écoute sur `http://127.0.0.1:4173/CGLLMv0.1/` pour reproduire le sous-chemin de GitHub Pages. Le raccourci **Arrêter le serveur React** ferme le processus de prévisualisation.

Le lancement utilise Node.js 22 et npm. Il installe les dépendances si nécessaire et prépare le site dans `Web/dist`. Les fichiers Unity du dossier `BuildageWEBGL` servent de source à chaque démarrage.

Pour le développement de la page React, installer les dépendances avec `npm ci`, puis lancer `npm run dev`. Dans ce mode, le lecteur attend le build Unity WebGL dans `public/unity`.

## Mettre le build à jour

Dans Unity, activer la plateforme WebGL et lancer **Jeu → Exporter WebGL optimisé**. L’export Release se trouve dans `BuildageWEBGL`. Copier ensuite son `index.html`, son dossier `Build` et son dossier `TemplateData` dans `public/unity`.

Le lecteur Unity peut décompresser les fichiers `.unityweb` sur GitHub Pages. `npm run build` vérifie les fichiers référencés par le lecteur, retire les anciens fichiers de build du dossier de sortie et attribue une URL propre à chaque version. Le workflow publie `dist` sur GitHub Pages après chaque mise à jour de `main`.
