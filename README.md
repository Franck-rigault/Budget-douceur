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

## Synchronisation entre appareils (optionnelle, Supabase)

1. Crée un projet sur supabase.com (gratuit).
2. SQL Editor, puis New query : colle le contenu de `supabase.sql` et clique sur Run.
3. Project Settings, puis API : copie « Project URL » et la clé « anon public ».
4. Colle-les dans `config.js` (sur GitHub : ouvre le fichier, crayon, modifie, Commit changes).
5. Authentication, puis Providers, puis Email : désactive « Confirm email » pour te connecter tout de suite, ou garde-le et clique sur le lien reçu.
6. Dans l'appli, en bas de page : « Synchronisation », puis crée un compte. Fais pareil sur chaque appareil avec le même e-mail.

Une fois connecté, les données se synchronisent automatiquement. La clé « anon » est faite pour être publique : chaque personne ne voit que ses propres données grâce aux règles de `supabase.sql`. Pour empêcher d'autres personnes de créer un compte, désactive « Allow new users to sign up » (Authentication, puis Sign In / Providers) une fois ton compte créé.

Si tu modifies le budget sur deux appareils en même temps hors connexion, la dernière modification enregistrée l'emporte.

## Données

Tout est enregistré dans le navigateur de l'appareil (localStorage). Rien n'est envoyé sur un serveur et rien n'est synchronisé entre appareils.

## Fichiers

| Fichier | Rôle |
|---|---|
| `index.html` | L'appli complète |
| `manifest.webmanifest`, `icon*.svg/png` | Nom et icône pour l'écran d'accueil |
| `sw.js` | Cache pour le mode hors ligne |
| `config.js`, `supabase.sql` | Réglages et base de données de la synchronisation (optionnelle) |
