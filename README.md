# Car Game by Louis Le Maitre — Version 0.1

**[Jouer dans le navigateur](https://louloubreizh.github.io/CGLLMv0.1/)** · Jeu de conduite 3D · Unity WebGL

Au sommet de la montagne, la route centrale traverse une cuvette. Sur le circuit du périmètre, le bitume suit la crête et la pente plonge vers l’océan. Prenez la petite boucle pour travailler vos dérapages, puis attaquez le tour du sommet au chrono.

## Premier départ

1. Cliquez dans le jeu pour donner le contrôle au clavier. **Tab** ouvre les paramètres et met la partie en pause. Appuyez de nouveau sur **Tab** pour reprendre.
2. Dans **Garage**, choisissez une voiture. Dans **Affichage**, essayez le GPS 3D et ajustez le zoom.
3. Roulez avec **ZQSD** ou les **flèches**. Appuyez sur **C** pour passer dans l’habitacle. Repérez une zone de départ sur la mini-carte et entrez dedans.

## Trois voitures, trois ambiances

| Voiture | À essayer |
| --- | --- |
| **Renault Clio V6 Renault Sport** | En vue intérieure, le compteur à aiguille, le rapport, la vitesse, le GPS et la réserve de nitro passent derrière le volant. Le second écran affiche les informations de course et de drift. |
| **BMW M4** | Observez le volant suivre le braquage et écoutez le six-cylindres en accélération, puis au lever de pied. |
| **Lamborghini de police** | Activez les gyrophares avec **E** et faites un tour de crête à la tombée de la nuit. |

Les trois habitacles possèdent un rétroviseur central et deux rétroviseurs latéraux. Des caméras arrière alimentent les glaces visibles en temps réel. La Clio et la M4 ont chacune des bandes-son moteur distinctes pour les vues intérieure et extérieure. Surveillez l’aiguille en zone rouge et gardez un peu de nitro pour la sortie du virage.

## Deux types de courses

En mode libre, rejoignez une zone de départ. **O** accepte la course, **P** décline. Vous pouvez aussi quitter la zone avant de confirmer. L’invitation laisse la voiture en mouvement.

### Boucles · Petite boucle et Course périmètre

Chaque boucle a un départ commun aux deux sens. Choisissez **L** pour le sens antihoraire ou **M** pour le sens horaire. Réglez ensuite le nombre de tours avec **+** et **−**, de 1 à 20, puis validez avec **Entrée**. Par défaut, la course dure deux tours.

### Destination · Route centrale

Deux départs sont possibles. Partez de l’extrémité A pour rejoindre B, ou de B pour rejoindre A. Le point de départ détermine le sens. Dès que vous acceptez, le chrono démarre.

Suivez les points de passage dans l’ordre. Le **trait jaune continu** suit la route jusqu’au prochain point, les **pointillés jaunes** annoncent le tronçon suivant. **Échap** permet d’abandonner. À l’arrivée, le résultat s’affiche et la conduite libre reprend.

## Dérapages et records

Entrez dans un virage, donnez une brève impulsion de frein à main, puis contre-braquez en dosant l’accélérateur. Le score augmente avec la distance parcourue en glisse et l’angle de dérive.

- La glisse commence à compter à partir de **18 km/h** et **18°** de dérive, roues au sol.
- Une fois engagée, gardez un angle compris entre **12° et 78°**. Au-delà, le score cesse de progresser.
- Maintenez la glisse au moins **0,55 seconde** pour entrer au classement. Le dernier score reste visible environ trois secondes.

Les records sont **locaux au navigateur**. Choisissez votre nom de pilote avant de tenter les trois défis dans **Classement**.

| Tableau | Objectif |
| --- | --- |
| Dérapages | Marquer le plus de points. Comparez aussi les mètres glissés et la durée. |
| Courses | Améliorer le chrono sur chaque parcours, avec le véhicule de votre choix. |
| Général · Vitesse de pointe | Trouver la meilleure ligne pour atteindre votre vitesse maximale. |

## Les quatre menus de paramètres

### Garage

La liste des véhicules se trouve au-dessus de l’aperçu 3D. Sélectionnez une voiture pour actualiser sa fiche. Dépliez les rubriques pour comparer masse, transmission, rapports, régimes moteur, vitesses avant et arrière, puissances, direction, suspension, roues et vues disponibles. Survolez les icônes pour lire les infobulles.

### Commandes

Basculez entre clavier et commandes tactiles. Sur écran tactile, adaptez la sensibilité de direction et la taille des boutons. Au clavier, sélectionnez une commande puis appuyez sur la nouvelle touche. **Échap** annule la saisie, **Retour arrière** rétablit la touche d’origine. Le bouton **Rétablir les touches** réinitialise l’ensemble.

| Action | Touches par défaut |
| --- | --- |
| Accélérer / freiner puis reculer | Z / S ou ↑ / ↓ |
| Braquer | Q / D ou ← / → |
| Frein à main | Espace |
| Nitro | Maj gauche ou droite |
| Changer de caméra | C |
| Redresser la voiture | G |
| Recommencer | R |
| Couper ou redémarrer le moteur à l’arrêt | J |
| Gyrophares de la Lamborghini | E |
| Monter / descendre un rapport en boîte manuelle | Page haut / Page bas |
| Ouvrir ou fermer les paramètres | Tab |

### Affichage

- **Mini-carte** — alternez entre la vue d’ensemble et le GPS. Choisissez la vue de dessus en 2D ou la perspective en 3D. Utilisez **+** et **−** dans ce menu pour choisir l’un des cinq niveaux de zoom.
- **Rendu** — choisissez une qualité de vue. La végétation active ou désactive ensemble les arbres et les détails du terrain. Le brouillard se règle séparément.
- **Chaussée** — choisissez le revêtement parmi les variantes disponibles.
- **Ciel** — changez de panorama pour modifier la lumière ambiante, les teintes du soleil, les ombres et les reflets. Comparez le même virage sous un ciel bleu, au crépuscule profond et au clair de lune.
- **Océan** — un secret se cache en contrebas. Changez de variante, puis cherchez un point de vue dégagé depuis la crête.

| Qualité | Terrain et océan | Objets | Arbres | Détails | Ombres |
| --- | ---: | ---: | ---: | ---: | ---: |
| Très proche | 150 m | 50 m | 50 m | 30 m | 50 m |
| Proche | 200 m | 70 m | 60 m | 40 m | 70 m |
| Moyenne | 300 m | 80 m | 80 m | 60 m | 80 m |
| Lointaine | 400 m | 120 m | 100 m | 70 m | 100 m |
| Très lointaine | 500 m | 150 m | 120 m | 90 m | 150 m |

Si le navigateur ralentit, commencez en **Très proche** et désactivez la végétation. En cas d’interruption du rendu, utilisez la restauration de l’affichage proposée par le lecteur. Les commandes et les scores sont conservés.

### Classement

Sélectionnez un des trois tableaux dans la liste déroulante et parcourez les pages de résultats. Chaque ligne associe un pilote, une voiture et une performance. Effacer les données du site peut supprimer les records enregistrés sur cet appareil.

---

**Louis Le Maitre** · Car Game · Version 0.1

## Lancer le site en local

Avec Git LFS et Node.js 22.12 ou plus récent, lancez à la racine du dépôt les commandes suivantes.

```sh
git lfs pull
npm ci
npm run build
npm run preview
```

Le [workflow GitHub Pages](.github/workflows/pages.yml) publie le contenu de `Buildation` à chaque mise à jour de la branche `main`.
