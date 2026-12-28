{{ config(materialized='table') }}

SELECT
    o.*,
    p.montant_paye,
    p.type_paiement_principal,
    p.echeances_max,
    r.review_score
FROM {{ ref('fact_orders') }} AS o
LEFT JOIN {{ ref('int_payments_by_order') }} AS p USING (order_id)
LEFT JOIN {{ ref('int_reviews_by_order') }} AS r USING (order_id)