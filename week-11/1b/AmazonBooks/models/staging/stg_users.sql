SELECT
    CAST(userid AS integer)       AS user_id,
    TRIM(fname)                   AS first_name,
    TRIM(lname)                   AS last_name,
    CAST(age AS integer)          AS age,
    TRIM(gender)                  AS gender,
    CAST(occupationid AS integer) AS occupation_id,
    CAST(educationid AS integer)  AS education_id
FROM {{ source('bronze', 'users') }}