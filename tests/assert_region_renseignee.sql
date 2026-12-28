-- Le test échoue si un état n'a pas de région
SELECT state FROM {{ ref('dim_customer') }} WHERE region IS NULL
UNION ALL
SELECT state FROM {{ ref('dim_seller') }} WHERE region IS NULL
