SELECT
    CAST(id AS integer)            AS user_id,
    CAST(age AS integer)           AS age,
    gender,
    CAST(occupation_id AS integer) AS occupation_id,
    zip_code
FROM {{ source('bronze', 'users') }}