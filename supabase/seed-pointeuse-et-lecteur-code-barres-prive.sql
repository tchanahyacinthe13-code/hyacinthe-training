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
