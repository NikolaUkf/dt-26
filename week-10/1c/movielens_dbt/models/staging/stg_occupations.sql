SELECT DISTINCT
    CAST(id AS integer) AS occupation_id,
    name                AS occupation_name
FROM {{ source('bronze', 'occupations') }}