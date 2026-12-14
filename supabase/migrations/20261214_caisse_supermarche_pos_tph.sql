-- Cours privé TPH : système de caisse informatisé en supermarché (POS)
-- À exécuter dans l'éditeur SQL du projet Supabase associé à Hyacinthe TPH Training.
-- Le contenu reste dans les tables privées existantes et n'est pas publié sur la page d'accueil.

insert into public.ditic_modules (slug, title, description, position, is_published)
values (
  'caisse-supermarche-pos-tph',
  'Informatique de caisse en supermarché — POS',
  'Carnet professionnel TPH : comprendre le poste de caisse, les périphériques, le parcours d’une vente, le calcul du ticket, les paiements, la clôture et les contrôles de sécurité.',
  60,
  true
)
on conflict (slug) do update set
  title = excluded.title,
  description = excluded.description,
  is_published = true;

insert into public.ditic_lessons (module_id, title, content_md, position, is_published)
select
  m.id,
  'Comprendre et utiliser un système de caisse informatisé (POS)',
  $lesson$
# Informatique de caisse en supermarché — POS
**Carnet professionnel TPH · Observation du terrain**

## 1. Objectif de la leçon
Comprendre ce qui se passe entre l’arrivée du client à la caisse et la remise du ticket ou de la facture. Identifier les équipements, leur rôle, les données qu’ils échangent et les contrôles effectués par le logiciel.

## 2. Qu’est-ce qu’un POS ?
POS signifie **Point of Sale**, ou point de vente. Un système de caisse informatisé est un ensemble de matériel et de logiciels qui enregistre les articles vendus, calcule le montant à payer, traite le règlement, édite un justificatif et peut mettre à jour le stock.

Le logiciel de caisse n’est pas seulement une calculatrice : il communique souvent avec une base de données contenant les produits, les prix, les taxes configurées, les utilisateurs et les mouvements de stock.

## 3. Les équipements d’un poste de caisse
- **Ordinateur ou terminal POS :** exécute le logiciel de caisse et centralise les opérations.
- **Lecteur de codes-barres :** lit le code imprimé sur l’étiquette. Selon le modèle, il communique par USB, Bluetooth ou une interface série. Beaucoup de lecteurs USB se comportent comme un clavier et saisissent le code dans le champ actif.
- **Clavier et souris ou écran tactile :** permettent de rechercher un article, saisir une quantité ou naviguer dans le logiciel.
- **Écran client :** affiche parfois les articles et le montant à payer.
- **Imprimante thermique de tickets :** imprime le justificatif sur papier thermique. Elle peut être reliée en USB, Ethernet ou port série.
- **Tiroir-caisse :** conserve les espèces. Il est souvent commandé par l’imprimante de tickets au moment prévu par le logiciel.
- **Terminal de paiement électronique (TPE) :** accepte les paiements par carte ou autres moyens pris en charge. Il peut communiquer avec la caisse par réseau ou liaison dédiée.
- **Routeur, switch et câbles Ethernet RJ45 :** relient le poste au réseau local et, selon l’architecture, au serveur ou à Internet.
- **Onduleur (UPS) :** fournit une alimentation de secours temporaire et protège contre certaines perturbations électriques.

Un poste de caisse n’a pas nécessairement tous ces équipements : la configuration dépend du magasin.

## 4. Schéma simplifié des échanges
**Lecteur de codes-barres → logiciel de caisse sur le terminal → base de données produits/prix**
  
**Logiciel de caisse → imprimante de tickets / tiroir-caisse / TPE**
  
**Terminal de caisse ↔ réseau local ↔ serveur du magasin ou service central**

Le lecteur transmet généralement le code de l’article, pas son prix. Le logiciel recherche ce code dans le catalogue et récupère la désignation, le prix et les paramètres associés.

## 5. Déroulement d’une vente, étape par étape
1. **Ouverture de session :** le caissier s’identifie avec son compte ou son badge. Le logiciel applique les droits associés à son rôle.
2. **Ouverture de caisse :** selon l’organisation du magasin, le fond de caisse initial est compté et enregistré.
3. **Démarrage du ticket :** le caissier ouvre une nouvelle vente.
4. **Lecture des articles :** il passe chaque produit devant le lecteur. Le logiciel reçoit le code-barres et recherche la fiche correspondante.
5. **Vérification :** l’écran affiche normalement le nom du produit, la quantité, le prix unitaire et le montant de la ligne. Un article sans code lisible peut être recherché par référence ou désignation, selon les règles du magasin.
6. **Quantités et corrections :** le caissier saisit la quantité ou corrige une ligne uniquement selon la procédure autorisée. Les annulations et changements de prix peuvent nécessiter une autorisation.
7. **Calcul du total :** le logiciel additionne les lignes, applique les remises autorisées et calcule les taxes selon les paramètres configurés.
8. **Annonce du montant :** le total dû est présenté au client.
9. **Encaissement :** le caissier sélectionne le mode de paiement et saisit le montant reçu si nécessaire. Pour un paiement électronique, le TPE traite l’opération et renvoie un résultat à la caisse selon l’intégration.
10. **Validation :** après confirmation du paiement, la vente est enregistrée. Le logiciel peut mettre à jour le stock et la comptabilité ou transmettre les données au système central.
11. **Édition du justificatif :** l’imprimante produit le ticket ou la facture selon le type de document demandé et les fonctions du logiciel.
12. **Remise au client :** le caissier remet le justificatif et, si nécessaire, la monnaie.

## 6. Comment le montant est-il calculé ?
Exemple pédagogique, avec des montants fictifs :
- 2 bouteilles à 1 000 FCFA chacune : 2 × 1 000 = 2 000 FCFA
- 1 paquet à 1 500 FCFA : 1 × 1 500 = 1 500 FCFA
- Sous-total : 2 000 + 1 500 = 3 500 FCFA
- Remise autorisée : 500 FCFA
- Total à payer dans cet exemple, avant toute autre taxe éventuelle : 3 000 FCFA

Dans un magasin réel, les règles de taxes, arrondis, remises et mentions obligatoires dépendent du paramétrage du logiciel et des exigences légales applicables. Il ne faut pas modifier ces paramètres sans autorisation.

## 7. Ticket de caisse et facture : quelle différence ?
Le **ticket de caisse** est le justificatif courant d’un achat au détail. Une **facture** est un document commercial plus détaillé, établi selon les règles applicables et pouvant comporter des informations supplémentaires sur le vendeur, le client, les articles, les prix et les taxes.

Le document remis dépend de la demande du client, du logiciel et de la procédure de l’entreprise. Ne pas supposer qu’un ticket et une facture sont toujours interchangeables. Pour les mentions fiscales ou légales exactes, suivre les consignes de l’entreprise et la réglementation locale en vigueur.

## 8. Les moyens de paiement
- **Espèces :** le caissier enregistre le montant reçu et le logiciel calcule éventuellement la monnaie à rendre.
- **Carte bancaire ou paiement électronique :** le TPE autorise ou refuse la transaction. Vérifier le résultat avant de considérer la vente comme payée.
- **Mobile money ou autre moyen accepté :** suivre le processus officiel du magasin et vérifier la confirmation réelle du paiement.
- **Paiement mixte :** certains logiciels permettent de répartir le règlement entre plusieurs moyens.

Ne jamais marquer manuellement un paiement électronique comme réussi sans confirmation.

## 9. Que se passe-t-il en cas de problème ?
- **Le lecteur ne lit plus :** vérifier le câble ou la liaison, l’alimentation, la fenêtre de lecture et le champ actif dans le logiciel. Ne pas inventer un prix ; utiliser la recherche produit autorisée.
- **L’imprimante n’imprime pas :** vérifier le papier, le sens du rouleau, le capot, l’alimentation, le câble ou la connexion réseau et l’état de l’imprimante.
- **Le réseau est indisponible :** prévenir le responsable et appliquer la procédure du magasin. Certaines caisses ont un mode hors ligne, d’autres non.
- **Le TPE refuse ou ne répond pas :** vérifier le message affiché et suivre la procédure bancaire/commerciale. Ne pas répéter une opération sans vérifier si un débit a déjà eu lieu.
- **Une vente doit être annulée ou remboursée :** utiliser la fonction autorisée, demander une validation si nécessaire et conserver une trace de l’opération.

## 10. Sécurité et bonnes pratiques
- Chaque caissier utilise son propre compte ; ne pas partager son mot de passe.
- Verrouiller la session lorsqu’on quitte le poste.
- Ne jamais conserver ou recopier les données confidentielles de carte bancaire.
- Ne pas brancher de clé USB inconnue sur le terminal.
- Ne pas installer de logiciel ni modifier les paramètres sans autorisation.
- Compter les espèces selon la procédure et signaler immédiatement tout écart.
- Protéger le matériel contre les liquides, les chocs et les coupures électriques.
- Signaler les erreurs au responsable plutôt que de masquer une différence de caisse.

## 11. Vocabulaire professionnel
| Terme | Signification |
|---|---|
| POS | Point of Sale : système de point de vente |
| Code-barres | Code permettant d’identifier un produit |
| SKU / référence | Identifiant interne d’un article |
| TPE | Terminal de paiement électronique |
| Ticket | Justificatif imprimé d’une vente |
| Fond de caisse | Somme de départ utilisée pour rendre la monnaie |
| Clôture de caisse | Opérations de fin de service et rapprochement des montants |
| Z de caisse | Rapport récapitulatif de clôture, selon le logiciel |
| Stock | Quantité d’articles enregistrée comme disponible |
| Annulation / remboursement | Opération corrective enregistrée et contrôlée |

## 12. Clôture de caisse : principe
À la fin du service, le caissier ou le responsable suit la procédure du magasin : arrêter ou clôturer la session, compter les espèces, comparer les montants physiques aux montants attendus par le logiciel, contrôler les paiements électroniques, éditer les rapports requis et signaler tout écart. Le fond de caisse et les recettes doivent être distingués. Les manipulations exactes dépendent des consignes de l’entreprise.

## 13. Exercices d’observation sur le terrain
Lors d’une prochaine période à la caisse, observe sans interrompre le travail :
1. Quel type de lecteur de codes-barres est utilisé et comment est-il relié ?
2. L’imprimante est-elle connectée en USB ou par réseau ?
3. Le tiroir-caisse est-il relié à l’imprimante ou directement au terminal ?
4. Le TPE est-il intégré au logiciel ou utilisé séparément ?
5. Le logiciel affiche-t-il le stock ou seulement le prix et la désignation ?
6. Qui est autorisé à annuler une ligne ou rembourser un client ?
7. Quelle procédure est suivie à la clôture ?

Ne photographie pas les écrans, les tickets, les données clients ou les informations de paiement sans autorisation.

## 14. Vérification des acquis
Explique avec tes propres mots :
1. Que signifie POS ?
2. Le lecteur de codes-barres connaît-il nécessairement le prix du produit ?
3. Quel est le rôle du logiciel de caisse ?
4. À quoi sert le TPE ?
5. Quelle différence fais-tu entre un ticket de caisse et une facture ?
6. Pourquoi faut-il confirmer un paiement électronique avant de valider la vente ?
7. Que faut-il contrôler si l’imprimante n’imprime plus ?
8. Pourquoi les annulations et remboursements doivent-ils être tracés ?

**À retenir :** le caissier utilise une interface, mais derrière chaque vente il y a des équipements, des connexions, un logiciel, une base de données et des règles de sécurité.
$lesson$,
  1,
  true
from public.ditic_modules m
where m.slug = 'caisse-supermarche-pos-tph'
on conflict do nothing;
