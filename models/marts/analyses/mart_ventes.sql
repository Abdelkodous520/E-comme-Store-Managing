{{ config(materialized='table') }}

-- Une ligne par article vendu
SELECT
    f.order_id,
    f.order_item_id,
    d.date_day AS date_achat,
    p.category_name_en AS categorie,
    c.region,
    c.state AS etat,
    f.price AS chiffre_affaires,
    f.freight_value AS frais_livraison
FROM {{ ref('fact_order_items') }} AS f
LEFT JOIN {{ ref('dim_date') }} AS d ON f.date_achat_key = d.date_key
LEFT JOIN {{ ref('dim_product') }} AS p ON f.product_key = p.product_key
LEFT JOIN {{ ref('dim_customer') }} AS c ON f.customer_key = c.customer_key
WHERE f.order_status NOT IN ('canceled', 'unavailable')
  AND f.item_count = 1