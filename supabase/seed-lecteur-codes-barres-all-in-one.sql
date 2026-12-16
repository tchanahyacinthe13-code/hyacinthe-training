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

COMMIT;
