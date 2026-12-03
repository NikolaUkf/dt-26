SELECT
    user_id,
    isbn,
    CAST(rated_at AS date) AS date_day,
    rated_at,
    rating
FROM {{ ref('stg_ratings') }}