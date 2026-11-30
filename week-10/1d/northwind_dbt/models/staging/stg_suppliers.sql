SELECT
    CAST(supplierid AS integer) AS supplier_id,
    suppliername                AS supplier_name,
    contactname                 AS contact_name,
    city,
    country
FROM {{ source('bronze', 'suppliers') }}