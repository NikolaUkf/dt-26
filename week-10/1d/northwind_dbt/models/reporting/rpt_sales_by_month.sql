SELECT
    DATE_TRUNC('month', d.order_date)   AS order_month,
    COUNT(DISTINCT f.order_id)          AS order_count,
    SUM(f.quantity)                     AS items_sold,
    ROUND(SUM(f.total_price), 2)        AS revenue
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.order_date)