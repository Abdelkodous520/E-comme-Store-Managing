{{ config(materialized='view') }}

SELECT ROUND(SUM(price), 2) AS chiffre_affaires_brl
FROM {{ ref('fact_order_items') }}
WHERE order_status NOT IN ('canceled', 'unavailable')
  AND item_count = 1