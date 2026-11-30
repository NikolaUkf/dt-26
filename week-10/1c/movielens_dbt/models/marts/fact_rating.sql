SELECT
    r.rating_id,
    r.user_id,
    r.movie_id,
    CAST(TO_CHAR(r.rated_at, 'YYYYMMDD') AS integer) AS date_id,
    (EXTRACT(HOUR FROM r.rated_at)::int * 10000
     + EXTRACT(MINUTE FROM r.rated_at)::int * 100
     + EXTRACT(SECOND FROM r.rated_at)::int)         AS time_id,
    r.rating,
    r.rated_at
FROM {{ ref('stg_ratings') }} r