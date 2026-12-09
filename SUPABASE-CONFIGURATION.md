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
