-- Hyacinthe TPH Training — module privé : Électricité et alimentation des équipements
-- À exécuter dans Supabase SQL Editor du projet lié au site.
-- Les politiques RLS existantes de DITIC limitent la lecture aux comptes autorisés.
BEGIN;

INSERT INTO public.ditic_modules (slug, title, description, position, is_published)
VALUES (
  'electricite-alimentation-tph',
  'Électricité et alimentation des équipements',
  'Fondamentaux de l’électricité appliqués aux ordinateurs, serveurs, équipements réseau, caméras et machines.',
  1000,
  TRUE
)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  description = EXCLUDED.description,
  is_published = TRUE;

WITH target_module AS (
  SELECT id FROM public.ditic_modules WHERE slug = 'electricite-alimentation-tph'
)
INSERT INTO public.ditic_lessons (module_id, slug, title, content_md, position, is_published)
SELECT id, lesson.slug, lesson.title, lesson.content_md, lesson.position, TRUE
FROM target_module
CROSS JOIN (VALUES
(
  'electricite-grandeurs-fondamentales',
  'Leçon 1 — Comprendre les grandeurs électriques',
  $lesson$
# Leçon 1 — Comprendre les grandeurs électriques

## Pourquoi apprendre l’électricité en informatique ?
Un ordinateur, un serveur, un switch, un routeur, une caméra IP ou un robot a besoin d’une alimentation électrique adaptée. Comprendre les grandeurs électriques aide à lire une étiquette d’alimentation, choisir un équipement compatible et reconnaître certaines anomalies.

## Les cinq notions de base

- **Tension (U), en volts (V)** : différence de potentiel électrique qui permet au courant de circuler. On peut la comparer, avec prudence, à la pression dans un circuit d’eau.
- **Intensité (I), en ampères (A)** : quantité de courant qui traverse un conducteur par unité de temps.
- **Résistance (R), en ohms (Ω)** : opposition au passage du courant.
- **Puissance (P), en watts (W)** : rythme auquel un appareil consomme ou fournit de l’énergie.
- **Énergie (E), en wattheures (Wh) ou kilowattheures (kWh)** : quantité d’énergie consommée pendant une durée.

## Deux formules à connaître

**Loi d’Ohm :** U = R × I

**Puissance électrique en courant continu :** P = U × I

Exemple : un équipement alimenté en 12 V et consommant 2 A utilise une puissance électrique de 24 W (12 × 2). C’est un calcul pédagogique ; il ne remplace pas les caractéristiques indiquées par le fabricant.

## Lire une étiquette
Sur une alimentation marquée « Output: 12 V ⎓ 2 A », on lit :
- sortie de 12 volts ;
- courant continu (symbole ⎓) ;
- courant maximal nominal de 2 ampères indiqué par le fabricant.

La tension, la polarité, le type de courant et le connecteur doivent être compatibles avec l’appareil. Ne branche jamais une alimentation uniquement parce que sa fiche entre dans le connecteur.

## À retenir
V mesure la tension, A mesure l’intensité, Ω mesure la résistance et W mesure la puissance. Ces unités ne sont pas interchangeables.
$lesson$,
  1
),
(
  'electricite-courant-continu-alternatif',
  'Leçon 2 — Courant continu (DC) et courant alternatif (AC)',
  $lesson$
# Leçon 2 — Courant continu (DC) et courant alternatif (AC)

## Courant continu — DC
Le courant continu circule dans un seul sens dans un circuit. Il est fourni notamment par les piles, les batteries et les sorties DC de nombreux adaptateurs. Les équipements électroniques utilisent souvent du courant continu à basse tension à l’intérieur.

**Symbole courant sur un multimètre :** ⎓.  
Exemples de positions : V⎓ pour mesurer une tension continue ; A⎓ pour mesurer une intensité continue.

## Courant alternatif — AC
Le courant alternatif change périodiquement de sens. Le réseau électrique domestique est une source de courant alternatif. Les prises secteur et les entrées AC des alimentations doivent être traitées comme des sources dangereuses.

**Symbole courant sur un multimètre :** ~.  
Exemples : V~ pour mesurer une tension alternative ; A~ pour une intensité alternative.

## Comment les deux travaillent ensemble ?
Une alimentation d’ordinateur reçoit généralement du courant alternatif du secteur et le convertit en plusieurs tensions continues adaptées aux composants. Un chargeur fait également cette conversion pour fournir une sortie DC à l’appareil.

## Repères rapides
- V⎓ : tension continue.
- V~ : tension alternative.
- A⎓ : intensité continue.
- A~ : intensité alternative.

Ne confonds pas tension et intensité : V et A décrivent deux grandeurs différentes.
$lesson$,
  2
),
(
  'multimetre-premiers-controles-securite',
  'Leçon 3 — Découvrir le multimètre et effectuer des contrôles simples',
  $lesson$
# Leçon 3 — Découvrir le multimètre

Le multimètre sert à mesurer différentes grandeurs électriques. Selon le modèle, il peut mesurer la tension, l’intensité, la résistance et tester la continuité.

## Les fonctions courantes
- **V⎓** : tension continue, par exemple une pile ou une batterie basse tension.
- **V~** : tension alternative.
- **A⎓ / A~** : intensité continue ou alternative, selon le circuit et le multimètre.
- **Ω** : résistance.
- **Symbole de continuité / bip** : vérifie si un chemin électrique est continu.

## Mesurer une tension de batterie basse tension
Cette première pratique ne concerne que des piles ou batteries basse tension accessibles, intactes et isolées de tout autre circuit :
1. Inspecter le multimètre et les cordons ; ne pas utiliser un appareil endommagé.
2. Brancher le cordon noir sur COM et le rouge sur la borne V/Ω.
3. Sélectionner V⎓ et une plage supérieure à la tension attendue si le multimètre n’est pas automatique.
4. Poser les pointes sur les bornes correspondantes sans les mettre en contact l’une avec l’autre.
5. Lire la valeur et remettre le sélecteur sur arrêt après la mesure.

## Mesure de résistance et continuité
Le circuit doit être hors tension et toute énergie résiduelle doit avoir été éliminée selon la procédure du fabricant. Ne mesure jamais une résistance sur un circuit alimenté.

## Attention à la mesure d’intensité
Pour mesurer un courant, le multimètre se place **en série** dans un circuit adapté. Le brancher en mode ampèremètre directement entre les deux bornes d’une batterie ou d’une prise peut provoquer un court-circuit, endommager l’appareil et causer des blessures. Cette mesure n’est pas un exercice de débutant.

## Règles impératives
- Ne mesure jamais le secteur ou une installation 230 V sans formation, équipement approprié et supervision d’une personne qualifiée.
- N’ouvre jamais un bloc d’alimentation d’ordinateur, un onduleur ou un appareil secteur : des tensions dangereuses peuvent subsister même débranché.
- Ne change pas de borne ou de fonction pendant que les pointes sont connectées à un circuit.
- En cas de doute, arrête et demande l’aide d’un technicien qualifié.
$lesson$,
  3
),
(
  'alimentations-informatiques-protection',
  'Leçon 4 — Alimenter et protéger les équipements informatiques',
  $lesson$
# Leçon 4 — Alimentations et protection des équipements

## Alimentations courantes
- **Bloc d’alimentation PC (PSU)** : convertit le secteur AC en tensions DC régulées pour les composants de l’ordinateur.
- **Adaptateur secteur** : convertit le courant du réseau en une sortie adaptée à un appareil.
- **Alimentation de switch ou routeur** : doit respecter la tension, la polarité et les caractéristiques demandées par le fabricant.
- **PoE (Power over Ethernet)** : transporte l’alimentation électrique et les données sur un câble Ethernet compatible. Il faut vérifier la norme PoE, la puissance disponible et la compatibilité de l’équipement.
- **Onduleur (UPS)** : peut fournir une alimentation de secours temporaire grâce à sa batterie ; son autonomie dépend de la charge et de sa capacité.
- **Régulateur/AVR** : corrige certaines variations de tension dans les limites prévues ; il ne remplace pas nécessairement un onduleur.

## Lire les caractéristiques avant de brancher
Vérifier systématiquement :
1. la tension d’entrée et de sortie ;
2. AC ou DC ;
3. la polarité lorsqu’il s’agit d’une sortie DC ;
4. le courant ou la puissance nominale ;
5. le type de connecteur ;
6. la compatibilité et les consignes du fabricant.

Ne pas supposer qu’une alimentation de tension différente est acceptable. Une tension incorrecte ou une polarité inversée peut détruire un appareil.

## Puissance et capacité
La puissance en watts (W) indique le besoin ou la fourniture réelle de puissance active. Les onduleurs sont souvent caractérisés en voltampères (VA) et en watts (W) : il faut respecter les deux limites et les recommandations du fabricant. Ne dimensionne pas un onduleur en additionnant seulement les VA sans vérifier les watts.

## Protection et bonnes pratiques
- Mise à la terre adaptée et installation conforme.
- Protection contre les surintensités et les surtensions.
- Ventilation suffisante des équipements.
- Câbles et prises en bon état, sans surcharge.
- Étiquetage des alimentations et des circuits.
- Ne jamais intervenir sur une installation sous tension sans qualification.

## Lien avec le métier
Un administrateur systèmes et réseaux doit savoir identifier les besoins électriques des équipements, vérifier les étiquettes, reconnaître une alimentation inadaptée et signaler une anomalie. Les travaux sur le réseau électrique du bâtiment relèvent d’un professionnel qualifié.
$lesson$,
  4
)
) AS lesson(slug, title, content_md, position)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  content_md = EXCLUDED.content_md,
  position = EXCLUDED.position,
  is_published = TRUE;

COMMIT;
