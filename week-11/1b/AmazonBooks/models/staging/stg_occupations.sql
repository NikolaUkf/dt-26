SELECT
    CAST(occupationid AS integer) AS occupation_id,
    TRIM(name)                    AS occupation_name
FROM {{ source('bronze', 'occupations') }}