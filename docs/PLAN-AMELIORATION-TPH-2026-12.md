# Plan d'amélioration — Hyacinthe TPH Training
Date : 15 décembre 2026

## Règle de conservation
Cette phase conserve les pages, les cours, les parcours, l'identité TPH, les versions française et anglaise et le développement personnel. Aucun contenu existant ne doit être supprimé ou remplacé sans validation du fondateur.

## État technique vérifié dans le dépôt
- Site statique publié par GitHub Pages.
- Page d'accueil : `index.html`.
- Feuille de style principale : `styles.css`.
- Authentification navigateur : `supabase-auth.js`.
- Configuration publique Supabase : `supabase-config.js`.
- Documentation sécurité : `SECURITY.md` et `SUPABASE-CONFIGURATION.md`.
- Les résultats de certains quiz sont stockés localement : ils ne constituent pas une preuve de certification ni une autorisation d'accès.

## Priorités de travail

### P0 — Sécurité et protection des données
1. Vérifier dans Supabase que RLS est activé sur `ditic_access`, `ditic_modules` et `ditic_lessons`.
2. Vérifier qu'un utilisateur non autorisé ne peut lire aucun cours privé, même en appelant directement l'API.
3. Vérifier les URL de redirection, les règles de session et la déconnexion.
4. Ne jamais publier de clé `service_role`, secret, mot de passe ou cours confidentiel dans le dépôt public.
5. Considérer `localStorage` comme une sauvegarde locale modifiable par l'apprenant, jamais comme une preuve officielle de réussite.

### P1 — Fiabilité pédagogique
1. Vérifier les liens de chaque parcours et les boutons de navigation.
2. Distinguer clairement les états : « Disponible », « En cours de développement » et « À venir ».
3. Tester les QCM, les seuils de réussite, les corrections et les conditions de déverrouillage.
4. Tester les laboratoires Packet Tracer et les ressources téléchargeables sur ordinateur.
5. Vérifier la cohérence des versions françaises et anglaises.

### P2 — Expérience mobile et accessibilité
1. Tester les pages sur petit écran Android et ordinateur.
2. Vérifier les menus, contrastes, tailles de texte, boutons et formulaires.
3. Vérifier les images alternatives, les libellés accessibles et la navigation clavier.
4. Vérifier les performances et les ressources externes.

### P3 — Chaîne YouTube
1. Conserver le lien de la chaîne sur la page d'accueil.
2. Préparer une première série de courtes leçons cohérentes avec les parcours.
3. Ajouter les vidéos aux pages de cours pertinentes lorsqu'elles existent.

## Tests indispensables avant publication
- Parcours visiteur non connecté.
- Connexion avec un compte autorisé.
- Connexion avec un compte non autorisé.
- Lecture directe d'une URL de cours privé sans session.
- Lecture directe de l'API Supabase avec un utilisateur non autorisé.
- Déconnexion et expiration de session.
- Quiz sur mobile et ordinateur.
- Vérification de tous les liens internes et externes.

## Limites de cet audit
L'inspection du code public ne permet pas de confirmer les politiques RLS réellement actives dans le projet Supabase, les comptes utilisateurs, les réglages GitHub Pages, ni le comportement sur tous les appareils physiques. Ces vérifications nécessitent des tests autorisés dans les services concernés.

## Critère de publication
Aucune modification ne doit être fusionnée dans `main` tant que les changements n'ont pas été relus et les tests concernés exécutés. Préserver le site existant et préférer des modifications petites, réversibles et documentées.
