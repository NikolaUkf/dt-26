SELECT
    CAST(userid AS integer)     AS user_id,
    TRIM(isbn)                  AS isbn,
    CAST(rating AS integer)     AS rating,
    CAST(datetime AS timestamp) AS rated_at
FROM {{ source('bronze', 'ratings') }}