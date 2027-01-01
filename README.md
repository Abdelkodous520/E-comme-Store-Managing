# Pilotage de la marketplace Olist

Projet de fin du module BI, Master IA 2026, Faculté des Sciences Semlalia (Université Cadi Ayyad).

**Équipe :** Ettaifi Abdelkodous, Maouloua Abderrazak

## Objectif

Aider la direction d'une place de marché à piloter ses ventes, ses livraisons et la satisfaction de ses clients :

- quelles catégories et quelles régions font le chiffre d'affaires ;
- comment se passent les livraisons ;
- les retards sont-ils associés à de moins bonnes notes ;
- quels vendeurs concentrent les ventes et comment varient les montants payés.

## Architecture

```
CSV Olist --(Python)--> DuckDB (raw) --(dbt)--> staging -> intermediate -> marts --(CSV)--> Power BI
```

| Couche | Contenu |
|---|---|
| `staging` | Un modèle par fichier source |
| `intermediate` | Paiements et avis ramenés à une ligne par commande |
| `marts/dimensions` | `dim_date`, `dim_customer`, `dim_product`, `dim_seller` |
| `marts/facts` | `fact_orders`, `fact_order_items`, `fact_payments`, `fact_reviews` |
| `marts/analyses` | `mart_commandes_synthese`, `mart_ventes` |
| `marts/kpis` | Valeurs de référence des KPI |

## Installation

Prérequis : Python, Git et Power BI Desktop.

```powershell
git clone https://github.com/Abdelkodous520/E-comme-Store-Managing.git
cd E-comme-Store-Managing
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install dbt-core==1.12.6 dbt-duckdb==1.11.0
```

## Données

Télécharger le jeu de données [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) et placer les 9 fichiers CSV dans `Data/raw/`. Ils ne sont pas versionnés.

## Configuration dbt

Ajouter ce profil dans `~/.dbt/profiles.yml` :

```yaml
my_project:
  target: dev
  outputs:
    dev:
      type: duckdb
      path: warehouse.duckdb
```

## Exécution

Depuis la racine du projet :

```powershell
python scripts/load_data.py     # charge les CSV dans le schéma raw
dbt debug                       # vérifie la connexion
dbt build                       # seed, modèles et tests
python scripts/export_csv.py    # exporte les tables dans exports/
dbt docs generate
dbt docs serve                  # documentation et graphe de dépendances
```

Fermer les autres connexions à `warehouse.duckdb` avant de lancer ces commandes.

## Tests

`dbt build` exécute les tests d'unicité et de non-nullité des clés, les relations entre faits et dimensions, la présence d'une région pour chaque client et vendeur, et une règle métier : aucune livraison avant la date d'achat.

## Tableau de bord

Le rapport Power BI (`projet_olist_v2.pbix`) lit les fichiers du dossier `exports/`. À l'ouverture sur une autre machine, adapter les chemins des sources, choisir les paramètres régionaux « Anglais (États-Unis) », puis actualiser.

Pages : Ventes, Livraison, Satisfaction, Vendeurs et paiements, Conclusion.

## Principaux choix de nettoyage et de calcul

- Les commandes `canceled` et `unavailable` sont exclues des indicateurs commerciaux.
- Le chiffre d'affaires est la somme des prix des articles, hors frais de livraison.
- Les délais et retards portent sur les commandes `delivered` disposant des dates nécessaires.
- Le délai est calculé à la seconde près, puis exprimé en jours.
- Pour la synthèse par commande, seul l'avis le plus récent est conservé. Les KPI globaux d'avis portent sur toutes les lignes.
- Le type de paiement principal d'une commande est celui du montant le plus élevé.

## Sources et licences

| Source | Usage | Licence |
|---|---|---|
| [Olist, Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) | Données principales | CC BY-NC-SA 4.0 |
| [IBGE, grandes régions](https://www.ibge.gov.br/apps/quadrogeografico/pdf/qg_2025_010_GrandReg.pdf) | Seed `etat_region.csv` : état vers région | Conditions de réutilisation à vérifier |

Seed IBGE : récupéré le 28/12/2026, saisi au format état, région, avec les noms de régions traduits en anglais.

Les données Olist sont anonymisées. Aucune ré-identification n'est tentée.

## Limites

- Les données couvrent 2016 à 2018 et les premiers et derniers mois sont incomplets.
- Un avis porte sur la commande entière : il ne peut pas être attribué précisément à un vendeur ou à un produit.
- Les liens observés (retard et note, échéances et montant) sont des associations, pas des preuves de cause.
- Le tableau de bord est alimenté par des exports CSV, à relancer après chaque mise à jour.

## Usage de l'IA générative

L'assistant Claude (Anthropic) a été utilisé pour le diagnostic du dépôt, la proposition et la correction de modèles SQL, de tests et de scripts Python, les formules DAX, des conseils sur le tableau de bord et la rédaction de ce README.

## Contributions individuelles

| Membre | Contribution |
|---|---|
| Ettaifi Abdelkodous | Réalisation du schéma dimensionnel et création du tableau de bord |
| Maouloua Abderrazak | Proposition des KPI et de la base dimensionnelle |