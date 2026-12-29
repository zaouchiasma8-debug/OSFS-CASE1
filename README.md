# OSFS – CASE 1 : expertise indépendante de la reproductibilité

## 1. Objectif et contributions

Déterminer quelles affirmations du Northbridge Institute et du Westhaven Centre sur le marquage EpCAM et la viabilité (cancer colorectal, images simulées) sont soutenues par les données.

| Membre | Contribution |
|---|---|
| Étudiant A | Git/GitHub, organisation, documentation, grille FAIR |
| Étudiant B | Analyse IHC |
| Étudiant C | Immunofluorescence et comptage vivant/mort |
| Étudiant D | Contrôle qualité et analyse Python |

## 2. Méthodes et preuves

Logiciel : Fiji, ImageJ 2.18.0 / 1.54p, Java 21.0.13.

**IHC.** Neuf images analysées. Colour Deconvolution (H DAB) pour séparer le marquage brun DAB de l’hématoxyline, image Colour_2, seuil unique 0–135, mesure de la fraction de surface sur l’image entière. Le seuil 135 a été choisi pour détecter le marquage brun en limitant le bruit de fond et les noyaux bleus. Les mesures exportées ont été faites manuellement. Rôle des groupes : IHC_NEG 01–03, contrôles sans anticorps primaire, pour vérifier un marquage non spécifique ou un bruit de fond ; IHC_POS 01–03, CCR non traité avec anti-EpCAM ; IHC_TRT 01–03, CCR traité avec anti-EpCAM.

Test du seuil sur IHC_POS_01 : T = 75 : 41,52 % ; T = 135 : 52,83 % ; T = 150 : 55,55 %. La surface détectée augmente avec le seuil ; 135 a été retenu comme équilibre entre la détection du DAB et l’exclusion du fond et des noyaux bleus. La mesure à T = 75 porte sur 1 468 272 pixels au lieu de 1 482 752 (image entière).

Preuves : [mesures](results/fiji_ihc.csv), [test des seuils](results/ihc_method_test.csv), [captures du seuil](results/captures/), [images et masques](results/proofs/), [macro](results/ihc_macro.ijm), [empreintes SHA-256](results/images_sha256.txt). Dans l’export, « pos 2 orig tiff » désigne IHC_POS_02 et « (1) » une copie téléchargée.

**Immunofluorescence.** Split Channels, canal rouge, intensité moyenne sur l’image entière, sans binarisation. [Mesures](results/IF/fiji_if.csv), [captures](results/IF/).

**Vivant/mort.** Split Channels, seuil 80–255 (Dark background), Analyze Particles, taille minimale 200 px², objets de bordure exclus. Quatre tableaux : [avant vivants](results/viability/VIAB_BEFORE_live.csv), [avant morts](results/viability/VIAB_BEFORE_dead.csv), [après vivants](results/viability/VIAB_AFTER_live.csv), [après morts](results/viability/VIAB_AFTER_dead.csv). [Captures et contours](results/viability/), [test de la taille minimale](results/viability/test_taille_min.csv).

## 3. Évaluation FAIR et qualité des données

Grille : [FAIR_grid.md](FAIR_grid.md).

| Problème dans measurements_raw.csv | Décision | Conséquence |
|---|---|---|
| Valeur manquante : Northbridge, IHC_NEG_02 | Retirée, sans imputation | Northbridge négatif : n = 2 |
| Valeur de 140 % : Westhaven, IHC_TRT_03 | Retirée (impossible) | Westhaven traité : n = 2 |
| Ligne en double : Northbridge, IHC_NEG_01 | Une conservée | Effectif non gonflé |
| Ligne en double : Westhaven, IHC_NEG_02 | Une conservée | Effectif non gonflé |

Effectifs : 34 lignes avant nettoyage, 30 après. Le fichier brut est conservé intact. [Données nettoyées](results/measurements_clean.csv), [comparaison complète](results/comparison_all.csv).

## 4. Résultats

### IHC : surface DAB moyenne en % (n)

| Équipe | Négatif | Positif | Traité | Diminution relative |
|---|---|---|---|---|
| Indépendante | 0,0004 (3) | 52,66 (3) | 25,76 (3) | 51,08 % |
| Northbridge | 0,00 (2) | 40,82 (3) | 9,77 (3) | 76,06 % |
| Westhaven | 0,0012 (3) | 55,51 (3) | 28,80 (2) | 48,12 % |

![Comparaison IHC](results/figures/ihc_comparison.png)

### Immunofluorescence : mean_red (0–255)

| Condition | Indépendante | Northbridge (binarisé) | Westhaven |
|---|---|---|---|
| Négatif | 1,58 | 0,00 | 1,58 |
| Positif | 64,05 | 135,57 | 64,05 |
| Traité | 28,81 | 42,19 | 28,81 |

### Viabilité apparente

| Équipe | Avant : vivants / morts | Avant (%) | Après : vivants / morts | Après (%) |
|---|---|---|---|---|
| Indépendante | 52 / 5 | 91,23 | 28 / 27 | 50,91 |
| Northbridge | 52 / 5 | 91,23 | 28 / 27 | 50,91 |
| Westhaven | 52 / 1 | 98,11 | 24 / 22 | 52,17 |

![Viabilité apparente](results/figures/viability_comparison.png)

Synthèses : [IHC](results/ihc_summary.csv), [viabilité](results/viability_summary.csv).

## 5. Verdict scientifique

| Affirmation | Verdict du groupe | Justification et preuve |
|---|---|---|
| Northbridge : disparition presque complète du signal | À COMPLÉTER | À COMPLÉTER |
| Northbridge : la fluorescence binarisée confirme la baisse d’intensité | À COMPLÉTER | À COMPLÉTER |
| Westhaven : le signal IHC résiduel est important | À COMPLÉTER | À COMPLÉTER |
| Westhaven : le filtre de 1000 px² élimine des éléments non cellulaires | À COMPLÉTER | À COMPLÉTER |

## 6. Limites

- Images simulées ; les images IHC et IF traitées sont des dérivés numériques et non des acquisitions indépendantes.
- Les champs ne sont pas des réplicats biologiques ; un seul champ par condition en IF et en viabilité ; aucun test statistique.
- La fraction de surface représente la partie de l’image détectée comme marquée ; elle ne mesure pas la quantité de protéine EpCAM.
- La comparaison des groupes exige les mêmes conditions de coloration et d’acquisition et les mêmes paramètres ; les résultats peuvent varier avec l’intensité de la coloration, le bruit de fond et le seuil.
- Les résultats dépendent du seuil (IHC) et de la taille minimale (comptage).

## 7. Reproduction

1. Images sources : [images/](images/) ; rapports : [Northbridge](NORTHBRIDGE_REPORT.md), [Westhaven](WESTHAVEN_MEMO.md) ; [export brut](measurements_raw.csv).
2. Mesures : [fiji_results.csv](fiji_results.csv), selon les paramètres de la section 2.
3. Exécuter [analysis_starter.ipynb](analysis_starter.ipynb) depuis la racine du dépôt (ou dans Colab en téléversant les deux CSV). [Versions](results/python_versions.txt).

## 8. Assistance IA

Claude (Anthropic) a aidé à : établir le plan de travail, fournir les commandes et une macro Fiji, vérifier les mesures et les captures, recadrer et masquer les captures, convertir les images, corriger et réexécuter le notebook (intégration des données nettoyées, graphiques), reformuler l’interprétation du notebook et assembler ce README. Les membres du groupe doivent vérifier ces éléments et restent responsables des conclusions.
