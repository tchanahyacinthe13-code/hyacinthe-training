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

COMMIT;
