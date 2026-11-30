SELECT
    CAST(id AS integer)           AS movie_id,
    title,
    CAST(release_year AS integer) AS release_year
FROM {{ source('bronze', 'movies') }}