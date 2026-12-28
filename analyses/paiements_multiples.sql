SELECT order_id, COUNT(*) AS nb_paiements
FROM {{ source('olist_raw', 'order_payments') }}
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY nb_paiements DESC