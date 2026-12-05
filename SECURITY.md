# Sécurité — Hyacinthe TPH Training

## Périmètre et architecture
Le dépôt publie un site principalement statique sur GitHub Pages. Les pages HTML, CSS et JavaScript livrées au navigateur sont publiques et ne peuvent contenir aucun secret. Le navigateur de l'apprenant n'est pas une frontière de confiance.

## Constats initiaux
- Le dépôt est public : le code source est consultable. Ne jamais y stocker de mot de passe, jeton, clé privée, secret API ou donnée personnelle.
- Les validations et scores conservés dans localStorage peuvent être modifiés par le visiteur. Ils sont utiles à une progression locale, pas à une certification ni à une décision d'accès sensible.
- GitHub Pages ne fournit pas de logique serveur pour valider les résultats, authentifier des membres ou appliquer des règles d'autorisation personnalisées.
- Les fichiers JavaScript sont exécutés dans le navigateur. Éviter d'injecter des données non fiables avec innerHTML ; préférer textContent et les API DOM.
- Les déploiements sont déclenchés depuis la branche main. Les modifications doivent être relues et testées avant publication.

## Mesures immédiates pour les mainteneurs
1. Activer l'authentification à deux facteurs ou une passkey sur le compte GitHub.
2. Conserver les méthodes de récupération du compte en lieu sûr ; ne jamais partager de codes de récupération.
3. Utiliser des mots de passe uniques avec un gestionnaire de mots de passe.
4. Garder le dépôt sans secrets. En cas de fuite, révoquer immédiatement le secret concerné ; supprimer le fichier de l'historique ne suffit pas.
5. Utiliser des branches de travail et des pull requests. Examiner les changements avant leur fusion dans main.
6. Limiter les permissions GitHub Actions au strict nécessaire et épingler les actions tierces à des SHA vérifiés lorsque cela est praticable.
7. Activer Dependabot pour les dépendances GitHub Actions et examiner les alertes de sécurité disponibles.
8. Maintenir des copies de sauvegarde du contenu et tester périodiquement la restauration.
9. Vérifier les liens, scripts tiers et changements de contenu avant publication.
10. Ne pas collecter de données personnelles dont la plateforme n'a pas besoin.

## Contrôles de conception
- Ne jamais placer de secrets dans HTML, CSS, JavaScript client, dépôt public ou variables compilées côté client.
- Toute future authentification, autorisation, note officielle ou progression synchronisée doit être validée côté serveur par un service adapté.
- Appliquer le moindre privilège aux comptes, rôles, jetons et workflows.
- Utiliser HTTPS ; GitHub Pages fournit HTTPS lorsque le domaine et les paramètres le permettent.
- Pour un futur backend, prévoir validation stricte des entrées, encodage des sorties, protections CSRF adaptées, limitation de débit, journaux, sauvegardes et gestion des sessions.
- Une politique CSP robuste et les autres en-têtes HTTP de sécurité doivent être configurés au niveau de l'hébergement ou du proxy. Les balises meta ne remplacent pas tous les en-têtes HTTP.
- Ne pas prétendre qu'un scan automatisé garantit l'absence de vulnérabilités.

## Gestion d'un incident
1. Préserver les éléments utiles et noter l'heure, les pages et les symptômes.
2. Révoquer les jetons ou identifiants compromis depuis le fournisseur concerné.
3. Restaurer une version connue comme saine si nécessaire.
4. Examiner les commits, workflows et paramètres du dépôt.
5. Informer les personnes concernées si des données personnelles ont été exposées, selon les obligations applicables.
6. Documenter la cause, les actions correctives et les enseignements.

## Divulgation responsable
Pour signaler une vulnérabilité, contacter le mainteneur via les coordonnées publiques du dépôt sans publier de preuve contenant des données personnelles, secrets ou accès à des tiers. Ne pas tester de systèmes sans autorisation explicite.

## Limites
Ce document est un socle de bonnes pratiques, pas un audit de pénétration ni une certification. Les paramètres de sécurité du compte, les protections de branche et les fonctions GitHub dépendant du plan doivent être vérifiés dans l'interface GitHub par le propriétaire.
