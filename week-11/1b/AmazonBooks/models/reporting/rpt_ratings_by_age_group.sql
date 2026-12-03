SELECT
    u.age_group,
    u.gender,
    COUNT(*)                   AS n_ratings,
    ROUND(AVG(f.rating), 2)    AS avg_rating
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_users') }} u USING (user_id)
GROUP BY u.age_group, u.gender