SELECT
    CAST(productid AS integer)  AS product_id,
    productname                 AS product_name,
    CAST(supplierid AS integer) AS supplier_id,
    CAST(categoryid AS integer) AS category_id,
    unit,
    CAST(price AS numeric(10,2)) AS price
FROM {{ source('bronze', 'products') }}