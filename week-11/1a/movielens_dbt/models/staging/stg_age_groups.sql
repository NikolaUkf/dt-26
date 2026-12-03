SELECT
    CAST(id AS integer) AS age_group_id,
    name                AS age_group_name
FROM {{ source('bronze', 'age_group') }}