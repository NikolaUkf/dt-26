SELECT
    DATE_TRUNC('month', d.date)::date AS sales_month,
    COUNT(DISTINCT f.order_id)        AS order_count,
    ROUND(SUM(f.revenue), 2)          AS total_revenue
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.date)
ORDER BY sales_month