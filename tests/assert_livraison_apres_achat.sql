-- Le test échoue si la requête renvoie des lignes
SELECT order_id
FROM {{ ref('stg_orders') }}
WHERE CAST(order_delivered_customer_date AS TIMESTAMP)
    < CAST(order_purchase_timestamp AS TIMESTAMP)
