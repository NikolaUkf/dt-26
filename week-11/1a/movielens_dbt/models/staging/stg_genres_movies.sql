SELECT
    CAST(genre_id AS integer) AS movie_id,
    CAST(movie_id AS integer) AS genre_id
FROM {{ source('bronze', 'genres_movies') }}