-- Hyacinthe TPH Training — cours privé vidéosurveillance
-- À exécuter dans Supabase SQL Editor APRÈS ditic-schema.sql.
-- Ce cours est destiné au compte personnel autorisé via public.ditic_access.
-- Il n'ajoute aucune page publique et ne modifie pas CompTIA A+.

BEGIN;

WITH new_module AS (
  INSERT INTO public.ditic_modules
    (slug, title, description, position, is_published)
  VALUES (
    'videosurveillance-terrain-hyacinthe',
    'Installation et maintenance des systèmes de vidéosurveillance',
    'Cours pratique privé : préparation du chantier, outils, vis et chevilles, câblage, caméras IP et analogiques, PoE, DVR/NVR, configuration, tests, maintenance et dépannage.',
    (SELECT COALESCE(MAX(position), 0) + 1 FROM public.ditic_modules),
    TRUE
  )
  ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    is_published = TRUE
  RETURNING id
)
INSERT INTO public.ditic_lessons
  (module_id, slug, title, content_md, position, is_published)
SELECT
  new_module.id, lesson.slug, lesson.title, lesson.content_md,
  lesson.position, TRUE
FROM new_module
CROSS JOIN (VALUES

('videosurveillance-01-fondamentaux',
'Leçon 1 — Comprendre un système de vidéosurveillance',
$lesson$
# Objectifs
À la fin de cette leçon, tu dois pouvoir expliquer le rôle d'une caméra, distinguer les grandes familles de systèmes et suivre le trajet de l'image jusqu'à l'écran.

## 1. À quoi sert la vidéosurveillance ?
Un système de vidéosurveillance (CCTV, *Closed-Circuit Television*) capture des images, les transporte, les enregistre et permet de les consulter en direct ou en différé. Il peut contribuer à la sécurité des personnes et des biens, à condition d'être installé, configuré et utilisé dans le respect des règles applicables.

Un système complet peut comprendre :
- une ou plusieurs caméras ;
- des câbles ou une liaison sans fil ;
- un commutateur réseau, éventuellement PoE ;
- un enregistreur DVR ou NVR, ou un serveur ;
- un disque dur adapté à l'enregistrement vidéo ;
- un écran, un routeur et parfois un onduleur (UPS) ;
- des connecteurs, boîtes de jonction, supports et fixations.

## 2. Les deux grandes familles

### Caméra analogique
Elle transmet un signal vidéo vers un DVR, souvent par câble coaxial. Selon la technologie, le câble peut aussi transporter l'alimentation ou celle-ci peut arriver séparément. On rencontre notamment les familles TVI, CVI, AHD et CVBS. Le connecteur vidéo courant est le BNC.

### Caméra IP
Elle numérise l'image et communique sur un réseau Ethernet. Elle se raccorde généralement à un switch PoE ou à un NVR PoE par câble à paires torsadées terminé en RJ45. Elle possède une adresse IP et peut être configurée via son interface ou un logiciel constructeur.

## 3. Les formes de caméras
- **Dôme (dome)** : boîtier arrondi, souvent utilisé à l'intérieur ou sous abri.
- **Tourelle (turret / eyeball)** : tête orientable, pratique pour régler l'angle.
- **Bullet** : forme cylindrique, souvent visible et utilisée à l'extérieur.
- **PTZ** : *Pan-Tilt-Zoom* ; orientation horizontale, verticale et zoom motorisés.
- **Fisheye / panoramique** : champ de vision très large, selon le modèle.

La forme ne détermine pas à elle seule les performances. Il faut vérifier la fiche technique : résolution, objectif, angle de vue, vision nocturne, indice IP, plage de température, audio et compatibilité.

## 4. Chaîne de fonctionnement

**Caméra → câble / réseau → switch ou DVR/NVR → stockage → écran ou application.**

Pour une caméra IP PoE, le câble Ethernet peut transporter simultanément les données et l'alimentation électrique. Pour une caméra analogique, la vidéo arrive généralement au DVR par coaxial et l'alimentation par une ligne distincte ou un câble combiné.

## 5. Vocabulaire français / anglais
| Français | Anglais |
|---|---|
| Vidéosurveillance | CCTV / video surveillance |
| Caméra IP | IP camera |
| Caméra dôme | Dome camera |
| Caméra tourelle | Turret camera |
| Caméra tube | Bullet camera |
| Enregistreur | Recorder |
| Enregistreur réseau | NVR |
| Enregistreur numérique analogique | DVR |
| Champ de vision | Field of view (FOV) |
| Vision nocturne | Night vision |

## À retenir
Ne commence jamais un chantier en supposant que toutes les caméras se raccordent de la même façon. Identifie d'abord la technologie, la tension, les connecteurs et les équipements compatibles.

## Exercice terrain
Lorsque tu es sur le chantier, relève sans démonter :
1. la marque et la référence de la caméra ;
2. sa forme (dôme, tourelle, bullet, PTZ…) ;
3. le type de câble qui arrive à proximité ;
4. la présence d'un RJ45, BNC ou connecteur d'alimentation ;
5. le modèle du DVR/NVR ou du switch utilisé.

Ne débranche aucun équipement sans autorisation.
$lesson$, 1),

('videosurveillance-02-outils-fixations',
'Leçon 2 — Outils, vis, chevilles et pièces de fixation',
$lesson$
# Objectifs
Reconnaître les outils et nommer correctement les fixations rencontrées lors de la pose d'une caméra, d'un support ou d'une boîte de jonction.

## 1. Les outils courants
- **Perceuse-visseuse (drill/driver)** : percer et visser avec l'embout ou le foret adapté.
- **Perforateur (rotary hammer)** : percer les matériaux durs comme le béton, avec le foret approprié.
- **Jeu de forets (drill bits)** : forets bois, métal, maçonnerie ; le diamètre doit correspondre à la fixation.
- **Tournevis plat et cruciforme (flathead / Phillips screwdriver)** : serrage manuel.
- **Embouts Torx, Pozidriv, Phillips, Allen/hex** : formes différentes ; choisir exactement l'embout de la tête de vis.
- **Pince coupante (side cutters)** et **pince à dénuder (wire stripper)** : couper et préparer les conducteurs.
- **Pince à sertir RJ45 (crimping tool)** : sertir une fiche RJ45 non pré-montée.
- **Testeur de câble réseau (cable tester)** : vérifier le câblage et la continuité.
- **Mètre ruban (tape measure)**, niveau à bulle (spirit level), marqueur, lampe et escabeau/échelle adaptés.

## 2. Les vis à connaître

| Nom français | Nom anglais | Utilisation habituelle |
|---|---|---|
| Vis à bois | Wood screw | Fixation dans du bois adapté |
| Vis à tôle / autoforeuse | Self-tapping / self-drilling screw | Tôle ou profil métallique selon le modèle |
| Vis mécanique / vis machine | Machine screw | Assemblage dans un filetage ou avec écrou |
| Vis à tête fraisée | Countersunk screw | Tête affleurante dans un fraisage adapté |
| Vis à tête cylindrique / bombée | Pan-head screw | Fixation avec tête apparente |
| Tirefond | Lag screw / coach screw | Fixation robuste dans le bois ou support adapté |
| Boulon | Bolt | Assemblage généralement avec écrou |
| Goujon | Stud | Tige filetée ancrée ou traversante |
| Vis béton | Concrete screw | Fixation directe dans béton après perçage conforme |

**Attention :** le mot « boulon » désigne souvent l'ensemble vis/boulon et écrou dans le langage courant. Sur un chantier, montre la pièce si le nom est incertain.

## 3. Les accessoires de fixation
- **Écrou (nut)** : pièce filetée qui se visse sur une vis ou une tige.
- **Rondelle plate (flat washer)** : répartit l'effort et protège la surface.
- **Rondelle frein (lock washer)** : aide à limiter le desserrage selon sa conception ; elle ne remplace pas un montage conforme.
- **Cheville nylon (plastic wall plug)** : s'insère dans un trou pour recevoir une vis dans certains supports.
- **Cheville à expansion (expansion anchor)** : se bloque dans le matériau en s'élargissant.
- **Cheville métallique / ancrage mécanique (metal anchor)** : pour certains supports et charges, selon la notice.
- **Cheville Molly / à expansion pour cloison creuse (hollow-wall anchor)** : pour certains matériaux creux ; vérifier la charge admissible.
- **Boîte de jonction (junction box)** : protège les raccordements et facilite une pose propre.
- **Support mural ou plafond (mounting bracket)** : permet de fixer et orienter la caméra.

## 4. Comment choisir la fixation ?
Le choix dépend de quatre éléments :
1. **Le support** : béton, brique pleine, parpaing creux, bois, métal, plaque de plâtre.
2. **La charge** : poids de la caméra, du bras, de la boîte et prise au vent.
3. **L'environnement** : intérieur, humidité, corrosion, extérieur.
4. **La notice** : diamètre, profondeur, entraxe, charge admissible et méthode de pose.

Une cheville pour cloison creuse ne convient pas automatiquement au béton. Une vis à bois ne doit pas être utilisée dans un matériau où elle ne peut pas prendre correctement. Pour une caméra extérieure exposée au vent, le support et l'ancrage doivent être dimensionnés en conséquence.

## 5. Lire une référence de vis
Exemple : **4,8 × 25 mm** signifie généralement diamètre nominal d'environ 4,8 mm et longueur 25 mm. La forme de tête, le pas, la matière et le type d'empreinte restent à vérifier.

## 6. Méthode de pose générale
1. Confirmer l'emplacement avec le responsable.
2. Vérifier l'absence de câbles électriques, conduites ou canalisations cachés avant de percer.
3. Choisir la fixation compatible avec le matériau et la charge.
4. Tracer les trous avec le support comme gabarit.
5. Percer au diamètre et à la profondeur prescrits.
6. Nettoyer le trou si la notice de l'ancrage l'exige.
7. Poser la cheville ou l'ancrage, puis serrer sans forcer au point d'endommager le support.
8. Vérifier la stabilité avant de monter la caméra.

## Sécurité
Ne perce jamais à l'aveugle. Utilise les équipements de protection adaptés (lunettes, chaussures, protection auditive si nécessaire). Pour les travaux en hauteur, utilise un moyen d'accès stable et conforme ; ne te penche pas depuis une échelle. Les fixations structurelles ou les supports lourds doivent être validés par une personne compétente.

## Exercice terrain
Demande le nom des trois fixations réellement utilisées sur le chantier. Note pour chacune : nom, diamètre, longueur, matériau de destination et outil/embout utilisé. Prends une photo seulement si l'entreprise l'autorise.
$lesson$, 2),

('videosurveillance-03-cables-connecteurs',
'Leçon 3 — Câbles, connecteurs et cheminement',
$lesson$
# Objectifs
Distinguer les câbles d'une installation analogique et IP, reconnaître les connecteurs et comprendre les règles de base du cheminement.

## 1. Câble Ethernet à paires torsadées
Les caméras IP utilisent généralement un câble cuivre à paires torsadées :
- **Cat 5e** : courant pour Ethernet jusqu'à 1 Gb/s dans les conditions prévues par la norme.
- **Cat 6** : meilleure marge de performance et meilleure gestion de certaines perturbations, selon la longueur et l'installation.
- **UTP** : câble non blindé.
- **FTP / F/UTP, STP et autres désignations** : familles de câbles blindés ; le blindage doit être choisi et mis en œuvre correctement.

Un câble réseau Ethernet cuivre standard a une longueur de canal maximale courante de **100 m** (typiquement 90 m de liaison permanente + cordons). Au-delà, il faut étudier une solution adaptée : switch intermédiaire, fibre optique ou autre équipement conforme.

## 2. Câble coaxial
Les systèmes analogiques emploient souvent du coaxial, par exemple RG59 ou une variante adaptée à la vidéo. Il transporte le signal vidéo et se termine fréquemment par un connecteur BNC. Vérifie toujours l'impédance, la qualité et la distance supportée par le matériel.

## 3. Câble combiné
Certains câbles de vidéosurveillance réunissent un coaxial vidéo et une paire d'alimentation dans une même gaine. Le coaxial transporte la vidéo ; les conducteurs d'alimentation transportent l'énergie selon la tension et le courant prévus. Respecte la polarité et la section prescrites.

## 4. Connecteurs à reconnaître
- **RJ45 / 8P8C** : fiche courante pour Ethernet cuivre.
- **BNC** : connecteur coaxial à verrouillage par rotation.
- **DC barrel jack** : connecteur d'alimentation cylindrique, souvent utilisé sur de petits équipements ; diamètre et polarité doivent correspondre.
- **Bornier (terminal block)** : connexion par vis ou ressort, selon l'appareil.
- **Presse-étoupe (cable gland)** : entrée de câble qui aide à maintenir l'étanchéité d'un boîtier.
- **Coupleur RJ45 / keystone jack / panneau de brassage** : éléments de terminaison et de distribution réseau.

## 5. Ordre des couleurs RJ45
Pour un cordon droit, les deux extrémités utilisent le même standard. Les deux standards de câblage les plus connus sont T568A et T568B.

**T568B, broches 1 à 8 :**
1. blanc-orange
2. orange
3. blanc-vert
4. bleu
5. blanc-bleu
6. vert
7. blanc-marron
8. marron

Ne mélange pas T568A et T568B aux deux extrémités d'un cordon droit. Le câblage doit être identique à la norme choisie et vérifié au testeur. Sur un chantier, suis le standard défini par l'équipe.

## 6. Bonnes pratiques de cheminement
- Évite les angles trop serrés, l'écrasement, les agrafes qui percent la gaine et les tractions excessives.
- Sépare les câbles de données des câbles d'énergie selon les règles électriques locales et les consignes du site.
- Utilise goulottes, conduits, colliers et chemins de câbles adaptés.
- Étiquette les deux extrémités de chaque câble.
- Protège les passages extérieurs contre l'eau, les UV, les rongeurs et les risques mécaniques.
- Prévois une boucle d'égouttement (*drip loop*) avant l'entrée d'un câble dans un équipement extérieur lorsque la conception le permet, afin que l'eau ne suive pas le câble vers le boîtier.
- N'obstrue pas les évacuations d'eau prévues par le fabricant.

## 7. PoE : alimentation par Ethernet
Le **PoE (Power over Ethernet)** permet à un équipement compatible de recevoir l'alimentation et les données par le câble Ethernet. La norme et la puissance disponibles doivent correspondre à la caméra. Vérifie :
- la compatibilité PoE de la caméra et du switch/injecteur ;
- la norme PoE prise en charge ;
- la puissance par port et le budget PoE total du switch ;
- la longueur et la qualité du câble ;
- la consommation au démarrage et avec chauffage/IR/PTZ si présent.

Un port Ethernet n'est pas automatiquement PoE. Ne branche pas un équipement sur une alimentation non conforme.

## Exercice terrain
Suis un câble depuis la caméra jusqu'à l'équipement central, avec l'autorisation de l'équipe. Note son type, sa catégorie, ses connecteurs et son étiquette. Demande à voir le résultat du testeur réseau.
$lesson$, 3),

('videosurveillance-04-choix-emplacement',
'Leçon 4 — Étude du site et choix de l’emplacement',
$lesson$
# Objectifs
Savoir pourquoi l'emplacement d'une caméra se prépare avant de percer ou de tirer les câbles.

## 1. Définir le besoin
Avant toute pose, demande :
- quelle zone doit être observée ;
- quel détail doit être identifiable (visage, entrée, plaque, mouvement général) ;
- si la surveillance est continue ou déclenchée par événement ;
- qui est autorisé à consulter les images ;
- quelles contraintes de confidentialité et de sécurité s'appliquent.

Une caméra ne doit pas être orientée vers des espaces privés ou des zones non autorisées. Le responsable du site doit valider les angles et les règles applicables.

## 2. Champ de vision (FOV)
Le champ de vision dépend notamment de la taille du capteur et de la focale de l'objectif. Une focale courte donne généralement un angle plus large ; une focale longue cadre une zone plus étroite et éloignée.

Ne choisis pas l'emplacement uniquement parce qu'il est facile à atteindre. Vérifie le résultat réel sur l'image en direct et ajuste l'angle.

## 3. Points à examiner
- contre-jour (fenêtre, soleil, projecteur) ;
- éclairage de nuit et portée réelle de l'infrarouge ;
- obstacles (branches, murs, enseignes, vitres) ;
- pluie, poussière, chaleur, humidité et vibrations ;
- hauteur, accessibilité et risque de vandalisme ;
- disponibilité d'une alimentation et d'un chemin de câble ;
- possibilité de maintenance future.

## 4. Indices de protection
L'indice **IP** (Ingress Protection) renseigne sur la protection contre l'intrusion de solides et d'eau selon un référentiel. Il ne signifie pas que toute installation est étanche dans toutes les conditions. Vérifie l'indice de la caméra, de la boîte, des presse-étoupes et des connecteurs une fois assemblés.

L'indice **IK** concerne la résistance aux impacts mécaniques. Vérifie la fiche du fabricant.

## 5. Plan d'implantation
Sur un plan simple, marque :
- le numéro et l'identifiant de chaque caméra ;
- le type de caméra ;
- son emplacement et son orientation ;
- le trajet prévu du câble ;
- le switch, le DVR/NVR et l'écran ;
- les zones interdites ou à masquer.

## Exercice terrain
Observe une zone et explique à ton tuteur pourquoi une caméra pourrait être placée à un endroit plutôt qu'à un autre. Ne décide jamais seul de filmer une zone : fais valider l'implantation.
$lesson$, 4),

('videosurveillance-05-installation-physique',
'Leçon 5 — Installation physique d’une caméra',
$lesson$
# Objectifs
Connaître la séquence professionnelle d'une pose, depuis la préparation jusqu'au contrôle mécanique.

## 1. Avant le travail
1. Obtenir l'autorisation et le plan d'implantation.
2. Identifier la caméra, le support, la boîte de jonction et les accessoires fournis.
3. Vérifier la compatibilité des vis, chevilles et du matériau.
4. Repérer les réseaux cachés avant tout perçage.
5. Préparer les outils et équipements de protection.
6. Mettre hors tension les circuits concernés selon la procédure du site. Les travaux électriques doivent être réalisés par une personne habilitée.

## 2. Pose générale
1. Présenter le support à l'emplacement validé.
2. Vérifier l'orientation et le niveau.
3. Marquer les points de perçage.
4. Percer avec le foret adapté au matériau et à la fixation.
5. Poser les chevilles ou ancrages conformément à leur notice.
6. Fixer le support et contrôler sa stabilité.
7. Faire passer le câble par le chemin prévu, sans l'écraser.
8. Réaliser les raccordements compatibles et protéger les jonctions.
9. Installer la caméra sans forcer sur le filetage ni sur les connecteurs.
10. Régler provisoirement l'orientation, puis faire valider l'image.

## 3. Boîte de jonction
Une boîte de jonction peut protéger les connecteurs et les réserves de câble. Elle doit être adaptée à l'environnement et montée selon les recommandations du fabricant. Les entrées de câble doivent être protégées et l'étanchéité conservée. Ne perce pas une zone du boîtier qui n'est pas prévue pour cela.

## 4. Étanchéité et finitions
- Utilise les joints et presse-étoupes prévus.
- Oriente les entrées de câble comme indiqué dans la notice.
- Évite que l'eau s'écoule le long du câble vers le boîtier.
- Ne laisse pas de cuivre apparent ni de connecteur exposé à la pluie.
- Ne bloque pas les évents ou drains.
- Serre au couple prescrit lorsque le fabricant le spécifie.

## 5. Contrôle mécanique
Avant de quitter l'emplacement, vérifie : support stable, caméra correctement verrouillée, câble protégé, couvercles fermés, aucune pièce oubliée, orientation conforme et accès futur possible.

## Sécurité impérative
Ne travaille pas sur une installation électrique sous tension sans habilitation. Ne grimpe pas sur un support improvisé. Pour une façade, un toit ou une hauteur présentant un risque de chute, l'entreprise doit fournir la méthode et les équipements adaptés. Si tu n'es pas formé ou autorisé à une opération, observe et demande au technicien responsable.

## Exercice terrain
Rédige une fiche de pose d'une caméra observée : lieu, modèle, support, type de fixation, câble, hauteur approximative si autorisée, contrôles effectués et nom du responsable qui valide.
$lesson$, 5),

('videosurveillance-06-reseau-poe-nvr',
'Leçon 6 — Réseau IP, PoE, switch et NVR',
$lesson$
# Objectifs
Comprendre le rôle du réseau dans une installation IP et savoir décrire le raccordement d'une caméra à un enregistreur.

## 1. Switch réseau
Un switch relie les équipements d'un réseau local. Un switch PoE ajoute une alimentation électrique sur les ports compatibles. Vérifie le nombre de ports, le débit, le budget PoE, les fonctions VLAN et la compatibilité avec les caméras.

## 2. NVR et DVR
- **NVR (Network Video Recorder)** : reçoit et enregistre les flux des caméras IP sur le réseau.
- **DVR (Digital Video Recorder)** : reçoit les signaux de caméras analogiques compatibles, souvent via coaxial/BNC.
- Certains équipements hybrides acceptent plusieurs technologies : toujours consulter la fiche technique.

Un NVR peut posséder des ports PoE intégrés. Dans ce cas, les caméras peuvent être branchées directement sur ces ports, selon l'architecture du constructeur.

## 3. Adresse IP
Une caméra IP possède une adresse IP sur le réseau. Pour communiquer avec le NVR ou le poste de visualisation, les équipements doivent avoir une configuration réseau cohérente :
- adresse IP ;
- masque de sous-réseau ;
- passerelle par défaut si une communication hors du sous-réseau est nécessaire ;
- DNS si des noms de domaine sont utilisés.

**DHCP** attribue automatiquement une configuration IP. Une adresse statique ou une réservation DHCP peut être utilisée pour stabiliser l'adressage, selon la politique réseau. Évite les conflits d'adresses.

Exemple pédagogique uniquement :
- NVR : 192.168.10.10/24
- Caméra 1 : 192.168.10.101/24
- Caméra 2 : 192.168.10.102/24
- Poste de supervision : 192.168.10.20/24

Ces adresses sont des exemples privés ; utilise toujours le plan d'adressage fourni par l'administrateur du site.

## 4. Bande passante
Chaque caméra consomme de la bande passante selon la résolution, le nombre d'images par seconde, le codec, la complexité de la scène et le débit configuré. Le switch et le lien vers le NVR doivent supporter le débit cumulé des caméras, avec une marge.

## 5. Stockage
La durée d'enregistrement dépend du nombre de caméras, du débit moyen, du mode d'enregistrement et de la capacité du disque.

Estimation simplifiée en unités décimales :
**Stockage (Go) ≈ débit total (Mb/s) × 10,8 × nombre de jours.**

Exemple : 4 caméras à 4 Mb/s chacune = 16 Mb/s. Pour 7 jours : 16 × 10,8 × 7 ≈ 1 210 Go, avant marge et variations. La capacité réelle dépend du système de fichiers, du débit variable, de l'audio, des métadonnées et de la configuration. Confirme toujours avec l'outil de calcul du fabricant.

## 6. Sécurité réseau
- Change les mots de passe par défaut.
- Utilise des mots de passe uniques et robustes.
- Mets à jour les firmwares selon la procédure validée.
- Limite l'accès aux seules personnes autorisées.
- Sépare si possible les caméras du réseau bureautique au moyen de VLAN et de règles de filtrage conçues par l'administrateur.
- Évite d'exposer directement les caméras à Internet ; privilégie une solution d'accès distant sécurisée et approuvée.
- Désactive les services inutiles et documente les accès.

## Exercice terrain
Dessine le chemin : caméra → port PoE → uplink du switch → NVR → écran. Indique quelles adresses IP sont configurées, uniquement si ton responsable t'autorise à les consulter.
$lesson$, 6),

('videosurveillance-07-configuration-tests',
'Leçon 7 — Configuration, réglages et tests de réception',
$lesson$
# Objectifs
Comprendre les contrôles à réaliser après la pose et savoir reconnaître une installation qui n'est pas encore prête à être remise.

## 1. Mise en service
La mise sous tension et la configuration sont effectuées par le technicien autorisé. Vérifier :
- démarrage normal de la caméra et absence de voyant d'alerte anormal ;
- lien réseau actif et négociation correcte ;
- caméra détectée par le NVR ;
- adresse IP conforme au plan ;
- date, heure et fuseau horaire corrects ;
- firmware approuvé et paramètres de sécurité configurés.

## 2. Réglage de l'image
Contrôler :
- netteté et mise au point ;
- cadrage et orientation ;
- luminosité, contraste et exposition ;
- contre-jour / WDR si disponible ;
- image de nuit, infrarouge et reflets ;
- zones masquées et zones de détection ;
- absence d'obstacle dans le champ.

Un réglage acceptable en journée peut être mauvais la nuit. Tester les conditions réelles si le calendrier du chantier le permet.

## 3. Enregistrement
Vérifier :
- disque dur reconnu et état de santé correct ;
- enregistrement continu ou événementiel selon le cahier des charges ;
- lecture d'un extrait enregistré ;
- horodatage correct ;
- rétention prévue et capacité disponible ;
- alerte en cas de perte de caméra ou de disque, si prise en charge.

## 4. Test de bout en bout
Pour chaque caméra, confirmer :
1. image en direct ;
2. image enregistrée ;
3. lecture d'un extrait ;
4. affichage correct sur l'écran autorisé ;
5. accès utilisateur conforme aux permissions ;
6. comportement après redémarrage contrôlé, si le protocole le prévoit.

## 5. Procès-verbal de réception
Une fiche de réception peut comporter : identifiant caméra, emplacement, référence, adresse IP (document interne protégé), port switch, port NVR, état image jour/nuit, état enregistrement, résultat du test et réserves.

Ne publie pas les adresses IP, mots de passe, plans sensibles ou images du site sur des réseaux sociaux ou des espaces non autorisés.

## Exercice terrain
Observe un technicien tester une caméra. Note chaque vérification et demande pourquoi elle est nécessaire. Ne modifie pas les réglages d'un équipement en production sans autorisation.
$lesson$, 7),

('videosurveillance-08-maintenance-depannage',
'Leçon 8 — Maintenance préventive et dépannage',
$lesson$
# Objectifs
Apprendre à raisonner méthodiquement face à une caméra hors ligne, une image noire ou un enregistrement absent.

## 1. Méthode de diagnostic
1. Décrire le symptôme précisément.
2. Vérifier si le problème touche une seule caméra ou plusieurs.
3. Consulter les voyants et messages d'état sans débrancher au hasard.
4. Vérifier le chemin physique et les connexions avec l'accord du responsable.
5. Contrôler l'alimentation et le PoE dans les limites de ses compétences.
6. Tester le câble avec l'outil approprié.
7. Vérifier réseau, adresse IP et accessibilité selon la procédure.
8. Examiner la configuration NVR/DVR et l'état du stockage.
9. Corriger uniquement après validation.
10. Refaire les tests et consigner le résultat.

## 2. Symptômes fréquents

| Symptôme | Causes possibles à examiner |
|---|---|
| Caméra hors ligne | câble, port switch, PoE, alimentation, IP, panne caméra |
| Image noire | alimentation, signal, connecteur, configuration, capteur |
| Image floue | mise au point, objectif sale, condensation, mauvais réglage |
| Image nocturne blanche | réflexion IR sur mur, vitre ou dôme sale |
| Image qui se fige | réseau saturé, câble défectueux, alimentation instable |
| Pas d'enregistrement | calendrier, disque plein/défectueux, configuration NVR |
| Heure incorrecte | fuseau, NTP, heure caméra ou enregistreur |
| Eau dans le boîtier | presse-étoupe, joint, orientation ou montage incorrect |

Ces causes sont des pistes, pas un diagnostic certain. Il faut tester avant de remplacer du matériel.

## 3. Maintenance préventive
Selon le calendrier de l'entreprise :
- inspecter les supports et fixations ;
- vérifier l'état des câbles et boîtes ;
- nettoyer les optiques avec un produit et un chiffon adaptés ;
- rechercher humidité, corrosion, poussière et présence d'insectes ;
- vérifier l'image de jour et de nuit ;
- contrôler l'état des disques et les alertes ;
- vérifier la date/heure, la rétention et les comptes ;
- vérifier les sauvegardes de configuration selon la politique du site ;
- documenter chaque intervention.

Ne pulvérise pas de produit directement sur l'objectif. Ne démonte pas un boîtier étanche sans procédure de remontage.

## 4. Rapport d'incident
Un bon rapport répond à ces questions :
- Quand le problème a-t-il été constaté ?
- Quel équipement est concerné ?
- Quel symptôme est observé ?
- Quelles vérifications ont été faites ?
- Quel résultat a été obtenu ?
- Quelle action a été autorisée ?
- Le service est-il rétabli ?
- Qui a validé la remise en service ?

## Exercice terrain
Choisis un incident déjà résolu et reconstitue le diagnostic avec ton tuteur. Sépare toujours les faits observés des hypothèses.
$lesson$, 8),

('videosurveillance-09-documentation-vocabulaire',
'Leçon 9 — Documentation professionnelle, sécurité et vocabulaire',
$lesson$
# Objectifs
Adopter les habitudes d'un technicien fiable : préparer, identifier, protéger, vérifier et rendre compte.

## 1. Documents utiles
- plan d'implantation des caméras ;
- schéma de câblage et de raccordement ;
- tableau d'identification des câbles ;
- inventaire des caméras et équipements ;
- plan d'adressage IP conservé dans un espace sécurisé ;
- fiche de pose et fiche de test ;
- compte rendu de maintenance ;
- procédure d'accès et de gestion des utilisateurs.

Les mots de passe ne doivent jamais figurer dans un carnet laissé sur le chantier ou dans un document public.

## 2. Vocabulaire complémentaire
| Français | Anglais |
|---|---|
| Goulotte | Cable trunking |
| Conduit | Conduit |
| Chemin de câbles | Cable tray |
| Collier de serrage | Cable tie |
| Boîte de jonction | Junction box |
| Presse-étoupe | Cable gland |
| Perceuse | Drill |
| Foret | Drill bit |
| Cheville | Wall plug / anchor |
| Rondelle | Washer |
| Écrou | Nut |
| Boulon | Bolt |
| Tournevis | Screwdriver |
| Pince à sertir | Crimping tool |
| Testeur de câble | Cable tester |
| Onduleur | UPS |
| Disque dur | Hard drive |
| Enregistrement | Recording |
| Détection de mouvement | Motion detection |
| Perte de liaison | Link loss |

## 3. Protection des personnes et des données
Les images de vidéosurveillance peuvent être des données personnelles. La finalité, les zones filmées, l'information des personnes, la durée de conservation, les accès et les éventuelles transmissions doivent respecter les règles applicables au lieu d'installation et les instructions de l'organisation.

Principes essentiels :
- ne filmer que les zones autorisées et nécessaires ;
- respecter la vie privée et les espaces privés ;
- limiter les accès aux personnes habilitées ;
- ne pas copier ou partager des images sans autorisation ;
- protéger les enregistreurs et les comptes ;
- signaler toute perte, fuite ou accès suspect.

## 4. Carnet de chantier — modèle de note
**Date / heure :**
**Site / zone :**
**Tâche observée ou réalisée :**
**Matériel :**
**Nom des vis et chevilles :**
**Type de câble :**
**Connecteurs :**
**Outils utilisés :**
**Étapes suivies :**
**Difficulté rencontrée :**
**Solution expliquée par le technicien :**
**Contrôle final :**
**Point à apprendre :**
**Nom du responsable qui a validé :**

## 5. Attitude professionnelle
- Demande avant de toucher, débrancher, réinitialiser ou modifier.
- Étiquette les câbles proprement.
- Garde les vis et petites pièces dans un récipient adapté.
- Laisse la zone propre.
- Signale immédiatement un câble endommagé ou une fixation instable.
- N'invente jamais un résultat de test.
- Note ce que tu as réellement fait et ce que tu as seulement observé.

## Évaluation finale — 20 questions de révision
Réponds sur papier sans consulter les leçons, puis vérifie avec ton tuteur.

1. Que signifie CCTV ?
2. Quelle différence essentielle existe entre une caméra IP et une caméra analogique ?
3. Quel appareil reçoit habituellement les flux des caméras IP ?
4. Quel appareil reçoit habituellement les signaux de caméras analogiques ?
5. Quel connecteur utilise couramment un câble Ethernet ?
6. Quel connecteur rencontre-t-on souvent sur un coaxial vidéo ?
7. Que signifie PoE ?
8. Pourquoi faut-il vérifier le budget PoE d'un switch ?
9. Quelle est la longueur maximale courante d'un canal Ethernet cuivre standard ?
10. À quoi sert une cheville ?
11. Quelle différence fais-tu entre une vis à bois et une vis machine ?
12. À quoi sert une rondelle plate ?
13. Pourquoi le matériau du mur influence-t-il le choix de la fixation ?
14. Pourquoi faut-il repérer les câbles cachés avant de percer ?
15. Que signifie NVR ?
16. Pourquoi l'adresse IP doit-elle être cohérente avec le plan réseau ?
17. Cite deux causes possibles d'une caméra hors ligne.
18. Pourquoi faut-il tester l'enregistrement et pas seulement l'image en direct ?
19. Cite deux contrôles de maintenance préventive.
20. Pourquoi les images et les identifiants d'accès doivent-ils rester protégés ?

**Travail pratique de validation :** avec ton tuteur, identifier une caméra, nommer ses fixations, suivre son câble, identifier l'équipement auquel elle aboutit et décrire le test de fonctionnement. Ne réalise les manipulations que si elles te sont confiées et autorisées.

## Sources techniques à consulter
Pour les travaux réels, la notice du fabricant et les normes applicables priment toujours sur ce cours. Références utiles : documentation officielle des fabricants de caméras/NVR, normes Ethernet IEEE 802.3 (dont PoE), standards de câblage TIA-568, documentation des fabricants d'ancrages et règles locales de sécurité électrique et de travail en hauteur.
$lesson$, 9)

) AS lesson(slug, title, content_md, position)
ON CONFLICT (slug) DO UPDATE SET
  module_id = EXCLUDED.module_id,
  title = EXCLUDED.title,
  content_md = EXCLUDED.content_md,
  position = EXCLUDED.position,
  is_published = TRUE;

COMMIT;
