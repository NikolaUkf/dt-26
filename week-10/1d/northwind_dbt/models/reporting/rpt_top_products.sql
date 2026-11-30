SELECT
    p.product_name,
    p.category_name,
    SUM(f.quantity)          AS units_sold,
    ROUND(SUM(f.revenue), 2) AS total_revenue
FROM {{ ref('fact_orderdetails') }} f
JOIN {{ ref('dim_product') }} p ON p.product_id = f.product_id
GROUP BY p.product_name, p.category_name
ORDER BY total_revenue DESC