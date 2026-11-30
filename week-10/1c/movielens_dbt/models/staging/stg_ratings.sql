SELECT
    CAST(id AS integer)         AS rating_id,
    CAST(user_id AS integer)    AS user_id,
    CAST(movie_id AS integer)   AS movie_id,
    CAST(rating AS integer)     AS rating,
    CAST(rated_at AS timestamp) AS rated_at
FROM {{ source('bronze', 'ratings') }}
WHERE user_id IS NOT NULL AND movie_id IS NOT NULL