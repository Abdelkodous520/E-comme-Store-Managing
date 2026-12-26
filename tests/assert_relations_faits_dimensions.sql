-- Le test échoue si une clé d'un fait n'existe pas dans sa dimension
SELECT 'fact_orders.customer_key' AS relation
FROM {{ ref('fact_orders') }} AS f
LEFT JOIN {{ ref('dim_customer') }} AS d ON f.customer_key = d.customer_key
WHERE f.customer_key IS NOT NULL AND d.customer_key IS NULL
UNION ALL
SELECT 'fact_order_items.customer_key' AS relation
FROM {{ ref('fact_order_items') }} AS f
LEFT JOIN {{ ref('dim_customer') }} AS d ON f.customer_key = d.customer_key
WHERE f.customer_key IS NOT NULL AND d.customer_key IS NULL
UNION ALL
SELECT 'fact_order_items.product_key' AS relation
FROM {{ ref('fact_order_items') }} AS f
LEFT JOIN {{ ref('dim_product') }} AS d ON f.product_key = d.product_key
WHERE f.product_key IS NOT NULL AND d.product_key IS NULL
UNION ALL
SELECT 'fact_order_items.seller_key' AS relation
FROM {{ ref('fact_order_items') }} AS f
LEFT JOIN {{ ref('dim_seller') }} AS d ON f.seller_key = d.seller_key
WHERE f.seller_key IS NOT NULL AND d.seller_key IS NULL
UNION ALL
SELECT 'fact_payments.customer_key' AS relation
FROM {{ ref('fact_payments') }} AS f
LEFT JOIN {{ ref('dim_customer') }} AS d ON f.customer_key = d.customer_key
WHERE f.customer_key IS NOT NULL AND d.customer_key IS NULL
UNION ALL
SELECT 'fact_reviews.customer_key' AS relation
FROM {{ ref('fact_reviews') }} AS f
LEFT JOIN {{ ref('dim_customer') }} AS d ON f.customer_key = d.customer_key
WHERE f.customer_key IS NOT NULL AND d.customer_key IS NULL
UNION ALL
SELECT 'fact_orders.date_achat_key' AS relation
FROM {{ ref('fact_orders') }} AS f
LEFT JOIN {{ ref('dim_date') }} AS d ON f.date_achat_key = d.date_key
WHERE f.date_achat_key IS NOT NULL AND d.date_key IS NULL
UNION ALL
SELECT 'fact_orders.date_livraison_key' AS relation
FROM {{ ref('fact_orders') }} AS f
LEFT JOIN {{ ref('dim_date') }} AS d ON f.date_livraison_key = d.date_key
WHERE f.date_livraison_key IS NOT NULL AND d.date_key IS NULL
UNION ALL
SELECT 'fact_orders.date_estimee_key' AS relation
FROM {{ ref('fact_orders') }} AS f
LEFT JOIN {{ ref('dim_date') }} AS d ON f.date_estimee_key = d.date_key
WHERE f.date_estimee_key IS NOT NULL AND d.date_key IS NULL
UNION ALL
SELECT 'fact_order_items.date_achat_key' AS relation
FROM {{ ref('fact_order_items') }} AS f
LEFT JOIN {{ ref('dim_date') }} AS d ON f.date_achat_key = d.date_key
WHERE f.date_achat_key IS NOT NULL AND d.date_key IS NULL
UNION ALL
SELECT 'fact_payments.date_achat_key' AS relation
FROM {{ ref('fact_payments') }} AS f
LEFT JOIN {{ ref('dim_date') }} AS d ON f.date_achat_key = d.date_key
WHERE f.date_achat_key IS NOT NULL AND d.date_key IS NULL
UNION ALL
SELECT 'fact_reviews.review_date_key' AS relation
FROM {{ ref('fact_reviews') }} AS f
LEFT JOIN {{ ref('dim_date') }} AS d ON f.review_date_key = d.date_key
WHERE f.review_date_key IS NOT NULL AND d.date_key IS NULL
