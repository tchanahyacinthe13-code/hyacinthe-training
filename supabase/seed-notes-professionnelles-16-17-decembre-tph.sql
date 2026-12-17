-- HYACINTHE TPH TRAINING — IMPORT GROUPÉ DES NOTES PROFESSIONNELLES
-- À exécuter dans Supabase > SQL Editor, après supabase/ditic-schema.sql.
-- Regroupe l'étude de la baie, câblage/coaxial/Ethernet, DVR/NVR,
-- diagnostic et multiconstructeurs, caisse/imprimante/scanner,
-- lecteur intégré à un All-in-One, pointeuse ZKTeco et lecteur code-barres.
-- Les contenus sont servis via l'espace D.I.T.I.C. et ses politiques RLS.
-- Vérifier que seul le compte de Hyacinthe figure dans public.ditic_access.
-- Réexécutable : les modules et leçons utilisent des slugs avec ON CONFLICT.
BEGIN;


-- ============================================================
-- SOURCE : supabase/seed-etude-cas-baie-technique-tph.sql
-- ============================================================

-- Étude de cas TPH. À exécuter dans Supabase SQL Editor après ditic-schema.sql.
-- Les contenus sont servis dans l'espace D.I.T.I.C. protégé par RLS.
BEGIN;
INSERT INTO public.ditic_modules (slug,title,description,position,is_published)
VALUES ('etude-cas-baie-technique-tph','Étude de cas TPH — Analyse d’une baie technique','Observation de terrain : réseau, vidéo/coaxial, alimentation, câblage, diagnostic et sécurité.',(SELECT COALESCE(MAX(position),0)+1 FROM public.ditic_modules),TRUE)
ON CONFLICT (slug) DO UPDATE SET title=EXCLUDED.title,description=EXCLUDED.description,is_published=TRUE;
INSERT INTO public.ditic_lessons (module_id,slug,title,content_md,position,is_published)
SELECT m.id,'etude-cas-baie-technique-tph-2026','Lire une baie technique : réseau, vidéo et alimentation',
$lesson$
# Étude de cas professionnelle TPH
## Lire une baie technique : réseau, vidéo et alimentation

**Contexte :** deux photographies prises dans un environnement professionnel. **Objectif :** identifier les équipements, comprendre leurs fonctions et leurs relations, suivre les liaisons, repérer les risques et préparer une intervention documentée.

> **Méthode :** une photo montre des indices, pas toujours la fonction complète d’un appareil. Séparer les faits visibles, les hypothèses et les points à confirmer.

## 1. Observations photographiques

**Photo 1 — Coffret métallique fermé.** On distingue un coffret métallique clair, une fermeture, un avertissement de risque de choc électrique demandant de ne pas ouvrir le couvercle, et des câbles à proximité. Le coffret peut être un équipement de distribution ou de commande électrique, mais sa fonction exacte n’est pas identifiable sur la photo. Relever uniquement de l’extérieur la marque, le modèle, la plaque signalétique, les étiquettes et voyants. Demander sa fonction à l’encadreur. **Ne pas ouvrir, déverrouiller, toucher les conducteurs ni effectuer de mesure.**

**Photo 2 — Rack technique.** On distingue une structure de type rack, plusieurs appareils, des faisceaux de câbles, un appareil marqué D-Link, des cordons bleus qui semblent être des câbles Ethernet, des connecteurs coaxiaux, des voyants, une multiprise et un appareil portant l’inscription « AUTOMATIC VOLTAGE REGULATOR ».

| Élément visible | Identification | Certitude |
|---|---|---|
| D-Link avec ports RJ45 | Très probablement un switch Ethernet | Probable ; modèle à relever |
| Cordons bleus | Probables cordons Ethernet | Connecteurs à confirmer |
| Connecteurs coaxiaux | Interfaces de signaux RF/vidéo possibles | Fonction de l’appareil inconnue |
| Appareil avec voyants verts | Équipement alimenté/en fonctionnement | Fonction inconnue |
| Inscription AUTOMATIC VOLTAGE REGULATOR | Régulateur automatique de tension | Inscription visible |
| Multiprise | Distribution de prises secteur | Charge/protection à vérifier |
| Faisceaux noirs étiquetés | Liaisons diverses | Type et destination à tracer |

La photo ne confirme ni topologie, ni ports utilisés, ni adresses IP, ni VLAN, ni connexions exactes.

## 2. Les familles de câbles

**Ethernet/RJ45 :** technologie de réseau local. Le câble cuivre à paires torsadées et connecteurs 8P8C couramment appelés RJ45 transporte des données entre PC, switch, routeur, caméra IP, enregistreur réseau et point d’accès. Exemple : un PC est relié au switch, qui transmet les trames selon les adresses MAC et sa configuration. Une prise RJ45 ne prouve pas à elle seule l’usage Ethernet : vérifier l’équipement distant.

**Coaxial :** conducteur central, isolant diélectrique, blindage métallique et gaine. Il transporte des signaux haute fréquence. Usages possibles : télévision, antenne, distribution RF ou vidéo analogique. La fonction réelle dépend de l’appareil et des marquages des ports. Ce n’est pas de l’Ethernet : ne pas improviser de raccordement entre les deux.

**Alimentation :** les cordons secteur alimentent les appareils. Ils ne sont pas des câbles de données. Respecter charge admissible, terre, protections et consignes du site.

## 3. Équipements à comprendre

**Switch Ethernet :** relie plusieurs équipements d’un LAN, apprend les adresses MAC sources et transmet les trames vers les ports appropriés. Selon le modèle : VLAN, PoE, agrégation de liens, supervision. Exemple pédagogique : postes + imprimante + caméra IP → switch → routeur. Ce n’est pas le schéma confirmé de la baie. Relever marque, modèle, ports, voyants et étiquettes. Ne jamais débrancher un cordon actif sans autorisation.

**Appareil coaxial/vidéo :** les connecteurs suggèrent un traitement ou une distribution de signaux coaxiaux, mais il pourrait s’agir d’un répartiteur, amplificateur, équipement vidéo ou autre. Relever marque, modèle, inscriptions IN/OUT/RF/VIDEO et nombre de ports. Ne pas l’appeler DVR sans preuve.

**Régulateur AVR :** corrige certaines variations de tension pour fournir une tension plus stable dans les limites du constructeur. Il ne fournit généralement pas d’énergie de secours en cas de coupure.

**Onduleur UPS :** possède une réserve d’énergie, généralement une batterie, qui maintient temporairement l’alimentation. Régulateur et UPS ne sont pas interchangeables. Sur la photo, l’inscription AVR est visible ; puissance et appareils alimentés restent à vérifier.

**Multiprise :** distribue l’alimentation secteur. Elle n’est pas automatiquement un parafoudre ou un UPS. Vérifier courant maximal, terre et état. Éviter cascade et surcharge.

## 4. Exemple d’architecture — schéma pédagogique non confirmé

- Réseau : PC/caméras IP → switch Ethernet → routeur/réseau central.
- Vidéo coaxiale : caméra analogique ou source RF → coaxial → enregistreur ou distribution compatible → écran.
- Alimentation : circuit autorisé → protection adaptée → régulateur ou UPS selon besoin → appareils compatibles.

Une caméra IP utilise généralement Ethernet et parfois PoE. Une caméra analogique coaxiale utilise une liaison vidéo coaxiale et peut nécessiter une alimentation séparée. Identifier caméra et enregistreur avant de décrire le système.

## 5. Méthode pour cartographier la baie

1. Observer sans toucher et noter l’emplacement des appareils.
2. Relever fabricant, modèle, référence, tension, puissance, ports et avertissements.
3. Classer les équipements : réseau, vidéo/RF, alimentation, informatique, audio ou inconnu.
4. Identifier câbles, connecteurs, étiquettes et destinations confirmées.
5. Tracer uniquement les liaisons vérifiées avec l’encadreur ou la documentation.
6. Noter les voyants et l’heure : un voyant ne prouve pas à lui seul le bon fonctionnement du service.
7. Consulter fiches constructeur, plan de câblage, inventaire et plan IP.
8. Faire valider le relevé avant toute modification.

### Inventaire à compléter

| ID | Équipement | Marque/modèle | Fonction confirmée | Interfaces | Alimentation | Destination |
|---|---|---|---|---|---|---|
| EQ-01 | Switch présumé | D-Link / à relever | À confirmer | Ethernet à relever | À relever | À tracer |
| EQ-02 | Appareil coaxial | À relever | À confirmer | Coaxial IN/OUT à relever | À relever | À tracer |
| EQ-03 | Régulateur | À relever | Régulation (inscription visible) | À vérifier | Secteur | À relever |
| EQ-04 | Coffret fermé | À relever | Inconnue | Non observables | Non observables | À demander |

## 6. Diagnostic raisonné : exemples concrets

**A — Un PC n’accède plus au réseau :** demander si un ou plusieurs postes sont touchés ; observer voyants de lien sans débrancher ; vérifier câble et étiquette ; avec autorisation, contrôler configuration IP et tester la passerelle ; documenter et escalader si le switch ou le câblage permanent est concerné.

**B — Une image vidéo disparaît :** déterminer si le système est IP ou coaxial ; vérifier écran, source, enregistreur et messages d’état ; faire vérifier chemin du signal et alimentation ; ne pas déplacer une connexion active sans autorisation.

**C — Le régulateur signale une anomalie :** noter voyant/code et heure ; relever la référence et consulter la notice ; prévenir l’encadreur ; ne pas ouvrir, mesurer à l’intérieur ou changer les charges au hasard.

## 7. Câblage et sécurité

Étiqueter les deux extrémités ; utiliser une convention cohérente baie/panneau/port/destination ; séparer autant que possible chemins données et secteur selon les règles applicables ; respecter rayons de courbure ; éviter écrasement, traction et serrage excessif ; garder les ventilations dégagées ; mettre à jour le plan après chaque changement autorisé.

Exemple d’étiquette illustrative : RACK-A / SW-01 / P08 → BUREAU-ACCUEIL / PC-01. Adapter à la convention réelle du site.

Ne jamais ouvrir le coffret portant l’avertissement sans habilitation et autorisation. Ne jamais travailler sur le secteur sous tension. Un voyant éteint ne prouve pas qu’un appareil est hors tension. Ne pas débrancher un câble actif sans procédure. Ne pas diffuser mots de passe, adresses IP publiques, numéros de série, plans sensibles ou données confidentielles.

## 8. Livrables attendus d’un administrateur

- Inventaire des équipements et références.
- Schéma logique des flux réseau et vidéo.
- Plan physique des ports et câbles vérifiés.
- Description de l’alimentation validée par la personne compétente.
- Liste des inconnues, journal d’observation daté et procédures de dépannage/escalade autorisées.

## 9. Exercices de terrain

À faire par observation ou avec accord de l’encadreur :
1. Relever la référence exacte du switch D-Link.
2. Compter ses ports et distinguer Ethernet des autres connecteurs.
3. Identifier l’appareil coaxial grâce à sa plaque.
4. Relever les caractéristiques externes du régulateur.
5. Repérer les câbles étiquetés et destinations confirmées.
6. Demander si le système vidéo est IP, coaxial ou hybride.
7. Demander si un UPS existe et quels appareils il protège.
8. Faire valider un schéma simple par l’encadreur.

## 10. Questions de vérification

1. Différence entre switch Ethernet et répartiteur coaxial ?
2. Pourquoi ne pas affirmer que l’appareil coaxial est un DVR sur la seule photo ?
3. Différence entre régulateur et UPS ?
4. Pourquoi étiqueter les deux extrémités d’un câble ?
5. Pourquoi un voyant vert ne prouve-t-il pas que le service fonctionne ?
6. Quelles informations relever avant de modifier un branchement ?
7. Pourquoi ne pas ouvrir le coffret avertissant d’un risque électrique ?

**Critère de réussite :** expliquer les fonctions identifiées, distinguer faits et hypothèses, représenter uniquement les liaisons confirmées et présenter les risques avant de proposer une intervention.

> La théorie m’apprend à comprendre les équipements. Le terrain m’apprend à les installer. L’expérience m’apprend à les administrer.

## 11. Vidéosurveillance : DVR et NVR

**DVR — Digital Video Recorder :** enregistreur généralement associé aux caméras analogiques ou HD analogiques. Les signaux vidéo arrivent souvent par coaxial et connecteurs BNC. Le DVR traite/numérise les signaux et enregistre les images sur un disque dur.

**NVR — Network Video Recorder :** enregistreur réseau destiné aux caméras IP. Les caméras encodent généralement la vidéo et transmettent des flux IP sur Ethernet. Le NVR reçoit et enregistre ces flux. Les caméras peuvent passer par un switch Ethernet ; certains NVR possèdent des ports PoE intégrés.

| Critère | DVR | NVR |
|---|---|---|
| Caméras habituelles | Analogiques / HD analogiques | IP |
| Transport vidéo | Coaxial le plus souvent | Réseau IP / Ethernet |
| Traitement vidéo | Généralement dans le DVR | Généralement dans la caméra |
| Réseau | Peut permettre administration et accès distant | Sert à recevoir les flux IP |
| Alimentation caméra | Souvent séparée | Peut être PoE si compatible |

**XVR / hybride :** certains enregistreurs acceptent plusieurs formats analogiques et parfois des caméras IP. La compatibilité dépend du modèle. Des connecteurs BNC seuls ne prouvent pas qu'un appareil est un DVR : il peut être un répartiteur, amplificateur ou autre équipement RF/vidéo.

### Schémas pédagogiques non confirmés pour la baie photographiée

- DVR : caméra analogique → coaxial/BNC → DVR → disque dur/écran.
- NVR : caméra IP → Ethernet → switch → réseau IP → NVR → disque dur/écran.
- NVR PoE : caméra IP compatible → port PoE du NVR → enregistrement.

### Identifier un enregistreur sur le terrain

Relever sans débrancher : marque, modèle, plaque signalétique, mentions DVR/NVR/XVR, nombre de BNC, ports Ethernet, mentions PoE, nombre de canaux et formats pris en charge. Vérifier la documentation constructeur et le type réel des caméras raccordées.

### Dépannage : absence d'image

1. Identifier si la caméra est analogique ou IP.
2. Lire les messages d'état du moniteur et de l'enregistreur.
3. Pour une caméra IP, faire vérifier avec autorisation la connectivité, l'adressage IP, l'alimentation PoE éventuelle et la compatibilité du flux.
4. Pour une caméra coaxiale, faire vérifier le chemin du signal, les connecteurs et l'alimentation par la personne compétente.
5. Documenter les constats ; ne pas débrancher une liaison active sans autorisation.

## 12. Administration réseau multiconstructeur

Une entreprise peut choisir Cisco, Huawei, Juniper, MikroTik, HPE Aruba, Ubiquiti ou D-Link selon son budget, ses besoins, les fonctionnalités, le support, les licences, les compétences disponibles et la compatibilité avec son installation existante. Cisco peut coûter cher dans certaines gammes, mais le prix n'est pas l'unique facteur. Aucun constructeur n'est automatiquement le plus simple dans toutes les situations.

Exemples de systèmes selon les gammes :
- Cisco : IOS / IOS XE.
- Huawei : VRP.
- Juniper : Junos OS.
- MikroTik : RouterOS.
- HPE Aruba : AOS-CX sur les gammes concernées.
- Ubiquiti : UniFi et logiciels associés selon le produit.
- D-Link : interfaces et systèmes variables selon le modèle.

**Principe essentiel :** les concepts réseau sont largement communs, mais les commandes, interfaces, licences et fonctions disponibles varient selon le constructeur, le modèle et la version logicielle. Un VLAN, une adresse IP ou une route ont le même objectif réseau, mais leur configuration peut employer une syntaxe différente. Certains protocoles sont normalisés et interopérables ; d'autres fonctions peuvent être propriétaires ou implémentées différemment.

Exemples de notions transférables : Ethernet, IPv4/IPv6, VLAN 802.1Q, DHCP, DNS, OSPF, BGP et STP (selon prise en charge). EIGRP est historiquement associé à Cisco, même si son statut et son support dépendent des versions et contextes.

**Méthode d'adaptation à un nouvel équipement :**
1. Identifier fabricant, modèle et version logicielle.
2. Lire la documentation officielle correspondant exactement au modèle.
3. Identifier le mode d'administration : CLI, interface web ou contrôleur.
4. Repérer les concepts : interfaces, VLAN, adresses, routes, sécurité et sauvegarde.
5. Préparer le changement, vérifier les impacts et obtenir l'autorisation.
6. Appliquer une modification limitée et contrôlée.
7. Vérifier le résultat et documenter la configuration.
8. Prévoir une procédure de retour arrière.

## 13. Connexion console et diagnostic d'une liaison — notes techniques antérieures

### Paramètres console série courants
Un réglage fréquemment rencontré sur des équipements réseau est : **9600 bauds, 8 bits de données, aucune parité, 1 bit d'arrêt (8-N-1), aucun contrôle de flux**. Ce réglage n'est pas universel : vérifier la documentation du modèle. Sélectionner le bon port et le bon adaptateur. Ne jamais forcer un connecteur incompatible.

### Diagnostic méthodique d'une liaison
1. Décrire précisément le symptôme et son périmètre.
2. Contrôler visuellement l'alimentation, les ports et les voyants.
3. Avec autorisation, tester avec un câble connu comme fonctionnel.
4. Vérifier catégorie, longueur et cheminement du câble.
5. Examiner les erreurs d'interface et la négociation vitesse/duplex si l'accès est autorisé.
6. Tester chaque segment de manière contrôlée.
7. Documenter les résultats et remplacer ou faire réparer le segment défectueux selon la procédure.

## 14. Banque de QCM — DVR, NVR et vidéosurveillance

Les questions suivantes sont archivées avec leur corrigé explicatif. Elles constituent le QCM de révision de cette leçon.

**Q1. Quel équipement reçoit généralement les signaux vidéo de caméras analogiques coaxiales ?**
- A. NVR
- B. DVR
- C. Switch
**Réponse : B.** Le DVR reçoit généralement les signaux analogiques et les traite pour l'enregistrement.

**Q2. Quel type de caméra utilise généralement un NVR ?**
- A. Caméra IP
- B. Caméra analogique uniquement
- C. Caméra USB
**Réponse : A.** Le NVR reçoit les flux vidéo transmis sur un réseau IP.

**Q3. Quel équipement peut relier plusieurs caméras IP au NVR ?**
- A. Switch Ethernet
- B. Régulateur AVR
- C. Multiprise
**Réponse : A.** Le switch assure la connectivité réseau entre caméras et NVR.

**Q4. Que désigne généralement XVR ?**
- A. Un routeur vidéo
- B. Un enregistreur prenant en charge plusieurs formats vidéo
- C. Un câble coaxial
**Réponse : B.** Les capacités exactes dépendent du modèle.

**Q5. Que permet le PoE ?**
- A. Transporter données et alimentation électrique sur un câble Ethernet compatible
- B. Convertir automatiquement le coaxial en fibre
- C. Remplacer un disque dur
**Réponse : A.** Le PoE alimente les appareils compatibles via Ethernet.

## 15. Banque de QCM — baie technique, câblage et sécurité

**Q1. Quelle différence existe entre un switch Ethernet et un répartiteur coaxial ?**
- A. Ils ont toujours la même fonction.
- B. Le switch transmet des trames Ethernet ; le répartiteur divise un signal coaxial compatible.
- C. Le répartiteur attribue des adresses IP.
**Réponse : B.** Ce sont des équipements de technologies et de fonctions différentes.

**Q2. Pourquoi ne peut-on pas affirmer que l'appareil coaxial photographié est un DVR ?**
- A. Parce que tous les DVR sont sans connecteur.
- B. Parce que la photo ne suffit pas à identifier le modèle et la fonction.
- C. Parce qu'un DVR utilise uniquement le Wi-Fi.
**Réponse : B.** Il faut relever la référence et consulter la documentation.

**Q3. Quelle différence entre un régulateur et un UPS ?**
- A. Le régulateur stabilise la tension ; l'UPS fournit une alimentation de secours grâce à une réserve d'énergie.
- B. Ils sont toujours identiques.
- C. Le régulateur remplace le switch.
**Réponse : A.** Leurs fonctions ne sont pas interchangeables.

**Q4. Pourquoi étiqueter les deux extrémités d'un câble ?**
- A. Pour augmenter le débit.
- B. Pour identifier rapidement l'origine et la destination.
- C. Pour changer son type.
**Réponse : B.** L'étiquetage facilite maintenance et dépannage.

**Q5. Pourquoi un voyant vert ne prouve-t-il pas que le service fonctionne ?**
- A. Il peut indiquer seulement l'alimentation ou un état de lien, pas le bon fonctionnement de bout en bout.
- B. Un voyant vert signifie toujours une panne.
- C. Les voyants n'ont aucune signification.
**Réponse : A.** Il faut vérifier le service et les communications.

**Q6. Quelles informations relever avant de modifier un branchement ?**
- A. Uniquement la couleur du câble.
- B. L'équipement, les ports, les étiquettes, la destination, l'impact et l'autorisation.
- C. Rien, si le câble semble accessible.
**Réponse : B.** Toute modification doit être préparée et autorisée.

**Q7. Pourquoi ne pas ouvrir le coffret portant un avertissement électrique ?**
- A. Parce qu'il est probablement vide.
- B. En raison du risque électrique et des exigences d'habilitation et d'autorisation.
- C. Parce que les coffrets ne s'ouvrent jamais.
**Réponse : B.** Ne pas ouvrir ni intervenir sans compétence, habilitation et procédure adaptées.

## 16. Banque de QCM — notions multiconstructeurs

**Q1. Les connaissances IPv4 et VLAN apprises avec Cisco sont-elles utiles sur d'autres marques ?**
- A. Non, elles sont exclusivement Cisco.
- B. Oui, les concepts réseau sont largement transférables.
- C. Seulement sur les ordinateurs.
**Réponse : B.** Les concepts sont communs, même si les commandes changent.

**Q2. Pourquoi les commandes peuvent-elles changer d'un fabricant à l'autre ?**
- A. Chaque système possède sa propre interface et sa syntaxe.
- B. Les adresses IP changent de définition.
- C. Ethernet n'existe pas sur les autres marques.
**Réponse : A.** Le système d'exploitation et l'interface de gestion déterminent la syntaxe.

**Q3. Quel système est associé aux équipements MikroTik ?**
- A. RouterOS
- B. Junos
- C. IOS XE
**Réponse : A.** RouterOS est le système de MikroTik.

**Q4. Quel système est associé à Juniper ?**
- A. VRP
- B. Junos OS
- C. RouterOS
**Réponse : B.** Junos OS est le système d'exploitation réseau de Juniper.

**Q5. Quelle est la première démarche devant un switch d'une marque inconnue ?**
- A. Taper directement des commandes Cisco.
- B. Identifier modèle et version, puis consulter la documentation officielle.
- C. Réinitialiser l'appareil.
**Réponse : B.** Il faut identifier précisément l'équipement avant toute intervention.

## 17. Exercices de rappel — connexion console et diagnostic

Ces exercices sont conservés comme notes de révision ; aucun score historique n'est disponible.

1. Citer les paramètres série courants 9600, 8-N-1 et aucun contrôle de flux, puis préciser pourquoi il faut vérifier la documentation du modèle.
2. Décrire une démarche de diagnostic d'une liaison réseau en commençant par le symptôme.
3. Expliquer pourquoi tester avec un câble connu comme fonctionnel peut aider à isoler une panne.
4. Citer les informations à documenter avant de remplacer un segment.

## 18. Règle de conservation des évaluations TPH

Chaque nouveau QCM ajouté au carnet doit conserver : titre de la leçon, date si connue, questions, choix proposés, corrigé, explication pédagogique, résultat réellement obtenu et statut de progression. Ne jamais inventer un score ou prétendre qu'un QCM a été réussi si les réponses de l'apprenant ne sont pas disponibles.

Pour les archives anciennes, conserver uniquement les questions et résultats effectivement récupérés. Si le texte d'un ancien QCM n'est pas disponible, signaler qu'il manque plutôt que de le reconstituer comme s'il s'agissait de l'original.

**Règle de progression CCNA définie :** 25 questions par domaine, seuil de réussite de 85 % (au moins 22 bonnes réponses sur 25). La validation d'un QCM ne doit être enregistrée qu'après correction des réponses effectivement données.

$lesson$,
1,TRUE
FROM public.ditic_modules m
WHERE m.slug='etude-cas-baie-technique-tph'
ON CONFLICT (slug) DO UPDATE SET module_id=EXCLUDED.module_id,title=EXCLUDED.title,content_md=EXCLUDED.content_md,position=EXCLUDED.position,is_published=TRUE;


-- ============================================================
-- SOURCE : supabase/seed-caisse-imprimante-scanner.sql
-- ============================================================

-- Hyacinthe TPH Training — Cours privé : imprimante thermique et lecteur de codes-barres
-- À exécuter dans Supabase SQL Editor du projet déjà relié au site.
-- Ce script publie uniquement ce module et cette leçon dans l'espace D.I.T.I.C. autorisé.
-- Il ne modifie aucune page publique ni les autres modules.

BEGIN;

WITH module_row AS (
  INSERT INTO public.ditic_modules (slug, title, description, position, is_published)
  VALUES (
    'caisse-supermarche-pos-tph',
    'Équipements de caisse : imprimante thermique et lecteur de codes-barres',
    'Cours pratique consacré aux deux appareils essentiels de la caisse : impression du ticket client et lecture des codes produits.',
    (SELECT COALESCE(MAX(position), 0) + 1 FROM public.ditic_modules),
    TRUE
  )
  ON CONFLICT (slug) DO UPDATE
    SET title = EXCLUDED.title,
        description = EXCLUDED.description,
        is_published = TRUE
  RETURNING id
)
INSERT INTO public.ditic_lessons
  (module_id, slug, title, content_md, position, is_published)
SELECT
  id,
  'imprimante-thermique-et-lecteur-codes-barres',
  'Les deux appareils essentiels de la caisse',
  $lesson$
# Les deux appareils essentiels de la caisse de supermarché

## Objectif du cours
Savoir identifier, expliquer le fonctionnement, reconnaître les connexions et effectuer les premières vérifications sur :
1. l'imprimante thermique de tickets de caisse ;
2. le lecteur de codes-barres.

Ces deux appareils sont reliés au système de point de vente (POS), c'est-à-dire l'ordinateur et le logiciel qui gèrent la vente.

---

## 1. L'imprimante thermique de tickets

**Nom technique :** imprimante thermique de reçus (Thermal Receipt Printer).

### Rôle
Elle imprime le ticket remis au client après le paiement ou la validation de la vente. Le ticket peut présenter le nom du magasin, la date et l'heure, les articles, les quantités, les prix, les taxes éventuelles, le total et le mode de paiement.

**Vocabulaire important :** dans la conversation courante, on dit souvent « facture ». À la caisse, le papier remis au client est généralement un **ticket de caisse** ou un **reçu**. Une facture au sens comptable/fiscal peut obéir à des règles supplémentaires.

### Fonctionnement de l'impression thermique directe
La plupart des petites imprimantes de caisse utilisent du papier thermosensible :
1. Le logiciel POS prépare le contenu du ticket.
2. Le POS transmet les données à l'imprimante.
3. La carte électronique commande la tête thermique.
4. Des points chauffants de la tête activent le revêtement du papier.
5. Le moteur et les rouleaux font avancer le papier.
6. Le cutter automatique, s'il existe, coupe le ticket.

Cette technologie n'utilise généralement ni cartouche d'encre ni toner. Il faut employer le papier thermique adapté.

### Principaux composants
- **Tête thermique :** chauffe les points du papier pour former les caractères.
- **Rouleau de papier thermique :** support sur lequel le ticket est imprimé.
- **Moteur et rouleaux d'entraînement :** font avancer le papier.
- **Cutter :** coupe le ticket sur les modèles équipés.
- **Carte électronique :** pilote l'impression et les communications.
- **Capteurs :** peuvent détecter la présence du papier, le capot ouvert ou un bourrage.
- **Boîtier et capot :** protègent le mécanisme.

### Connexions possibles
- **USB :** liaison directe entre l'imprimante et le POS.
- **Ethernet RJ45 :** connexion au réseau local ; l'imprimante peut alors être partagée ou adressée sur le réseau.
- **RS-232 :** liaison série présente sur certains modèles.
- **Alimentation :** adaptateur ou bloc d'alimentation conforme au modèle.
- **Port tiroir-caisse :** sortie dédiée permettant à l'imprimante de commander l'ouverture du tiroir, si cette fonction est prévue.

Toutes les imprimantes ne possèdent pas toutes ces interfaces. Ne jamais brancher un connecteur uniquement parce qu'il semble avoir la bonne forme : vérifier l'étiquette, le symbole et la notice.

### Installation et configuration (principes)
1. Vérifier le modèle, l'alimentation et le type de papier.
2. Installer le rouleau dans le sens indiqué par le fabricant : la face thermosensible doit toucher la tête.
3. Relier l'imprimante au POS par l'interface prévue.
4. Installer le pilote ou sélectionner le périphérique dans le logiciel de caisse si nécessaire.
5. Vérifier le port, l'adresse IP ou les paramètres série selon l'interface.
6. Imprimer une page de test ou un ticket de test autorisé.
7. Vérifier la lisibilité, l'alignement et la coupe.

### Pannes courantes et premières vérifications
- **Aucun ticket :** alimentation, voyant d'erreur, câble, port, pilote, file d'impression et sélection de l'imprimante.
- **Ticket blanc :** vérifier le sens du rouleau thermique et le papier utilisé.
- **Impression pâle ou irrégulière :** papier inadapté, tête thermique encrassée ou usée ; suivre la méthode de nettoyage du fabricant.
- **Bourrage :** ouvrir le capot selon la notice et retirer le papier sans forcer.
- **Coupe incorrecte :** vérifier le mécanisme de coupe et faire intervenir un technicien si nécessaire.
- **Imprimante réseau introuvable :** contrôler le câble Ethernet, les voyants de liaison, l'adresse IP et la connectivité.

---

## 2. Le lecteur de codes-barres

**Nom technique :** lecteur ou scanner de codes-barres (Barcode Scanner).

### Rôle
Il lit le symbole imprimé sur l'emballage et transmet le code décodé au logiciel POS. Le logiciel recherche ensuite ce code dans le catalogue du magasin pour retrouver la fiche produit : désignation, prix, unité, promotion et autres informations.

**Point essentiel : le scanner ne connaît généralement pas le prix et ne reconnaît pas à lui seul le nom commercial du produit.** Il décode un identifiant. C'est le logiciel de caisse qui consulte le catalogue ou la base de données.

### Qu'est-ce qu'un code-barres ?
Un code-barres représente des données par des barres et des espaces. Dans le commerce de détail, on rencontre notamment les symboles EAN-13 (associés au GTIN-13 dans le système GS1), UPC et les codes 2D comme QR Code ou DataMatrix selon les produits et les usages.

Un GTIN-13 identifie un article commercial. Le prix n'est normalement pas encodé dans un EAN-13 ordinaire : il est associé à la référence dans le catalogue du magasin. Certains codes particuliers peuvent contenir des données supplémentaires, par exemple des informations variables sur des produits pesés, selon le système utilisé.

### Comment le scanner lit-il le code ?
1. Le produit est présenté devant la fenêtre de lecture ou sous le scanner fixe.
2. Un lecteur laser éclaire le symbole et analyse la lumière réfléchie, ou un lecteur imageur capture une image.
3. Le capteur transforme la lumière reçue en signal électrique/numérique.
4. Le décodeur interprète la largeur et l'organisation des barres et espaces, ou les modules du code 2D.
5. Le scanner vérifie la structure et, lorsque le format le prévoit, le chiffre de contrôle.
6. Il transmet la chaîne décodée au POS.
7. Le logiciel recherche cette référence dans son catalogue et affiche le produit et son prix.

### Deux grandes technologies
- **Scanner laser :** utilise un faisceau laser et un système optique pour lire principalement des codes linéaires 1D. Un lecteur laser classique ne lit pas les QR codes.
- **Scanner imageur (imager) :** utilise un capteur d'image et peut lire les codes 1D et 2D pris en charge, notamment certains QR Codes et DataMatrix.

### Formes courantes
- **Lecteur manuel filaire :** tenu par le caissier et relié par câble.
- **Lecteur sans fil :** communique avec une base ou un récepteur radio, souvent par technologie propriétaire ou Bluetooth.
- **Lecteur fixe/bi-optique :** installé dans le comptoir ; plusieurs fenêtres permettent de lire le produit sous différents angles.
- **Lecteur imageur 2D :** adapté aux codes 2D et à de nombreux codes 1D.

### Connexions et modes de transmission
- **USB HID (émulation clavier) :** le scanner envoie le code comme une suite de touches clavier ; le POS reçoit les caractères dans le champ actif.
- **USB série/COM virtuel :** le scanner apparaît comme un port de communication série, selon le pilote et le modèle.
- **RS-232 :** liaison série sur certains systèmes.
- **Bluetooth ou radio avec base :** liaison sans fil ; il faut vérifier l'appairage et la charge de la batterie.

Le mode de transmission doit correspondre à la configuration du logiciel de caisse. Un scanner peut lire correctement le code mais envoyer les caractères au mauvais champ si le curseur ou le paramétrage du POS est incorrect.

### Pannes courantes et premières vérifications
- **Aucune lecture :** nettoyer la fenêtre, vérifier l'alimentation, le câble, la batterie et la compatibilité du code.
- **Le scanner lit mais le produit est inconnu :** vérifier le code transmis et la présence de la référence dans le catalogue ; ce n'est pas nécessairement une panne du scanner.
- **Mauvais caractères ou caractères supplémentaires :** contrôler le mode USB/COM, la disposition clavier et les suffixes/préfixes configurés.
- **Déconnexions :** tester le câble ou le port, vérifier la base radio, l'appairage et la batterie.
- **Lecture difficile :** code endommagé, mal imprimé, courbé, trop brillant ou présenté hors de la zone de lecture.

---

## 3. Comment les deux appareils travaillent ensemble

1. Le scanner lit le code du produit.
2. Le POS reçoit le code.
3. Le logiciel recherche la référence dans le catalogue.
4. Le nom du produit et son prix sont ajoutés à la vente.
5. Le caissier répète l'opération pour les autres articles.
6. Le logiciel calcule le total.
7. Après validation de la vente et du paiement selon la procédure du magasin, le POS prépare les données du ticket.
8. L'imprimante thermique reçoit ces données et imprime le reçu.

**Chaîne simplifiée :**

Produit → Scanner → Code décodé → Logiciel POS/catalogue → Vente calculée → Imprimante thermique → Ticket client.

Le scanner intervient surtout au début de la saisie des articles ; l'imprimante intervient au moment de produire le ticket. Les deux sont des périphériques du système POS, mais ils ont des fonctions différentes.

---

## 4. Méthode de diagnostic du technicien

Toujours procéder méthodiquement :
1. Demander à l'utilisateur ce qui ne fonctionne pas et depuis quand.
2. Identifier précisément l'appareil et relever sa marque/modèle.
3. Vérifier l'alimentation et les voyants.
4. Examiner les câbles et les connecteurs sans forcer.
5. Vérifier la connexion au POS (USB, Ethernet, série ou radio).
6. Vérifier la reconnaissance par le système et le pilote si nécessaire.
7. Tester avec une procédure autorisée, sans effectuer de vente fictive dans la caisse de production.
8. Noter le symptôme, les tests réalisés et la solution.
9. Escalader au responsable ou au prestataire si la panne nécessite une intervention spécialisée.

Ne pas ouvrir un appareil sous tension. Ne pas modifier les paramètres de caisse ou de paiement sans autorisation. Les interventions doivent respecter les procédures du magasin et les notices du constructeur.

---

## 5. Résumé essentiel à mémoriser

| Appareil | Fonction principale | Ce qu'il reçoit | Ce qu'il produit |
|---|---|---|---|
| Lecteur de codes-barres | Lire le code du produit | Lumière réfléchie ou image du code | Identifiant décodé transmis au POS |
| Imprimante thermique | Imprimer le reçu | Données du ticket envoyées par le POS | Ticket papier |

**À retenir en une phrase :** le scanner identifie la référence du produit en lisant son code ; le logiciel POS retrouve son nom et son prix ; l'imprimante thermique imprime le ticket de la vente.

### Petit lexique
- **POS :** Point of Sale, système informatique de point de vente.
- **Scanner :** lecteur de codes-barres.
- **GTIN :** identifiant commercial d'un article dans le système GS1.
- **EAN-13 :** symbole de code-barres linéaire utilisé pour représenter un GTIN-13.
- **USB HID :** mode dans lequel un périphérique USB se comporte comme un clavier.
- **RS-232 :** norme de communication série.
- **Papier thermique :** papier dont le revêtement réagit à la chaleur.

### Auto-évaluation
1. Quel appareil lit le code imprimé sur le produit ?
2. Quel appareil imprime le ticket client ?
3. Le scanner connaît-il nécessairement le prix du produit ?
4. Quel composant chauffe le papier dans une imprimante thermique ?
5. Quelle différence existe entre un scanner laser et un scanner imageur ?
6. Cite deux interfaces possibles pour une imprimante de caisse.
7. Que faut-il vérifier si un code est lu mais que le POS affiche « produit inconnu » ?

$lesson$,
  1,
  TRUE
FROM module_row
ON CONFLICT (slug) DO UPDATE
  SET title = EXCLUDED.title,
      content_md = EXCLUDED.content_md,
      is_published = TRUE;


-- ============================================================
-- SOURCE : supabase/seed-lecteur-codes-barres-all-in-one.sql
-- ============================================================

-- Hyacinthe TPH Training — Leçon complémentaire : lecteur de codes-barres intégré à un All-in-One
-- À exécuter dans le SQL Editor du projet Supabase déjà relié au site.
-- Ajoute une leçon au module de caisse existant ; ne supprime et ne remplace aucune autre leçon.
-- La leçon reste privée via les politiques RLS D.I.T.I.C. déjà configurées.

BEGIN;

WITH module_row AS (
  INSERT INTO public.ditic_modules (slug, title, description, position, is_published)
  VALUES (
    'caisse-supermarche-pos-tph',
    'Équipements de caisse : imprimante thermique et lecteur de codes-barres',
    'Cours pratique consacré aux équipements essentiels du point de vente : lecture des codes produits, impression des tickets et configuration des périphériques.',
    (SELECT COALESCE(MAX(position), 0) + 1 FROM public.ditic_modules),
    TRUE
  )
  ON CONFLICT (slug) DO UPDATE
    SET title = EXCLUDED.title,
        description = EXCLUDED.description,
        is_published = TRUE
  RETURNING id
),
lesson_data AS (
  SELECT
    id AS module_id,
    'lecteur-codes-barres-all-in-one-configuration-tph'::TEXT AS slug,
    'Lecteur de codes-barres intégré à un All-in-One : identification, configuration et dépannage'::TEXT AS title,
    $lesson$
# Lecteur de codes-barres intégré à un All-in-One

## Objectifs professionnels

À la fin de cette leçon, tu dois pouvoir :
- identifier un lecteur de codes-barres intégré ou externe ;
- expliquer comment il communique avec un terminal All-in-One (tout-en-un) ;
- reconnaître les principaux modes de connexion ;
- effectuer un test simple sous Windows ;
- comprendre les réglages du logiciel de caisse (POS) ;
- appliquer une méthode de diagnostic sans modifier les paramètres sensibles sans autorisation.

## 1. Qu'est-ce qu'un lecteur de codes-barres ?

Un lecteur de codes-barres (Barcode Scanner) est un périphérique qui lit le symbole imprimé sur un produit et transmet le code décodé à un ordinateur ou à un système de point de vente.

Dans un magasin, le lecteur permet au caissier de saisir rapidement la référence d'un article sans taper manuellement son numéro.

**Exemple :** le caissier présente une bouteille devant le lecteur. Le lecteur décode le symbole et transmet une suite de chiffres ou de caractères. Le logiciel de caisse recherche cette référence dans le catalogue du magasin et affiche la désignation et le prix enregistrés.

**À retenir :** le lecteur décode une référence ; il ne connaît généralement pas le prix. C'est le logiciel POS et sa base de données qui associent la référence au produit et à son prix.

## 2. Qu'est-ce qu'un ordinateur All-in-One ?

All-in-One signifie « tout-en-un ». Il s'agit d'un ordinateur dont les principaux composants sont regroupés dans le boîtier de l'écran : écran, carte mère, processeur, mémoire, stockage et connectique.

Dans un environnement de caisse, un terminal All-in-One peut intégrer ou recevoir plusieurs périphériques :
- écran tactile ;
- lecteur de codes-barres intégré ou externe ;
- imprimante thermique ;
- tiroir-caisse ;
- terminal de paiement ;
- clavier, souris ou afficheur client ;
- connexion réseau Ethernet ou Wi-Fi.

**Attention :** tous les All-in-One ne possèdent pas un scanner intégré. Certains ont seulement un ordinateur et un écran ; le lecteur est alors un périphérique externe relié par USB, Bluetooth, RS-232 ou une interface propre au fabricant.

## 3. Lecteur intégré ou lecteur externe : faire la différence

### Lecteur intégré

Le lecteur est incorporé dans le terminal ou dans son socle. Une fenêtre de lecture est généralement visible sur la façade, le côté ou le comptoir du terminal. Le caissier présente le code du produit devant cette fenêtre.

Selon la conception du constructeur, le scanner peut être raccordé à l'intérieur du terminal par USB, liaison série ou une interface spécifique. Le branchement n'est donc pas toujours visible à l'extérieur.

### Lecteur externe

Le lecteur est un appareil indépendant. Il peut être :
- manuel filaire, souvent relié en USB ;
- fixe, posé sur le comptoir ;
- sans fil, relié à une base radio ou en Bluetooth.

Pour identifier le matériel, rechercher la marque, le modèle, l'étiquette, les symboles de connexion et la documentation constructeur. Ne jamais démonter le terminal pour chercher un câble interne sans autorisation et sans procédure technique.

## 4. Comment le lecteur décode-t-il le code ?

Le fonctionnement général suit cette chaîne :

1. Le produit est présenté dans la zone de lecture.
2. Le lecteur éclaire le code ou capture son image.
3. Le capteur reçoit la lumière réfléchie ou l'image.
4. Le décodeur interprète les barres et les espaces, ou les motifs d'un code 2D.
5. Le lecteur produit la donnée décodée.
6. Il transmet cette donnée au terminal All-in-One.
7. Le logiciel POS recherche la référence dans le catalogue.

### Deux technologies principales

**Lecteur laser :** utilise un faisceau laser et un système optique. Les lecteurs laser classiques lisent principalement les codes linéaires 1D ; ils ne lisent généralement pas les QR codes.

**Lecteur imageur (imager) :** capture une image avec un capteur. Selon le modèle et les symbologies activées, il peut lire des codes 1D et 2D, par exemple certains QR codes et DataMatrix.

### Codes rencontrés dans le commerce

- EAN-13 / GTIN-13 : très courant sur les produits de détail.
- UPC : courant dans certains marchés.
- QR Code et DataMatrix : codes 2D utilisés selon les produits et les applications.

Le type de code accepté dépend du lecteur et de sa configuration. Un lecteur 1D classique ne devient pas compatible 2D par un simple réglage logiciel.

## 5. Comment le lecteur communique-t-il avec l'All-in-One ?

Le mode de communication est essentiel : un lecteur peut décoder correctement un code mais ne pas transmettre les caractères au logiciel attendu.

### USB HID Keyboard (émulation clavier)

Le lecteur se comporte comme un clavier. Après lecture, il envoie les caractères dans le champ où se trouve le curseur. C'est un mode courant et souvent simple à mettre en œuvre.

### USB série / COM virtuel

Le lecteur apparaît comme un port de communication série virtuel. Le logiciel doit savoir utiliser ce port et, selon le modèle, les paramètres de communication adaptés.

### RS-232

C'est une liaison série présente sur certains équipements professionnels. Il faut respecter le brochage et les paramètres indiqués par le fabricant.

### Bluetooth ou liaison radio

Le lecteur communique sans câble avec le terminal, parfois par l'intermédiaire d'une base. Il faut vérifier l'appairage, la charge de la batterie et la liaison avec la base.

**Règle professionnelle :** le mode choisi sur le scanner doit correspondre au mode attendu par le logiciel POS. Ne change pas ce mode au hasard.

## 6. Configuration et test sous Windows

Cette procédure concerne surtout un lecteur USB externe configuré en mode clavier HID. Un scanner intégré ou propriétaire peut nécessiter une procédure différente.

### Étape 1 — Identifier le matériel

- Relever la marque et le modèle de l'All-in-One.
- Identifier si le lecteur est intégré ou externe.
- Relever la marque et la référence du scanner si elles sont accessibles.
- Consulter la notice du constructeur pour connaître les modes compatibles.

### Étape 2 — Vérifier la connexion

Pour un lecteur externe USB :
1. Vérifier l'état du câble et du connecteur.
2. Brancher le lecteur sur un port USB adapté.
3. Attendre la détection par Windows.
4. Observer les voyants ou le signal sonore si le modèle en possède.

Pour un lecteur intégré, ne pas ouvrir le terminal : vérifier d'abord son état depuis le logiciel, les outils constructeur ou le gestionnaire de périphériques, selon les possibilités autorisées.

### Étape 3 — Vérifier la reconnaissance par Windows

Ouvrir le Gestionnaire de périphériques :
1. Cliquer avec le bouton droit sur le menu Démarrer.
2. Sélectionner « Gestionnaire de périphériques ».
3. Observer les catégories pertinentes, notamment « Claviers », « Périphériques d'interface utilisateur (HID) » et, si le lecteur utilise un port série, « Ports (COM et LPT) ».
4. Rechercher un périphérique ajouté ou un avertissement.

Le nom affiché dépend du fabricant et du mode de communication. L'absence d'un nom explicite « Barcode Scanner » ne signifie pas forcément une panne : en mode HID, le lecteur peut être reconnu comme un périphérique clavier.

### Étape 4 — Faire un test dans le Bloc-notes

Pour un lecteur en mode USB HID Keyboard :
1. Ouvrir le Bloc-notes Windows.
2. Cliquer dans la zone de saisie.
3. Présenter un produit devant le scanner.
4. Vérifier si le numéro ou le texte du code apparaît.

Si le code s'affiche, cela confirme que le lecteur transmet des caractères au système dans ce contexte. Cela ne prouve pas encore que le logiciel de caisse est correctement configuré.

Si rien ne s'affiche, vérifier le mode de communication, le port, l'alimentation, le câble et la notice du modèle. Ce test Bloc-notes n'est pas adapté à tous les modes série ou aux lecteurs intégrés pilotés par un logiciel spécialisé.

## 7. Configuration du logiciel de caisse (POS)

Le POS signifie Point of Sale, ou système de point de vente. Il regroupe le terminal, les périphériques et le logiciel qui enregistre les ventes.

Selon le logiciel utilisé :
1. Ouvrir les paramètres avec le compte autorisé.
2. Rechercher « Périphériques », « Scanner », « Lecteur de codes-barres » ou « Barcode Scanner ».
3. Choisir le mode attendu : clavier HID, port COM, USB série ou autre mode pris en charge.
4. Si le mode COM est utilisé, sélectionner le port et les paramètres indiqués par la documentation.
5. Vérifier le champ de saisie utilisé par le logiciel.
6. Vérifier le préfixe ou le suffixe si le modèle et le logiciel les utilisent.
7. Enregistrer uniquement les changements autorisés.
8. Effectuer un test dans l'environnement de test ou selon la procédure du magasin.

### Le suffixe Enter

Certains scanners envoient automatiquement la touche Entrée après le code. Ce suffixe peut faire passer le logiciel à la ligne suivante ou valider la saisie. Il est utile dans certains logiciels, mais peut provoquer une validation non souhaitée dans d'autres. Il faut donc suivre la procédure du POS.

### Préfixe et suffixe

Un préfixe est un caractère ou une chaîne envoyée avant le code ; un suffixe est envoyé après. Ils peuvent aider le logiciel à reconnaître les données du scanner. Ne pas les modifier sans connaître les attentes du logiciel.

### Langue du clavier

En mode HID, la disposition clavier configurée sur Windows ou dans le scanner peut influencer certains caractères. Si les caractères transmis sont incorrects, vérifier la disposition clavier et les réglages du scanner selon le manuel.

### Codes de configuration du fabricant

Certains fabricants fournissent dans leur manuel des codes-barres spéciaux qui modifient le mode USB, les symbologies, le suffixe ou d'autres paramètres. Scanner uniquement les codes du manuel correspondant exactement à la marque et au modèle. Un code de configuration inadapté peut rendre le périphérique difficile à utiliser jusqu'à sa réinitialisation.

## 8. Diagnostic des pannes courantes

| Symptôme | Vérifications initiales |
|---|---|
| Aucun bip ni voyant | Alimentation, câble, batterie ou base radio selon le modèle |
| Le lecteur s'allume mais ne lit rien | Fenêtre propre, code lisible, distance et zone de lecture |
| Le code est lu mais rien ne s'affiche dans le Bloc-notes | Mode HID, connexion, pilote ou mode de transmission |
| Le code apparaît dans le Bloc-notes mais pas dans le POS | Champ actif, configuration du logiciel et mode attendu |
| Le produit est indiqué comme inconnu | Vérifier la référence et le catalogue ; le scanner peut fonctionner correctement |
| Caractères incorrects | Disposition clavier, préfixe/suffixe et configuration du modèle |
| Déconnexions répétées | Câble, port USB, base radio, appairage ou batterie |
| Les QR codes ne sont pas lus | Vérifier si le lecteur est un imageur 2D et si la symbologie est prise en charge et activée |

**Ne conclus pas trop vite que le scanner est défectueux.** Il faut distinguer une panne matérielle, un problème de communication et une référence absente du catalogue du magasin.

## 9. Méthode d'intervention professionnelle

Pour une intervention sur le terrain :

1. Écouter le problème décrit par le caissier.
2. Identifier le terminal, le scanner et leurs références.
3. Vérifier visuellement les connexions et l'alimentation.
4. Observer les voyants et les messages d'erreur.
5. Tester la lecture selon la procédure autorisée.
6. Si le mode HID est confirmé, faire un test dans le Bloc-notes.
7. Vérifier ensuite le logiciel POS et le catalogue, avec les droits nécessaires.
8. Noter le symptôme, les tests, le résultat et la solution.
9. Informer le responsable et escalader si l'intervention dépasse ton autorisation.

**Sécurité et responsabilité :** ne démonte pas le terminal, ne modifie pas les paramètres de vente ou de paiement sans autorisation et n'effectue pas de vente fictive dans la caisse de production. Respecte les procédures du magasin et les notices du fabricant.

## 10. Résumé à mémoriser

- Le scanner lit et décode le code du produit.
- Le terminal All-in-One reçoit les données.
- Le logiciel POS recherche la référence dans son catalogue.
- Le catalogue fournit la désignation et le prix enregistrés.
- L'imprimante thermique produit le ticket après la validation de la vente.
- USB HID Keyboard est un mode courant qui simule un clavier, mais il n'est pas le seul mode possible.
- Le test dans le Bloc-notes vérifie la transmission en mode clavier, pas l'ensemble du système de caisse.

**Chaîne de fonctionnement :**

Produit → Lecteur → Donnée décodée → All-in-One → Logiciel POS → Catalogue produits → Vente.

## 11. Petit lexique professionnel

- **All-in-One :** ordinateur dont les composants sont regroupés dans le boîtier de l'écran.
- **Barcode Scanner :** lecteur de codes-barres.
- **POS (Point of Sale) :** système informatique de point de vente.
- **HID (Human Interface Device) :** classe de périphériques d'interface humaine, dont les claviers.
- **USB HID Keyboard :** mode dans lequel le scanner transmet les caractères comme un clavier.
- **COM :** port de communication série, physique ou virtuel.
- **RS-232 :** norme de communication série.
- **EAN-13 / GTIN-13 :** format de code et identifiant commercial utilisés dans le commerce.
- **Suffixe :** caractère envoyé après les données lues, par exemple Entrée.
- **Imager :** lecteur qui capture une image du code pour le décoder.

## 12. Auto-évaluation professionnelle

Réponds sans consulter le cours, puis vérifie tes connaissances avec ton formateur.

1. Quelle différence existe entre un All-in-One et un lecteur de codes-barres ?
2. Un lecteur intégré est-il nécessairement connecté en USB externe ?
3. Quel est le rôle du logiciel POS après la lecture ?
4. Quelle différence existe entre un lecteur laser classique et un imageur 2D ?
5. Que signifie USB HID Keyboard ?
6. Pourquoi le test dans le Bloc-notes est-il utile ?
7. Si le code apparaît dans le Bloc-notes mais pas dans le POS, quelle partie faut-il examiner ensuite ?
8. Le suffixe Enter doit-il être activé systématiquement ?
9. Pourquoi faut-il utiliser les codes de configuration du manuel exact du fabricant ?
10. Quelle différence existe entre un scanner qui ne lit pas et un scanner qui lit un code dont le produit est absent du catalogue ?

### Corrigé de révision

1. L'All-in-One est le terminal informatique ; le scanner est un périphérique de lecture.
2. Non. Il peut être raccordé en interne par USB, série ou interface propriétaire.
3. Il recherche la référence dans le catalogue et affiche les informations enregistrées.
4. Le laser classique lit principalement les codes 1D ; un imageur compatible peut lire des codes 1D et 2D.
5. Le scanner se comporte comme un clavier et transmet les caractères.
6. Il permet de vérifier la transmission des caractères en mode HID clavier.
7. Le champ actif et la configuration du logiciel POS.
8. Non. Il dépend du comportement attendu par le logiciel.
9. Parce que les codes de configuration varient selon les modèles.
10. Dans le premier cas, le code n'est pas décodé ; dans le second, le code est lu mais la référence n'est pas trouvée dans le catalogue.

### Fiche d'intervention à compléter lors d'une pratique réelle

- Date et lieu :
- Marque et modèle de l'All-in-One :
- Marque et modèle du scanner :
- Type : intégré / externe / fixe / sans fil :
- Mode de connexion identifié :
- Symptôme observé :
- Tests effectués :
- Résultat du test Bloc-notes (si HID) :
- Résultat du test dans le POS :
- Action réalisée avec autorisation :
- Résultat final :
- Points restant à vérifier :

**Principe de progression TPH :** la théorie m'apprend à comprendre les équipements. Le terrain m'apprend à les installer. L'expérience m'apprend à les administrer.
$lesson$::TEXT AS content_md
  FROM module_row
)
INSERT INTO public.ditic_lessons
  (module_id, slug, title, content_md, position, is_published)
SELECT
  module_id,
  slug,
  title,
  content_md,
  COALESCE(
    (SELECT MAX(existing.position) + 1
     FROM public.ditic_lessons existing
     WHERE existing.module_id = lesson_data.module_id),
    1
  ),
  TRUE
FROM lesson_data
ON CONFLICT (slug) DO UPDATE
  SET title = EXCLUDED.title,
      content_md = EXCLUDED.content_md,
      is_published = TRUE;


-- ============================================================
-- SOURCE : supabase/seed-pointeuse-et-lecteur-code-barres-prive.sql
-- ============================================================

-- Hyacinthe TPH Training — cours privés : pointeuse biométrique et lecteur code-barres
-- À exécuter une seule fois dans Supabase > SQL Editor du projet lié à la plateforme.
-- Les cours sont stockés dans les tables DITIC privées. L'accès dépend de ditic_access et des politiques RLS.
BEGIN;

INSERT INTO public.ditic_modules (slug,title,description,position,is_published)
VALUES ('pointeuse-biometrique-zkteco-tph','Équipements électroniques — Pointeuse biométrique ZKTeco','Identification biométrique, pointage, composants, alimentation, réseau, configuration et maintenance.',(SELECT COALESCE(MAX(position),0)+1 FROM public.ditic_modules),TRUE)
ON CONFLICT (slug) DO UPDATE SET title=EXCLUDED.title,description=EXCLUDED.description,is_published=TRUE;

INSERT INTO public.ditic_modules (slug,title,description,position,is_published)
VALUES ('lecteur-code-barres-tph','Équipements électroniques — Lecteur de codes-barres','Lecture des codes, types de scanners, interfaces USB et réseau, configuration, caisse POS et dépannage.',(SELECT COALESCE(MAX(position),0)+1 FROM public.ditic_modules),TRUE)
ON CONFLICT (slug) DO UPDATE SET title=EXCLUDED.title,description=EXCLUDED.description,is_published=TRUE;

INSERT INTO public.ditic_lessons(module_id,slug,title,content_md,position,is_published)
SELECT id,'pointeuse-biometrique-zkteco-fonctionnement-reseau-maintenance',
'Pointeuse biométrique : fonctionnement, réseau et maintenance',
$pointer$
# Pointeuse biométrique ZKTeco — fiche technique TPH
**Domaine :** Administration des systèmes et équipements électroniques.

> **Référence à confirmer :** « ZK C20 » peut être une confusion avec une autre référence, par exemple K20. Relever le modèle exact sur l'étiquette de l'appareil. Ne pas supposer que les modèles ont les mêmes caractéristiques.

## 1. Définition et rôle
Une pointeuse biométrique est un terminal qui enregistre les événements de présence : arrivée, départ, pauses ou autres événements selon sa configuration. Elle identifie l'employé au moyen d'une empreinte digitale ou d'une autre méthode prise en charge (PIN, carte, visage, etc.).

## 2. Fonctionnement
1. Un administrateur autorisé crée le profil de l'employé.
2. L'employé présente son doigt au capteur.
3. Le capteur lit les caractéristiques de l'empreinte.
4. Le terminal compare ces caractéristiques au gabarit enregistré.
5. Si la comparaison est acceptée, l'identification est validée.
6. Le terminal enregistre l'identifiant, la date et l'heure.
7. Selon le modèle, les événements sont conservés localement et/ou transmis au logiciel.

Le terminal ne stocke pas nécessairement une photo d'empreinte : de nombreux systèmes utilisent un gabarit biométrique.

## 3. Composants
| Composant | Fonction |
|---|---|
| Écran | Affichage des menus et messages |
| Capteur biométrique | Lecture des caractéristiques de l'empreinte |
| Clavier | Navigation et saisie |
| Carte électronique | Traitement des opérations |
| Mémoire | Conservation des profils et pointages |
| Buzzer/haut-parleur | Signaux de confirmation ou d'erreur |
| USB | Transfert ou raccordement selon modèle |
| Ethernet RJ45 | Communication réseau si présent |
| Connecteur d'alimentation | Alimentation du terminal |

## 4. Exemple de pointage
| Employé | Événement | Heure |
|---|---|---|
| Employé 001 | Entrée | 07:58 |
| Employé 001 | Sortie | 17:05 |

Valeurs fictives. Le logiciel RH peut calculer retards, absences et heures supplémentaires selon les règles de l'entreprise.

## 5. Communication avec le système informatique
- **USB :** certains modèles permettent l'import/export via clé USB ou un raccordement direct.
- **Ethernet :** si le terminal possède un port RJ45 et prend en charge TCP/IP, il peut être relié à un switch.
- **Autres interfaces :** Wi-Fi, série ou radio selon la référence.

Topologie type : Ordinateur de gestion → Switch Ethernet → Pointeuse.
L'ordinateur et la pointeuse doivent avoir une configuration compatible, et le logiciel doit prendre en charge le modèle et son protocole.

## 6. Notions réseau à vérifier
Adresse IP, masque, passerelle, DHCP ou IP statique, VLAN éventuel, synchronisation horaire NTP si disponible, protocole et port du logiciel.

Exemple fictif : PC 192.168.1.10 ; pointeuse 192.168.1.20 ; passerelle 192.168.1.1. Ne pas appliquer ces valeurs sans consulter le plan d'adressage de l'entreprise. Le ping est un indice, mais certains équipements ne répondent pas à ICMP.

## 7. Installation et mise en service
1. Identifier la marque, le modèle et la notice.
2. Choisir un emplacement approprié et fixer l'appareil.
3. Vérifier l'étiquette d'alimentation.
4. Démarrer selon la notice.
5. Régler date, heure et fuseau.
6. Configurer les méthodes d'identification.
7. Configurer le réseau si disponible.
8. Installer le logiciel compatible.
9. Tester avec un compte autorisé.
10. Vérifier l'heure et la remontée du pointage.
11. Documenter l'installation.

## 8. Alimentation et sécurité électrique
Ne jamais deviner la tension. Vérifier tension, courant, polarité et connecteur sur l'étiquette et dans la notice. Ne pas supposer que toutes les pointeuses fonctionnent en 12 V. Ne pas ouvrir sous tension ni intervenir sur le secteur sans habilitation.

## 9. Logiciel de gestion
Selon le système, il permet de gérer les employés, récupérer les pointages, définir les horaires, produire des rapports et exporter les données. Une pointeuse peut conserver des événements localement pendant une coupure réseau si le modèle et sa configuration le permettent.

## 10. Pannes courantes
| Symptôme | Contrôles initiaux |
|---|---|
| Ne s'allume pas | Prise, adaptateur, câble et spécifications électriques |
| Empreinte non reconnue | Propreté du capteur, position du doigt, enrôlement |
| Heure incorrecte | Date, fuseau, synchronisation |
| Pas de communication PC | Câble, switch, IP, masque, VLAN, logiciel |
| Pointages absents | Connexion, service logiciel, synchronisation, mémoire |
| Utilisateur non reconnu | Profil et autorisation |

Méthode : observer, identifier l'étendue, relever le message, vérifier les éléments externes, consulter la notice, tester avec autorisation et documenter. Ne jamais effacer des pointages ou réinitialiser sans autorisation.

## 11. Protection des données
Les données biométriques et journaux de présence sont sensibles. Limiter les administrateurs, protéger les accès, éviter l'exposition directe à Internet, contrôler les exports, définir une durée de conservation conforme aux règles applicables et protéger les sauvegardes. Ne jamais copier ces données sur un appareil personnel sans autorisation.

## 12. Identification du modèle
Relever marque, référence, alimentation, ports et version du firmware si accessible sans modifier les réglages. Une photo nette de la face avant et de l'étiquette arrière aidera à confirmer le modèle. Ne pas retirer de capot scellé.

## 13. À retenir
La pointeuse est un équipement électronique, un terminal d'identification, un enregistreur d'événements et parfois un équipement réseau. L'administrateur doit maîtriser alimentation, interfaces, adressage, logiciel, sécurité et sauvegardes.

**La théorie m'apprend à comprendre les équipements. Le terrain m'apprend à les installer. L'expérience m'apprend à les administrer.**

## 14. QCM — 5 questions
1. Rôle principal ? A. Distribuer Internet. B. Enregistrer les événements après identification. C. Alimenter un switch.
2. Quel composant lit l'empreinte ? A. Capteur biométrique. B. Haut-parleur. C. Port Ethernet.
3. Connexion réseau possible ? A. HDMI. B. Ethernet RJ45 vers switch. C. Audio.
4. Avant de remplacer l'alimentation ? A. Forme de fiche seulement. B. Tension, courant, polarité et notice. C. Couleur.
5. Pourquoi protéger les données biométriques ? A. Données personnelles sensibles. B. Augmentent le débit. C. Remplacent les sauvegardes.

**Corrigé :** 1-B, 2-A, 3-B, 4-B, 5-A. QCM préparé, non encore passé.
$pointer$,
1,TRUE
FROM public.ditic_modules WHERE slug='pointeuse-biometrique-zkteco-tph'
ON CONFLICT (slug) DO UPDATE SET module_id=EXCLUDED.module_id,title=EXCLUDED.title,content_md=EXCLUDED.content_md,position=EXCLUDED.position,is_published=TRUE;

INSERT INTO public.ditic_lessons(module_id,slug,title,content_md,position,is_published)
SELECT id,'lecteur-code-barres-fonctionnement-caisse-pos-reseau',
'Lecteur de codes-barres : fonctionnement, interfaces, caisse POS et dépannage',
$scanner$
# Lecteur de codes-barres — fiche technique TPH
**Domaine :** Administration des systèmes et équipements électroniques.

## 1. Définition
Un lecteur de codes-barres (scanner ou douchette) lit les informations représentées par un code imprimé sur un produit ou une étiquette. En supermarché, il transmet généralement une valeur à la caisse pour retrouver l'article dans la base de données.

**À retenir :** le lecteur ne connaît généralement pas lui-même le nom ni le prix. Il décode le code ; le logiciel POS recherche ensuite la fiche produit et affiche le prix.

## 2. Fonctionnement
1. Le lecteur éclaire ou capture l'image du code.
2. Le capteur détecte les lignes, espaces ou motifs.
3. Le décodeur convertit le motif en caractères.
4. Le lecteur transmet ces caractères à la caisse ou à l'ordinateur.
5. Le logiciel cherche la valeur dans la base produits.
6. Le nom, le prix et les informations de l'article apparaissent à l'écran.

Exemple fictif : le scanner lit « 1234567890123 » ; le logiciel retrouve la fiche correspondante.

## 3. Types de lecteurs
- **Laser :** lit certains codes linéaires 1D.
- **Imageur (imager) :** capture une image et peut lire 1D et 2D selon le modèle.
- **Fixe/de présentation :** installé sur le comptoir.
- **Portatif filaire :** tenu à la main et relié par câble.
- **Sans fil :** communique avec une base ou par Bluetooth/radio selon modèle ; surveiller la batterie.

## 4. Composants
| Composant | Rôle |
|---|---|
| Fenêtre optique | Passage de la lumière / capture |
| Source lumineuse | Éclaire le code |
| Capteur optique | Capture le motif ou l'image |
| Décodeur | Convertit le code en caractères |
| Gâchette | Déclenche la lecture sur certains modèles |
| Buzzer/voyant | Confirme ou signale un état |
| Câble/connecteur | Alimentation et communication |
| Batterie/base | Alimentation et liaison pour certains sans-fil |

## 5. Types de codes
| Famille | Exemples | Usage |
|---|---|---|
| 1D | EAN-13, EAN-8, UPC-A, Code 128, Code 39 | Produits et logistique |
| 2D | QR Code, Data Matrix, PDF417 | Traçabilité, documents, billets |

Un lecteur 1D ne lit pas nécessairement les codes 2D. Vérifier les capacités exactes du modèle.

## 6. Connexion à l'ordinateur ou à la caisse
- **USB HID Keyboard :** mode courant ; le lecteur se comporte comme un clavier et envoie les caractères dans le champ actif. Il peut ajouter Entrée ou un autre suffixe.
- **USB COM :** émulation série ou port virtuel, selon modèle et pilote.
- **RS-232 :** interface série nécessitant un port/adaptateur et des paramètres compatibles.
- **Bluetooth/radio :** liaison sans fil avec l'hôte ou une base.

La forme du connecteur ne suffit pas toujours à connaître le protocole. Consulter le manuel du fabricant.

## 7. Test en mode clavier USB
1. Ouvrir un éditeur de texte autorisé.
2. Cliquer dans le champ.
3. Scanner un code de test.
4. Vérifier les caractères reçus.
5. Observer si le lecteur ajoute un retour à la ligne ou Entrée.

## 8. Rôle dans une caisse de supermarché
**Lecteur → ordinateur/caisse POS → logiciel de caisse → base de données produits.**

Le logiciel reçoit la valeur, recherche la fiche, affiche l'article et son prix, puis l'ajoute au ticket. L'imprimante thermique imprime le ticket : elle ne lit pas les codes. Le lecteur, le logiciel POS et l'imprimante ont donc des fonctions différentes.

## 9. Installation et configuration
1. Identifier marque et référence.
2. Vérifier les symbologies supportées (1D/2D).
3. Identifier l'interface et le mode.
4. Raccorder au port compatible.
5. Installer le pilote si nécessaire.
6. Configurer mode, suffixe et paramètres selon le logiciel.
7. Tester avec un code autorisé.
8. Vérifier que la caisse retrouve le bon produit.
9. Documenter le modèle et les réglages.

Certains lecteurs se configurent en scannant des codes spéciaux du manuel. Ne pas scanner des codes de configuration au hasard : ils peuvent changer le mode de fonctionnement.

## 10. Dépannage
| Symptôme | Vérifications |
|---|---|
| Aucun voyant ni bip | Alimentation, câble, batterie, base |
| S'allume mais ne lit pas | Fenêtre propre, code lisible, distance, symbologie |
| Bip mais aucun caractère | Mode de communication, champ actif, pilote, application |
| Caractères incorrects | Disposition clavier et configuration |
| Caisse ne trouve pas l'article | Code absent/incorrect dans la base ou problème logiciel |
| Sans-fil instable | Batterie, appairage, récepteur, portée |

Procédure : vérifier alimentation, tester un code connu, essayer dans un éditeur si mode clavier, vérifier l'interface, puis contrôler le logiciel POS et sa base. Ne pas démonter sous tension.

## 11. Bonnes pratiques
Utiliser des périphériques autorisés, protéger les câbles, nettoyer la fenêtre avec un produit adapté, surveiller la batterie des modèles sans fil, ne pas modifier les codes de configuration sans autorisation et protéger le logiciel de caisse.

## 12. À retenir pour l'administrateur
Le lecteur de codes-barres est un périphérique d'entrée. Il capture et décode un code, puis transmet une valeur au système hôte. C'est généralement le logiciel POS qui associe cette valeur au produit et à son prix.

**La théorie m'apprend à comprendre les équipements. Le terrain m'apprend à les installer. L'expérience m'apprend à les administrer.**

## 13. QCM — 5 questions
1. Rôle du lecteur ? A. Imprimer le ticket. B. Lire et décoder un code. C. Calculer la monnaie.
2. Qui retrouve le nom et le prix ? A. Logiciel POS et base de données. B. Câble USB. C. Buzzer.
3. En USB HID Keyboard, il agit comme ? A. Écran. B. Clavier. C. Routeur.
4. Un lecteur 1D lit-il forcément un QR code ? A. Toujours. B. Non, il faut la prise en charge 2D. C. Seulement sans fil.
5. Bip mais rien ne s'affiche : vérifier ? A. Mode d'interface, champ actif, pilote. B. Prix. C. Encre imprimante.

**Corrigé :** 1-B, 2-A, 3-B, 4-B, 5-A. QCM préparé, non encore passé.
$scanner$,
1,TRUE
FROM public.ditic_modules WHERE slug='lecteur-code-barres-tph'
ON CONFLICT (slug) DO UPDATE SET module_id=EXCLUDED.module_id,title=EXCLUDED.title,content_md=EXCLUDED.content_md,position=EXCLUDED.position,is_published=TRUE;
COMMIT;
