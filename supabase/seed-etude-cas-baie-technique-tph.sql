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
COMMIT;