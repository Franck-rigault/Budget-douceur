# Mon Budget

Appli de budget mensuel pour téléphone, en un seul fichier HTML, sans serveur ni compte.

- Revenus, dépenses fixes (logement, assurances, compte commun, abonnements, crédits) et dépenses variables (courses, essence, resto, shopping), avec catégories personnalisables.
- Un montant par ligne, une case « passé sur le compte » et une corbeille avec annulation.
- Reste à dépenser, dépenses à venir, répartition, graphique par catégorie et évolution sur l'année.
- Thème clair et sombre automatique. Mode hors ligne et installation sur l'écran d'accueil quand le site est servi en HTTPS.

## Mettre en ligne avec GitHub Pages

1. Dans le dépôt : Settings, puis Pages.
2. Source : « Deploy from a branch », branche `main`, dossier `/ (root)`.
3. Ouvre l'adresse `https://<ton-pseudo>.github.io/<nom-du-dépôt>/` sur ton téléphone.
4. Chrome : menu, puis « Ajouter à l'écran d'accueil ». Safari : Partager, puis « Sur l'écran d'accueil ».

## Données

Tout est enregistré dans le navigateur de l'appareil (localStorage). Rien n'est envoyé sur un serveur et rien n'est synchronisé entre appareils.

## Fichiers

| Fichier | Rôle |
|---|---|
| `index.html` | L'appli complète |
| `manifest.webmanifest`, `icon*.svg/png` | Nom et icône pour l'écran d'accueil |
| `sw.js` | Cache pour le mode hors ligne |
