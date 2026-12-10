-- Hyacinthe TPH Training — Carnet professionnel privé : installation CCTV
-- À exécuter dans Supabase SQL Editor après la création des tables D.I.T.I.C.
-- Les cours restent privés : RLS n'autorise que les comptes présents dans ditic_access.
-- Script idempotent : il peut être réexécuté sans créer de doublons.

BEGIN;

INSERT INTO public.ditic_modules (slug, title, description, position, is_published)
VALUES (
  'cables-pour-hyacinthe',
  'Carnet professionnel – Installation CCTV',
  'Espace personnel de terrain : câblage des caméras, connecteurs, outils, fixations, pose, contrôles et notes de chantier. Réservé au compte autorisé de Hyacinthe.',
  13,
  TRUE
)
ON CONFLICT (slug) DO UPDATE
SET
  title = EXCLUDED.title,
  description = EXCLUDED.description,
  is_published = TRUE;

INSERT INTO public.ditic_lessons
  (module_id, slug, title, content_md, position, is_published)
SELECT
  m.id,
  v.slug,
  v.title,
  v.content_md,
  v.position,
  TRUE
FROM public.ditic_modules AS m
CROSS JOIN (VALUES
  (
    'cctv-types-cables',
    '1. Identifier les câbles utilisés en vidéosurveillance',
    'OBJECTIF\nSavoir reconnaître le câble réellement utilisé avant de le couper, de le dénuder ou de le raccorder. Toujours confirmer le type de caméra et les consignes du responsable.\n\nCÂBLE ETHERNET CAT5e / CAT6\n- Utilisé avec les caméras IP. Il contient 4 paires torsadées, soit 8 conducteurs.\n- Avec une caméra PoE et un équipement compatible, le même câble transporte les données et l’alimentation.\n- Cat5e et Cat6 sont des choix courants. Pour un lien Ethernet cuivre standard, respecter la limite de canal de 100 m et les règles de pose.\n- UTP : sans blindage global. F/UTP ou FTP : écran général en feuille. Les câbles blindés doivent être installés et mis à la terre selon les règles du système.\n\nCÂBLE COAXIAL RG59\n- Employé avec de nombreuses caméras analogiques et HD analogiques (selon la technologie).\n- Transporte le signal vidéo vers un DVR. Le connecteur courant est le BNC.\n- Certains câbles coaxiaux sont vendus en version Siamese : coaxial vidéo + deux conducteurs d’alimentation réunis dans une même gaine.\n\nCÂBLE D’ALIMENTATION 2 CONDUCTEURS\n- Sert à alimenter séparément une caméra qui ne reçoit pas son énergie par PoE.\n- Vérifier la tension, l’intensité, la polarité, la section du conducteur et la chute de tension sur la distance. Ne jamais supposer que toutes les caméras utilisent 12 V.\n\nFIBRE OPTIQUE\n- Sert surtout aux liaisons longues distances ou entre bâtiments, avec les convertisseurs ou équipements optiques adaptés. Elle transporte les données, pas l’alimentation électrique ordinaire de la caméra.\n\nÀ RETENIR\nCaméra IP : généralement Ethernet. Caméra analogique : généralement coaxial. Alimentation séparée : câble électrique adapté. La fibre sert de liaison réseau longue distance. Le choix définitif dépend du modèle de caméra et du chantier.'
  ),
  (
    'cctv-connecteurs-raccordements',
    '2. Connecteurs et raccordements',
    'RJ45\n- Terminaison habituelle d’un câble Ethernet cuivre.\n- Les deux schémas de câblage courants sont T568A et T568B. Les deux extrémités d’un câble droit doivent suivre le même schéma.\n- Ne pas mélanger les couleurs. Utiliser un testeur après sertissage.\n\nBNC\n- Connecteur courant pour le câble coaxial vidéo. Il existe plusieurs modèles selon le diamètre et la construction du câble : à sertir, à compression ou à vis. Choisir un connecteur compatible avec le RG59 utilisé.\n\nCONNECTEUR D’ALIMENTATION DC\n- Souvent utilisé pour une alimentation basse tension avec fiche cylindrique. Vérifier diamètre, tension et polarité.\n\nBORNIER / DOMINO / WAGO\n- Peut servir à raccorder des conducteurs dans un boîtier adapté, selon le type de connecteur, la tension et les règles locales. Le raccordement doit rester protégé et inaccessible aux intempéries.\n\nPRESSE-ÉTOUPE\n- Permet le passage d’un câble dans un boîtier tout en assurant le maintien et, selon le modèle, l’étanchéité. Choisir le diamètre correspondant au câble.\n\nFIBRE OPTIQUE\n- Les connecteurs courants comprennent SC et LC. Leur choix dépend des équipements et du type de fibre. Manipuler les extrémités avec propreté et ne jamais regarder dans une fibre ou un port optique actif.'
  ),
  (
    'cctv-outils-chantier',
    '3. Outils nécessaires sur le chantier',
    'OUTILS DE PRÉPARATION\n- Pince à dénuder adaptée au câble utilisé.\n- Coupe-câble ou pince coupante.\n- Pince à sertir RJ45 et, selon le matériel, outil de compression BNC.\n- Testeur de câbles réseau RJ45.\n- Multimètre pour les contrôles électriques appropriés, utilisé par une personne compétente.\n\nOUTILS DE POSE\n- Perceuse ou perforateur adapté au support.\n- Forets adaptés au béton, à la brique, au bois ou au métal.\n- Tournevis et embouts, clés, mètre ruban, niveau à bulle et crayon de traçage.\n- Aiguille tire-fil, guide-câble, escabeau ou plateforme appropriée.\n- Équipements de protection : lunettes, gants adaptés, chaussures de sécurité et protection contre les chutes selon le travail.\n\nBONNE MÉTHODE\nPréparer le matériel avant de monter. Vérifier les outils, les embouts, les batteries, les accessoires et le plan de cheminement. Ne jamais travailler près d’un circuit électrique dangereux sans autorisation, consignation et compétence appropriées.'
  ),
  (
    'cctv-vis-chevilles-fixations',
    '4. Vis, chevilles et accessoires de fixation',
    'VIS COURANTES\n- Vis à bois : fixation dans le bois ou dans un support prévu à cet effet.\n- Vis à tôle / vis autoperceuse : fixation de pièces métalliques minces, selon leur conception.\n- Vis à métaux : utilisées avec un écrou ou un taraudage adapté.\n- Tirefond : fixation robuste dans le bois ou une structure prévue pour le recevoir.\n- Vis à tête fraisée : la tête peut s’encastrer dans un logement fraisuré.\n- Vis à tête cylindrique ou bombée : tête apparente, selon le support et la platine.\n\nCHEVILLES\n- Cheville nylon universelle : maçonnerie pleine ou certains supports adaptés.\n- Cheville à expansion : béton ou maçonnerie pleine, selon les spécifications.\n- Cheville pour matériaux creux : brique creuse ou parpaing creux, modèle approprié.\n- Cheville métallique à expansion : certains supports et charges, selon le fabricant.\n- Ancrage chimique : fixation spécialisée nécessitant le respect strict de la notice et du temps de durcissement.\n\nACCESSOIRES\n- Colliers de serrage, clips, cavaliers, goulottes, conduits, boîtes de dérivation et presse-étoupes.\n- Choisir la fixation selon le poids de la caméra, le bras de levier, le support, l’exposition au vent et les recommandations du fabricant.\n- Une caméra extérieure doit être fixée sur un support suffisamment solide. Ne pas se fier uniquement à l’enduit ou à un revêtement fragile.\n\nSÉCURITÉ\nAvant de percer, vérifier l’absence de câbles électriques, conduites d’eau ou autres réseaux cachés. Demander validation au responsable en cas de doute.'
  ),
  (
    'cctv-cheminement-pose',
    '5. Cheminement et pose des câbles',
    'AVANT LA POSE\n1. Identifier le type de caméra : IP/PoE, IP avec alimentation séparée ou analogique.\n2. Repérer la caméra, l’enregistreur (NVR/DVR), le commutateur PoE et le cheminement.\n3. Mesurer la longueur avec une marge raisonnable pour les raccordements et la maintenance.\n4. Vérifier les contraintes du bâtiment, les passages autorisés et les règles de sécurité.\n\nPENDANT LA POSE\n- Éviter les angles trop serrés, l’écrasement, la traction excessive et les agrafes qui blessent la gaine.\n- Respecter le rayon de courbure du fabricant.\n- Séparer le câblage basse tension des câbles secteur conformément aux normes et consignes applicables.\n- Protéger les passages exposés avec des conduits ou goulottes adaptés.\n- Étiqueter les deux extrémités : numéro ou emplacement de caméra.\n- Prévoir une boucle de service raisonnable sans laisser pendre le câble.\n- Pour l’extérieur, utiliser des câbles et accessoires adaptés aux UV, à l’humidité et aux conditions du site. Protéger les entrées avec des presse-étoupes et boucles anti-goutte si nécessaire.\n\nÀ NE PAS FAIRE\nNe pas laisser de raccord nu exposé à la pluie. Ne pas tirer sur le connecteur. Ne pas mélanger les câbles sans identification. Ne pas alimenter une caméra avant d’avoir vérifié la compatibilité électrique.'
  ),
  (
    'cctv-tests-mise-service',
    '6. Contrôles et mise en service',
    'CONTRÔLE DU CÂBLE ETHERNET\n- Vérifier visuellement la gaine et les fiches.\n- Tester la continuité et l’ordre des conducteurs avec un testeur RJ45.\n- Rechercher les paires inversées, coupées ou en court-circuit.\n- Pour le PoE, vérifier la compatibilité de la caméra, du commutateur ou de l’injecteur et le budget de puissance disponible.\n\nCONTRÔLE DU COAXIAL\n- Vérifier la qualité des BNC, l’absence de court-circuit entre âme et blindage et la bonne fixation.\n- Vérifier la compatibilité du DVR et du format vidéo de la caméra.\n\nCONTRÔLE DE L’ALIMENTATION\n- Lire l’étiquette de la caméra et de l’alimentation. Vérifier tension, polarité et capacité en courant.\n- Éviter tout branchement improvisé. En cas de doute, arrêter et demander au responsable.\n\nESSAI FINAL\n- Vérifier que l’image apparaît sur le NVR/DVR.\n- Contrôler l’orientation, la mise au point si elle est réglable, la vision nocturne et la stabilité.\n- Vérifier l’étanchéité, le maintien mécanique, l’étiquetage et le rangement du câble.\n- Noter les anomalies et les corrections effectuées.'
  ),
  (
    'cctv-carnet-intervention',
    '7. Fiche de notes après chaque intervention',
    'À compléter après chaque journée ou intervention.\n\nDATE :\nSITE / BÂTIMENT / ZONE :\nRESPONSABLE / ÉQUIPE :\nTYPE DE CAMÉRA : IP PoE / IP alimentation séparée / analogique / autre\nMARQUE ET MODÈLE :\nTYPE DE CÂBLE POSÉ : Cat5e / Cat6 / RG59 / Siamese / alimentation / fibre / autre\nLONGUEUR APPROXIMATIVE :\nCONNECTEURS UTILISÉS :\nOUTILS UTILISÉS :\nTYPE DE SUPPORT : béton / brique / bois / métal / autre\nVIS ET CHEVILLES UTILISÉES :\nTRAVAUX RÉALISÉS :\nTESTS EFFECTUÉS ET RÉSULTATS :\nDIFFICULTÉS RENCONTRÉES :\nCE QUE J’AI APPRIS AUJOURD’HUI :\nQUESTIONS À POSER AU RESPONSABLE :\nMATÉRIEL À PRÉPARER POUR LA PROCHAINE INTERVENTION :\n\nRÈGLE : ne pas inscrire de mot de passe, code d’accès, adresse IP publique sensible ou autre secret dans ce carnet.'
  )
) AS v(slug, title, content_md, position)
WHERE m.slug = 'cables-pour-hyacinthe'
ON CONFLICT (slug) DO UPDATE
SET
  module_id = EXCLUDED.module_id,
  title = EXCLUDED.title,
  content_md = EXCLUDED.content_md,
  position = EXCLUDED.position,
  is_published = TRUE;

COMMIT;
