SELECT
    CAST(customerid AS integer) AS customer_id,
    customername AS customer_name,
    contactname AS contact_name,
    address,
    city,
    postalcode AS postal_code,
    country
FROM {{ source('bronze', 'customers') }}