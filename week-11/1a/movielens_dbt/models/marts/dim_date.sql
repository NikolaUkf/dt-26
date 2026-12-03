SELECT DISTINCT
    CAST(TO_CHAR(rated_at, 'YYYYMMDD') AS integer) AS date_id,
    CAST(rated_at AS date)                         AS date,
    EXTRACT(YEAR FROM rated_at)::int               AS year,
    EXTRACT(MONTH FROM rated_at)::int              AS month,
    TO_CHAR(rated_at, 'Month')                     AS month_name,
    EXTRACT(DAY FROM rated_at)::int                AS day,
    EXTRACT(QUARTER FROM rated_at)::int            AS quarter,
    EXTRACT(ISODOW FROM rated_at)::int             AS day_of_week
FROM {{ ref('stg_ratings') }}