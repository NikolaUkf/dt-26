WITH bounds AS (
    SELECT
        MIN(CAST(rated_at AS date)) AS d_min,
        MAX(CAST(rated_at AS date)) AS d_max
    FROM {{ ref('stg_ratings') }}
)
SELECT
    CAST(d AS date)                  AS date_day,
    EXTRACT(year FROM d)::int        AS year,
    EXTRACT(quarter FROM d)::int     AS quarter,
    EXTRACT(month FROM d)::int       AS month,
    TO_CHAR(d, 'FMMonth')            AS month_name,
    EXTRACT(isodow FROM d)::int      AS day_of_week,
    TO_CHAR(d, 'FMDay')              AS day_name,
    EXTRACT(isodow FROM d) IN (6, 7) AS is_weekend
FROM bounds,
     generate_series(d_min, d_max, interval '1 day') AS d