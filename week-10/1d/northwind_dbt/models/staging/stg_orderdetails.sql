SELECT
    CAST(orderdetailid AS integer) AS order_detail_id,
    CAST(orderid AS integer)       AS order_id,
    CAST(productid AS integer)     AS product_id,
    CAST(quantity AS integer)      AS quantity
FROM {{ source('bronze', 'orderdetails') }}