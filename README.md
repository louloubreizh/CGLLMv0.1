# CGLLMv0.1 · Démo WebGL

[Jouer à la démo](https://louloubreizh.github.io/CGLLMv0.1/)

Jeu de drift sur circuit. **Tab** ouvre ou ferme les paramètres. **ZQSD** et les flèches servent à conduire. Les commandes sont personnalisables dans le jeu.

## Tester le site

Avec Node.js 22.12 ou plus récent et Git LFS :

```powershell
git lfs pull
npm ci
npm run build
npm run preview
```

Le lecteur affiche le chargement du circuit et dispose d’une commande de plein écran. Cliquer sur le circuit donne le focus au clavier.

## Mettre à jour la démo

Remplacer le contenu de `Buildation` par le nouvel export Unity. Le dossier contient le lecteur `index.html`, les binaires sous `Build`, les ressources du lecteur sous `TemplateData` et, si nécessaire, `StreamingAssets`. Le binaire de données est suivi par Git LFS.

Un push sur `main` lance le [workflow GitHub Pages](.github/workflows/pages.yml). Le workflow compile le site à partir de `Buildation`, versionne les fichiers du lecteur et publie le résultat depuis `dist`.
