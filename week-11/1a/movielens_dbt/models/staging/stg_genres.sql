SELECT
    CAST(id AS integer) AS genre_id,
    name                AS genre_name
FROM {{ source('bronze', 'genres') }}