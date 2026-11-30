SELECT
    CAST(employeeid AS integer) AS employee_id,
    lastname AS last_name,
    firstname AS first_name,
    CAST(CAST(birthdate AS timestamp) AS date) AS birth_date
FROM {{ source('bronze', 'employees') }}