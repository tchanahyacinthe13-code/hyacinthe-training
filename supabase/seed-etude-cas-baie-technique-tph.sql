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
$lesson$,
1,TRUE
FROM public.ditic_modules m
WHERE m.slug='etude-cas-baie-technique-tph'
ON CONFLICT (slug) DO UPDATE SET module_id=EXCLUDED.module_id,title=EXCLUDED.title,content_md=EXCLUDED.content_md,position=EXCLUDED.position,is_published=TRUE;
COMMIT;