# Connexion Supabase — Hyacinthe TPH Training

## Fichier à configurer
Dans `supabase-config.js`, remplacer la chaîne `COLLER_ICI_LA_PUBLISHABLE_KEY` par la Publishable Key du projet Supabase (préfixe `sb_publishable_`).

- URL du projet : https://twaiwgebvuxbxdcudswv.supabase.co
- Utiliser uniquement la Publishable Key côté navigateur.
- Ne jamais utiliser la Secret Key ou `service_role` dans GitHub Pages.

## Test
1. Attendre le déploiement GitHub Pages.
2. Ouvrir `connexion.html`.
3. Se connecter avec le compte utilisateur créé dans Supabase.
4. Le test vérifie la présence de l'utilisateur connecté dans `public.ditic_access`.

## Configuration Supabase nécessaire
Dans Authentication > URL Configuration, ajouter comme Site URL :
`https://tchanahyacinthe13-code.github.io`

Ajouter aussi l'URL de redirection :
`https://tchanahyacinthe13-code.github.io/hyacinthe-training/connexion.html`

La table `ditic_access` doit avoir une colonne UUID `user_id` correspondant à `auth.users.id`, et ses politiques RLS doivent empêcher un utilisateur non autorisé de lire les contenus privés.

## Limite de sécurité importante
GitHub Pages sert des fichiers statiques publics. Une page HTML contenant un cours privé n'est pas réellement privée, même si JavaScript la masque après connexion. Les contenus confidentiels doivent être stockés dans des tables Supabase protégées par RLS et récupérés après authentification. Ne publiez pas de cours privés dans un fichier HTML public.


## Espace personnel du fondateur — cours privés

La page `espace-prive.html` ne contient aucun cours privé dans le dépôt public. Elle récupère les leçons depuis Supabase après connexion et vérification de `public.ditic_access`. Les tables `ditic_modules` et `ditic_lessons` doivent avoir RLS activé et leurs politiques doivent limiter la lecture aux comptes présents dans `ditic_access`.

Après avoir déjà appliqué `supabase/ditic-schema.sql` et `supabase/ditic-modules-seed.sql`, exécuter dans Supabase SQL Editor le script privé remis séparément au fondateur. Ne jamais déposer le texte des cours privés dans ce dépôt GitHub public.

Une fois la Publishable Key ajoutée à `supabase-config.js`, ouvrir `connexion.html`, se connecter avec le compte autorisé, puis choisir « Ouvrir mes cours privés ». Le lien de navigation ne constitue pas la protection : la sécurité repose sur RLS côté base de données.
