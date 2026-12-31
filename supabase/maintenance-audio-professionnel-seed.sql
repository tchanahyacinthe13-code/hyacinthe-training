-- Hyacinthe TPH Training — Module privé : maintenance audio professionnelle
-- À exécuter dans Supabase SQL Editor APRÈS ditic-schema.sql et ditic-modules-seed.sql.
-- Le contenu reste privé : l'espace-prive.html ne charge que les modules publiés
-- après authentification et vérification de ditic_access.
-- Ce script ne modifie aucune donnée CompTIA A+.

BEGIN;

INSERT INTO public.ditic_modules (slug, title, description, position, is_published)
VALUES (
  'maintenance-audio-professionnel',
  'Maintenance audio professionnelle — diagnostic et réparation d’enceintes',
  'Carnet pratique : multimètre DT266, mesures de résistance, diagnostic de la JBL SRX715, bobine mobile, réparation, reconditionnement, remplacement et validation.',
  13,
  TRUE
)
ON CONFLICT (slug) DO UPDATE
SET title = EXCLUDED.title,
    description = EXCLUDED.description,
    is_published = TRUE;

WITH module AS (
  SELECT id FROM public.ditic_modules
  WHERE slug = 'maintenance-audio-professionnel'
)
INSERT INTO public.ditic_lessons (module_id, slug, title, content_md, position, is_published)
SELECT module.id, lesson.slug, lesson.title, lesson.content_md, lesson.position, TRUE
FROM module
CROSS JOIN (VALUES
(1, 'enceinte-jbl-srx715-identification-et-caracteristiques',
'1. Identifier l’enceinte JBL SRX715 et comprendre ses caractéristiques',
$lesson$# Fiche matériel — JBL SRX715

## Objectif
Identifier l’enceinte, distinguer ses éléments et comprendre les valeurs inscrites sur sa plaque avant d’effectuer un diagnostic.

## Identification
- Marque : JBL Professional.
- Modèle : SRX715 (la version photographiée porte l’inscription SRX715).
- Architecture : enceinte professionnelle deux voies, bass-reflex, 15 pouces.
- Fonctionnement : mode passif ou bi-amplifié, sélectionné par un commutateur sur la plaque de connexions. Vérifier la position avant tout branchement.
- Transducteur grave indiqué dans le manuel technique SRX715/F : JBL 2265HPL, 380 mm (15 pouces), aimant néodyme, double bobine mobile.
- Moteur aigu : JBL 2431H, moteur de compression à bobine de 75 mm (3 pouces).
- Filtre/crossover : ensemble JBL 353341-001.

## Puissance et impédance : ne pas confondre
Le manuel technique donne, en mode passif, 800 W continus, 1 600 W programme et 3 200 W crête. Ces valeurs décrivent la capacité de puissance dans les conditions prévues par JBL ; elles ne sont ni une tension de test ni une résistance.

L’impédance nominale du système est de 8 Ω. L’impédance est une grandeur en courant alternatif qui dépend de la fréquence. Un multimètre ordinaire en mode Ω mesure la résistance continue (DCR), pas l’impédance audio.

## Résistances continues indiquées par le manuel SRX715/F
- Transducteur grave 2265HPL : 5,1 Ω ± 10 %, soit environ 4,59 à 5,61 Ω pour le contrôle indiqué par le manuel.
- Moteur aigu 2431H : 4,0 Ω ± 10 %, soit environ 3,6 à 4,4 Ω.

Attention : le 2265HPL possède deux bobines mobiles. Ne pas supposer que chaque bobine prise séparément doit afficher 5,1 Ω. La valeur du manuel concerne le transducteur selon sa configuration de raccordement. Identifier les bornes et suivre le schéma JBL avant toute mesure séparée.

## Référence documentaire
Manuel technique JBL SRX715/F, révision N : composants, résistances continues, schéma de câblage et références de service. La version exacte du haut-parleur et les références réellement montées doivent être vérifiées sur l’appareil avant achat.

## À retenir
- 8 Ω = impédance nominale du système, pas lecture attendue en ohmmètre.
- 5,1 Ω = résistance continue spécifiée pour le transducteur grave 2265HPL.
- 4,0 Ω = résistance continue spécifiée pour le moteur aigu 2431H.
- Ne jamais déduire qu’un haut-parleur est bon uniquement parce que sa résistance est correcte : il faut aussi contrôler l’état mécanique et écouter à faible niveau après validation électrique.$lesson$),
(2, 'multimetre-dt266-mesures-resistance-securite',
'2. Utiliser le multimètre DT266 pour contrôler une enceinte',
$lesson$# Mesures au multimètre — méthode et sécurité

## Les trois grandeurs à distinguer
- Tension : volt (V). Elle se mesure en parallèle sur un circuit alimenté, avec le mode approprié.
- Intensité : ampère (A). Le multimètre doit être inséré en série dans le circuit et branché sur l’entrée A prévue.
- Résistance : ohm (Ω). Elle se mesure sur un circuit hors tension, isolé de toute source.

Pour contrôler une bobine mobile, choisir la fonction Ω (résistance), et non V (tension) ou A (intensité).

## Préparer le DT266
1. Débrancher l’enceinte de l’amplificateur et de toute autre source.
2. Ne jamais mesurer une résistance sur un circuit alimenté.
3. Vérifier l’état des cordons et des pointes de touche.
4. Placer le cordon noir sur COM et le rouge sur l’entrée V/Ω prévue par l’appareil.
5. Sélectionner la fonction Ω et une plage adaptée si le modèle exige une sélection manuelle.
6. Faire toucher les pointes entre elles : noter la résistance propre des cordons ou utiliser la fonction REL/zero si elle existe. Ne pas inventer une fonction si elle n’est pas présente sur la version du DT266.
7. Isoler électriquement le transducteur du filtre en déconnectant ses fils, après avoir photographié/repéré leur position.
8. Mesurer directement aux bornes appropriées du transducteur, en respectant le schéma et la configuration des bobines.

Le DT266 peut exister en variantes. Se fier aux inscriptions exactes de l’appareil et à sa notice. Le multimètre à pince n’est pas nécessaire pour cette mesure de résistance.

## Interpréter la lecture
- Une valeur stable proche de la DCR spécifiée est compatible avec une continuité électrique, mais ne prouve pas que le haut-parleur est mécaniquement sain.
- OL, ∞ ou dépassement de plage signifie généralement que le multimètre ne détecte pas de continuité sur le trajet mesuré. Cela ne prouve pas à lui seul que l’enroulement interne est coupé : une cosse, un fil souple, une soudure ou un mauvais contact peut être en cause.
- Une valeur presque nulle peut signaler un court-circuit, mais vérifier d’abord le réglage, les cordons et le point de mesure. Une bobine ne se condamne pas sur une seule lecture.
- Une lecture instable peut provenir d’un contact imparfait, d’un fil souple intermittent ou d’une connexion endommagée.

## Erreurs à éviter
- Ne jamais sélectionner A/ampères et poser les pointes directement aux bornes du haut-parleur : cela crée un risque de court-circuit.
- Ne pas mesurer Ω sur une enceinte connectée à un amplificateur.
- Ne pas appliquer une pile, une batterie ou une tension externe pour « tester » une bobine inconnue.
- Ne pas faire fonctionner une enceinte dont le transducteur est suspect avant d’avoir vérifié le câblage et le mode passif/bi-amp.

## Fiche de relevé
Noter : modèle, transducteur, bornes mesurées, position du sélecteur, transducteur isolé ou non, plage Ω, lecture, stabilité, température/état visuel et conclusion provisoire.$lesson$),
(3, 'diagnostic-bobine-mobile-et-pannes-audio',
'3. Diagnostiquer une bobine mobile coupée, brûlée ou en court-circuit',
$lesson$# Diagnostic méthodique d’un transducteur

## Commencer par le symptôme
Noter exactement ce qui se produit : aucun son, grave absent, aigu absent, son faible, grésillement, distorsion, coupures intermittentes ou bruit mécanique. Ne pas remplacer une pièce avant d’avoir isolé la panne.

## Contrôles dans l’ordre
1. Couper l’alimentation de l’amplificateur et débrancher l’enceinte.
2. Vérifier le câble, les connecteurs et l’amplificateur avec une méthode sûre et un matériel connu fonctionnel.
3. Vérifier le sélecteur Passive/Bi-Amp : sa position doit correspondre au branchement et au mode d’amplification utilisés.
4. Inspecter le bornier, les fils, les cosses, les soudures et les fils souples tressés (tinsel leads).
5. Déconnecter le transducteur du filtre pour éviter que les composants du crossover influencent la mesure.
6. Mesurer directement les bornes du transducteur, conformément au schéma JBL.
7. Contrôler mécaniquement la membrane et rechercher un frottement, une déchirure, une déformation, une odeur de brûlé ou des traces de surchauffe.

## Comprendre les résultats
### Circuit ouvert (OL / ∞)
Causes possibles :
- fil de raccordement externe rompu ;
- fil souple tressé coupé ;
- soudure ou cosse défaillante ;
- fil de bobine rompu à l’intérieur de l’enroulement.

Procédure : suivre le trajet électrique depuis les bornes jusqu’aux connexions de bobine. Si la continuité revient après correction d’une connexion accessible et intacte, remplacer uniquement cette connexion. Si l’enroulement est coupé à l’intérieur, un remplacement de bobine ou un reconditionnement est nécessaire.

### Résistance anormalement faible
Un court-circuit entre spires peut réduire la résistance, mais une lecture faible peut aussi venir d’une mauvaise sélection de bornes ou d’une mesure incorrecte. Confirmer avec les mesures et la procédure constructeur. Une mesure DC ne détecte pas toujours un court-circuit entre spires.

### Résistance conforme mais son défectueux
Une bobine peut être partiellement endommagée, décentrée ou frotter. Contrôler la membrane, le spider, le support de bobine, le centrage et le filtre. La résistance seule ne suffit pas.

## Bobine brûlée
Indices possibles : odeur de vernis brûlé, coloration sombre, support déformé, bobine qui frotte, distorsion ou interruption électrique. L’aspect visuel doit être confirmé par un démontage adapté. Une bobine fortement carbonisée ou déformée ne doit pas être simplement ressoudée.

## Particularité du JBL 2265HPL
Le 2265HPL est un transducteur à double bobine mobile (Differential Drive). Il faut suivre le schéma de câblage JBL et ne pas traiter ses bornes comme celles d’un woofer classique à bobine unique. Ne pas ponter, inverser ou réunir des bornes au hasard. Toute mesure individuelle des enroulements doit être faite en identifiant précisément leurs extrémités selon le schéma.

## Décision provisoire
- Connexion externe dessoudée ou fil souple remplaçable, bobine et support intacts : réparation locale envisageable.
- Enroulement interne coupé, bobine brûlée ou support déformé : remplacement de l’ensemble mobile/recone ou du transducteur.
- Aimant, plaques polaires, saladier ou entrefer endommagés : réparation spécialisée ou remplacement complet du transducteur.$lesson$),
(4, 'reparation-remplacement-recone-et-decision-economique',
'4. Réparer, reconditionner ou remplacer : procédure et décision',
$lesson$# Réparer ou remplacer : choisir la bonne intervention

## A. Quand réparer une connexion
Une réparation locale est envisageable si le défaut est clairement limité à une connexion accessible : cosse desserrée, soudure fissurée ou fil souple tressé coupé près d’une borne. Le réparateur doit utiliser une pièce adaptée, une soudure correcte et préserver la flexibilité du fil. Une réparation rigide ou mal positionnée peut casser à nouveau sous les vibrations.

Ne pas tenter de souder directement une extrémité de bobine inaccessible dans l’entrefer. Ne pas ajouter de fil ou de soudure qui pourrait toucher la membrane, le spider ou les parties mobiles.

## B. Quand remplacer la bobine ou effectuer un recone
Si le fil de l’enroulement est coupé à l’intérieur, si la bobine est brûlée, si son support est déformé ou si le frottement persiste, il faut généralement remplacer l’ensemble mobile adapté. Selon le modèle et la disponibilité, le fabricant peut fournir un diaphragme, une bobine ou un kit de recone.

Le recone d’un woofer comprend généralement le remplacement de la membrane, de la bobine mobile et du spider, avec les éléments de collage associés. Le kit exact dépend du modèle. Pour le JBL SRX715/F, le manuel technique indique le transducteur grave 2265HPL et le kit de remplacement de cône C8R2265. Pour le moteur aigu 2431H, il indique le diaphragme de remplacement D8R2431.

Ces références sont des références documentaires : vérifier la compatibilité avec la version exacte, l’authenticité, la disponibilité et les instructions JBL avant de commander.

## C. Grandes étapes d’un recone (atelier spécialisé)
1. Déposer le transducteur du coffret, enceinte hors tension et fils repérés.
2. Photographier et documenter les branchements avant déconnexion.
3. Démonter l’ancien ensemble mobile selon la procédure du fabricant.
4. Nettoyer l’entrefer avec des méthodes et outils adaptés, sans laisser de débris métalliques.
5. Vérifier le saladier, l’aimant, les plaques polaires et les surfaces d’appui.
6. Positionner le nouvel ensemble et centrer la bobine dans l’entrefer à l’aide des cales/outils prévus.
7. Respecter les adhésifs, temps de prise, ordre de montage et consignes du kit.
8. Refaire les connexions et contrôler l’absence de court-circuit ou de circuit ouvert.
9. Vérifier le mouvement sans frottement selon la méthode du fabricant.
10. Effectuer les essais acoustiques à faible niveau, puis les contrôles progressifs avec matériel adapté.

Le centrage est critique. Une bobine mal centrée frotte contre l’entrefer et peut être détruite dès les premiers essais. Le recone n’est pas une première réparation à improviser sans formation, outillage et kit adapté.

## D. Quand remplacer le transducteur complet
Remplacer le transducteur complet si :
- l’aimant ou le circuit magnétique est fissuré, déplacé ou fortement endommagé ;
- le saladier est déformé ;
- l’entrefer ne peut pas être nettoyé ou remis en état ;
- les pièces adaptées sont indisponibles ;
- le reconditionnement a échoué ou n’offre pas de fiabilité suffisante.

Pour la SRX715, rechercher un transducteur strictement compatible avec la configuration, l’impédance, la sensibilité, la puissance, les dimensions, les caractéristiques acoustiques et le câblage d’origine. Un haut-parleur « 15 pouces, 8 Ω » n’est pas automatiquement un remplacement convenable.

## E. Quand envisager une enceinte neuve
Une enceinte complète neuve n’est justifiée que si plusieurs éléments majeurs sont endommagés, si le coffret est structurellement compromis, si les pièces ne sont plus disponibles ou si le coût total de remise en état et le risque dépassent raisonnablement la valeur d’un remplacement. Si seul le transducteur grave est défectueux, il n’est généralement pas nécessaire de remplacer toute l’enceinte.

## F. Validation après intervention
- Vérifier les connexions et la polarité selon le schéma.
- Vérifier la position Passive/Bi-Amp et la configuration de l’amplificateur.
- Contrôler la résistance continue hors tension.
- Faire un essai progressif à faible niveau, sans distorsion ni bruit mécanique.
- Tester séparément les voies lorsque la procédure et l’équipement le permettent.
- Documenter les pièces remplacées, mesures avant/après, essais et résultat.
- En cas de doute, arrêter l’essai et confier le transducteur à un atelier spécialisé.

## Fiche de décision économique
Comparer :
1. prix du kit ou du transducteur ;
2. main-d’œuvre et consommables ;
3. transport et disponibilité des pièces ;
4. risque d’échec et garantie de réparation ;
5. valeur et état général de l’enceinte.

Choisir la réparation la plus fiable et économiquement cohérente, pas simplement la moins chère.$lesson$)
) AS lesson(position, slug, title, content_md)
ON CONFLICT (slug) DO UPDATE
SET title = EXCLUDED.title,
    content_md = EXCLUDED.content_md,
    position = EXCLUDED.position,
    is_published = TRUE;

COMMIT;
