-- D.I.T.I.C. module catalogue seed.
-- Run only AFTER supabase/ditic-schema.sql has succeeded.
-- Modules are intentionally unpublished until their lessons are written and reviewed.

INSERT INTO public.ditic_modules (slug, title, description, position, is_published)
VALUES
  ('windows-postes', 'Windows et administration des postes', 'Prise en main de Windows, configuration des postes, comptes locaux, paramètres, mises à jour et outils d’administration.', 1, FALSE),
  ('linux-administration', 'Linux et administration système', 'Terminal, système de fichiers, utilisateurs, permissions, services, paquets et journaux système.', 2, FALSE),
  ('windows-server', 'Windows Server', 'Installation, configuration initiale, rôles et fonctionnalités, Active Directory et administration de serveurs.', 3, FALSE),
  ('utilisateurs-permissions', 'Gestion des utilisateurs et des permissions', 'Création et gestion des comptes, groupes, droits d’accès, stratégies et bonnes pratiques.', 4, FALSE),
  ('serveurs-services', 'Serveurs et services informatiques', 'Notions de serveur, services réseau, DNS, DHCP, partage de fichiers et vérifications de disponibilité.', 5, FALSE),
  ('installation-logiciels', 'Installation et configuration des logiciels', 'Préparation, installation, mise à jour, configuration, compatibilité et désinstallation maîtrisée.', 6, FALSE),
  ('maintenance', 'Maintenance préventive et corrective', 'Entretien des postes, contrôles périodiques, diagnostic matériel et logiciel et interventions documentées.', 7, FALSE),
  ('sauvegarde-restauration', 'Sauvegardes et restauration', 'Principes de sauvegarde, choix des données, planification, vérification et restauration contrôlée.', 8, FALSE),
  ('supervision', 'Supervision et surveillance', 'Surveillance des ressources, espace disque, mémoire, processeur, journaux, alertes et disponibilité.', 9, FALSE),
  ('diagnostic-depannage', 'Diagnostic et dépannage', 'Méthode de diagnostic, collecte d’informations, hypothèses, tests, résolution et validation.', 10, FALSE),
  ('assistance-employes', 'Assistance aux employés', 'Accueil des demandes, qualification, communication, assistance à distance et accompagnement des utilisateurs.', 11, FALSE),
  ('gestion-incidents', 'Gestion des incidents et documentation', 'Enregistrement, priorisation, suivi, escalade, résolution, compte rendu et base de connaissances.', 12, FALSE)
ON CONFLICT (slug) DO UPDATE
SET
  title = EXCLUDED.title,
  description = EXCLUDED.description,
  position = EXCLUDED.position;
