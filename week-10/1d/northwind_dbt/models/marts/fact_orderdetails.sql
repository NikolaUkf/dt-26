SELECT
    od.order_detail_id,
    od.order_id,
    o.customer_id,
    o.employee_id,
    o.shipper_id,
    od.product_id,
    CAST(TO_CHAR(o.order_date, 'YYYYMMDD') AS integer) AS date_id,
    od.quantity,
    p.price                                            AS unit_price,
    od.quantity * p.price                              AS revenue
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }}   o ON o.order_id = od.order_id
JOIN {{ ref('stg_products') }} p ON p.product_id = od.product_id