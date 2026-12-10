-- Hyacinthe TPH Training — contenus personnels réservés au fondateur
-- À exécuter dans Supabase SQL Editor après ditic-schema.sql et ditic-modules-seed.sql.
-- Les cours sont publiés dans les tables protégées par RLS, jamais dans des fichiers HTML publics.
BEGIN;

INSERT INTO public.ditic_modules (slug, title, description, position, is_published)
VALUES
('cables-pour-hyacinthe', 'Les câbles pour Hyacinthe', 'Cours personnel : reconnaître les câbles informatiques, choisir le bon câble, réaliser les connexions et vérifier la liaison.', 13, TRUE),
('videosurveillance-terrain-hyacinthe', 'Installation de vidéosurveillance — carnet de terrain de Hyacinthe', 'Cours personnel construit à partir des premières interventions de pose et de raccordement de caméras. Les quantités et modèles seront complétés uniquement à partir des informations réellement relevées sur le terrain.', 14, TRUE)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  description = EXCLUDED.description,
  is_published = TRUE;

INSERT INTO public.ditic_lessons (module_id, slug, title, content_md, position, is_published)
SELECT m.id, v.slug, v.title, v.content_md, v.position, TRUE
FROM public.ditic_modules m
JOIN (VALUES
('cables-pour-hyacinthe', 'panorama-cables-informatiques', '1. Panorama des câbles informatiques',
'OBJECTIF
Identifier les câbles les plus courants et comprendre leur usage.

CÂBLES RÉSEAU CUIVRE
- Ethernet à paires torsadées : Cat 5e, Cat 6, Cat 6A. Connecteurs courants : RJ45 8P8C. Utilisé pour relier un PC, une imprimante réseau, un switch, un routeur ou un point d’accès.
- Câble droit : usage habituel pour connecter des équipements différents ; les équipements modernes gèrent généralement Auto-MDI/MDIX.
- Câble croisé : historiquement utilisé entre équipements de même type sans Auto-MDI/MDIX.

FIBRE OPTIQUE
- Fibre multimode : généralement utilisée sur des distances plus courtes, souvent dans les bâtiments ou salles techniques.
- Fibre monomode : adaptée aux liaisons plus longues.
- Connecteurs possibles : LC, SC, selon les modules et équipements. Ne jamais regarder dans l’extrémité d’une fibre.

AUTRES CÂBLES
- USB-A, USB-C, micro-USB : données et/ou alimentation selon la norme et le câble.
- HDMI / DisplayPort / VGA : affichage vidéo, avec capacités différentes.
- SATA : liaison de données entre carte mère et stockage interne ; alimentation SATA séparée.
- Câble console série ou USB-console : administration locale d’équipements réseau.
- Coaxial : télévision, radiofréquence et certains systèmes de vidéosurveillance analogiques.

À RETENIR
Toujours identifier les deux extrémités, le type de signal, le connecteur, la distance et les exigences de l’équipement avant de brancher.',1),
('cables-pour-hyacinthe', 'connexion-ethernet-rj45', '2. Connexion Ethernet RJ45',
'PROCÉDURE DE BASE
1. Identifier le port réseau de chaque équipement.
2. Vérifier le type et la catégorie du câble.
3. Enficher le connecteur jusqu’au clic du verrouillage.
4. Vérifier les voyants Link/Act sur les équipements, s’ils existent.
5. Contrôler l’adresse IP, le masque, la passerelle et le DNS.
6. Tester avec ping vers la passerelle puis vers une destination autorisée.

BROCHAGE T568A / T568B
T568B : blanc-orange, orange, blanc-vert, bleu, blanc-bleu, vert, blanc-marron, marron.
T568A : blanc-vert, vert, blanc-orange, bleu, blanc-bleu, orange, blanc-marron, marron.
Un lien cuivre Ethernet utilise quatre paires torsadées ; respecter le même schéma aux deux extrémités d’un câble droit.

CONTRÔLES
- Pas de broche tordue, câble écrasé ou gaine trop dénudée.
- Longueur de canal Ethernet cuivre typique : jusqu’à 100 m, selon la norme et l’installation.
- Utiliser un testeur de câblage pour vérifier continuité, ordre des fils et défauts.
- Ne pas confondre connecteur RJ45 Ethernet et prise téléphonique RJ11.',2),
('cables-pour-hyacinthe', 'fibre-optique-et-console', '3. Fibre optique et câble console',
'FIBRE OPTIQUE
- Nettoyer les connecteurs avec le matériel adapté avant raccordement.
- Respecter le type de fibre, le type de connecteur et la compatibilité des modules optiques (SFP/SFP+).
- Respecter la polarité Tx/Rx lorsque deux fibres sont utilisées.
- Éviter les courbures serrées et protéger les extrémités contre la poussière.
- Ne jamais regarder dans un port ou une fibre, même si aucune lumière n’est visible.

CÂBLE CONSOLE
1. Relier le port console du routeur/switch au PC avec le câble adapté (RJ45-console ou USB-console selon l’équipement).
2. Ouvrir un terminal série (PuTTY ou équivalent).
3. Sélectionner le bon port COM.
4. Utiliser les paramètres série indiqués par le constructeur ; pour de nombreux équipements Cisco classiques : 9600 bauds, 8 bits, aucune parité, 1 bit d’arrêt, aucun contrôle de flux.
5. Appuyer sur Entrée et vérifier l’invite CLI.

Ne jamais forcer un connecteur incompatible.',3),
('cables-pour-hyacinthe', 'diagnostic-cablage', '4. Diagnostic d’une liaison',
'MÉTHODE
1. Décrire le symptôme : absence de lien, débit faible, pertes, intermittence.
2. Contrôler alimentation et état des ports.
3. Remplacer temporairement par un câble connu fonctionnel.
4. Vérifier la catégorie, la longueur et le cheminement.
5. Examiner les compteurs d’erreurs et la négociation vitesse/duplex.
6. Tester chaque segment avec un testeur approprié.
7. Documenter le résultat et remplacer le segment défectueux.

COMMANDES WINDOWS
- ipconfig /all
- ping <passerelle>
- tracert <destination>

COMMANDES CISCO IOS
- show interfaces status
- show interfaces <interface>
- show ip interface brief
- show logging

Ne pas conclure qu’un câble est défectueux sur la seule base d’un ping : vérifier aussi IP, VLAN, port, alimentation et équipement distant.',4),
('cables-pour-hyacinthe', 'atelier-pratique-cablage', '5. Atelier pratique et fiche d’intervention',
'ATELIER
A. Relier un PC à un switch avec un câble Ethernet droit.
B. Vérifier le voyant de liaison et l’adresse IP.
C. Tester la passerelle avec ping.
D. Débrancher puis remplacer le câble par un câble connu fonctionnel ; comparer les résultats.
E. Identifier visuellement T568A et T568B sur un schéma ou une fiche de câblage.

FICHE À RENSEIGNER
- Date et lieu :
- Équipement A / port :
- Équipement B / port :
- Type et catégorie du câble :
- Longueur estimée :
- État du lien :
- Tests réalisés :
- Résultat / anomalie :
- Action corrective :

RÈGLE DE SÉCURITÉ
Ne jamais manipuler un câble endommagé ou une installation électrique sous tension sans autorisation et procédure adaptée.',5),
('videosurveillance-terrain-hyacinthe', 'bases-videosurveillance', '1. Comprendre un système de vidéosurveillance',
'OBJECTIF
Comprendre les éléments d’une installation de vidéosurveillance avant la pose.

ÉLÉMENTS POSSIBLES
- Caméras : dôme, bullet, turret, PTZ ; analogiques HD ou IP selon le système.
- Enregistreur : DVR pour de nombreux systèmes analogiques, NVR pour les caméras IP.
- Réseau : switch Ethernet, éventuellement PoE, routeur et câblage.
- Alimentation : bloc d’alimentation, alimentation centralisée ou PoE selon le matériel.
- Stockage : disque dur de vidéosurveillance dimensionné selon le nombre de caméras, résolution, fréquence d’images, rétention et codec.
- Affichage et accès : écran local, client logiciel ou application autorisée.

AVANT LA POSE
Relever marque, modèle, technologie, résolution, alimentation, connectique, emplacement et exigences du client. Ne pas supposer que toutes les caméras sont IP ou PoE.',1),
('videosurveillance-terrain-hyacinthe', 'premiere-intervention-terrain', '2. Première intervention de Hyacinthe — notes confirmées',
'CONTEXTE CONFIRMÉ
Lors de la première séance pratique évoquée, l’équipe a commencé l’installation des caméras et le travail réalisé ce jour-là portait sur l’installation / la pose et le raccordement en cours.

INFORMATIONS NON ENCORE DOCUMENTÉES
Le nombre exact de caméras, leurs modèles, la technologie (IP ou analogique), les longueurs de câbles, le modèle du DVR/NVR et les réglages réalisés n’ont pas été confirmés dans les notes disponibles. Ils ne sont donc pas inventés dans ce cours.

FICHE DE TERRAIN À COMPLÉTER APRÈS VÉRIFICATION
- Site / zone :
- Nombre exact de caméras :
- Type et modèle de chaque caméra :
- Type de câble :
- Cheminement / longueur :
- Type d’alimentation :
- Enregistreur / modèle :
- Étapes réalisées :
- Tests effectués :
- Difficultés rencontrées :',2),
('videosurveillance-terrain-hyacinthe', 'cablage-et-raccordement-cameras', '3. Câblage et raccordement des caméras',
'CAMÉRAS IP
- Liaison Ethernet cuivre vers switch PoE ou injecteur PoE compatible, si la caméra prend en charge PoE.
- Vérifier la norme PoE, la puissance disponible et le budget total du switch.
- Les caméras IP doivent être adressées correctement : DHCP réservé ou adresse statique documentée, masque, passerelle et DNS si nécessaire.
- Isoler les caméras dans un VLAN dédié lorsque l’architecture le permet.

CAMÉRAS ANALOGIQUES HD
- Liaison coaxiale adaptée (souvent avec connecteurs BNC) vers les entrées du DVR.
- Alimentation séparée ou solution prévue par le fabricant.
- Vérifier le format vidéo pris en charge par le DVR et la caméra.

BONNES PRATIQUES
Étiqueter les deux extrémités, protéger les passages, éviter les sources d’interférences et respecter les rayons de courbure. Ne jamais connecter une caméra à une alimentation dont la tension ou la polarité n’est pas confirmée.',3),
('videosurveillance-terrain-hyacinthe', 'configuration-dvr-nvr', '4. Configuration de l’enregistreur DVR / NVR',
'PROCÉDURE GÉNÉRALE — À ADAPTER AU FABRICANT
1. Vérifier l’alimentation, le disque et les connexions.
2. Effectuer la configuration initiale avec un mot de passe unique et robuste.
3. Régler date, heure et fuseau horaire ; activer NTP si disponible.
4. Pour un NVR IP : détecter ou ajouter les caméras, vérifier adresse IP, identifiants et compatibilité.
5. Régler résolution, fréquence d’images, codec et qualité selon les besoins et capacités.
6. Configurer les plages d’enregistrement : continu, détection ou événement selon le cahier des charges.
7. Définir les utilisateurs et droits d’accès minimaux.
8. Configurer l’accès distant uniquement avec l’accord du responsable, des mécanismes sécurisés et sans exposer directement l’enregistreur sur Internet.

Ne pas appliquer une procédure de marque ou un menu précis sans connaître le modèle exact.',4),
('videosurveillance-terrain-hyacinthe', 'tests-maintenance-securite', '5. Tests, dépannage, maintenance et sécurité',
'TESTS DE RÉCEPTION
- Image présente et stable sur chaque canal.
- Orientation et champ de vision conformes au besoin autorisé.
- Vision nocturne / éclairage IR vérifiés si présents.
- Enregistrement et lecture d’un extrait testés.
- Date et heure exactes.
- Détection / alertes testées si configurées.
- Accès utilisateurs vérifiés.

DÉPANNAGE
- Pas d’image : alimentation, connecteur, câble, port, compatibilité vidéo, adresse IP ou identifiants.
- Image intermittente : faux contact, alimentation insuffisante, connectique ou réseau.
- Pas d’enregistrement : disque, planning, état du stockage, date/heure.
- Caméra IP inaccessible : VLAN, IP en conflit, DHCP, PoE, route et pare-feu.

MAINTENANCE
Contrôler périodiquement fixation, boîtier, objectif, connecteurs, stockage, horloge, mises à jour et comptes.

CONFIDENTIALITÉ ET SÉCURITÉ
Installer les caméras uniquement dans les zones autorisées, informer les personnes concernées selon les règles locales, limiter les angles de vue, restreindre les accès, protéger les enregistrements et définir une durée de conservation appropriée. Ne jamais partager des images ou identifiants sans autorisation.',5),
('videosurveillance-terrain-hyacinthe', 'rapport-installation-videosurveillance', '6. Rapport d’installation et évaluation pratique',
'RAPPORT D’INTERVENTION
- Client / site (sans données personnelles inutiles) :
- Date :
- Techniciens présents :
- Nombre de caméras installées :
- Type / modèle :
- DVR / NVR :
- Câbles et alimentation :
- Emplacements / zones couvertes :
- Tests image / enregistrement :
- Réserves et anomalies :
- Actions restantes :
- Validation du responsable :

ÉVALUATION PRATIQUE
1. Identifier la technologie de la caméra et son alimentation.
2. Choisir le câble et le connecteur compatibles.
3. Réaliser un raccordement propre et étiqueté.
4. Vérifier le flux vidéo et l’enregistrement.
5. Expliquer les mesures de sécurité et de confidentialité.

Le rapport final doit refléter uniquement les opérations réellement réalisées.',6)
) AS v(module_slug, slug, title, content_md, position)
ON m.slug = v.module_slug
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  content_md = EXCLUDED.content_md,
  position = EXCLUDED.position,
  is_published = TRUE;

COMMIT;
