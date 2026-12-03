SELECT
    d.year,
    d.month,
    d.month_name,
    COUNT(*)                AS n_ratings,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_date') }} d USING (date_day)
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month