SELECT
    order_id,
    SUM(payment_value) AS montant_paye,
    COUNT(*) AS nb_paiements,
    MAX(payment_installments) AS echeances_max,
    arg_max(payment_type, payment_value) AS type_paiement_principal
FROM {{ ref('stg_order_payments') }}
GROUP BY order_id
