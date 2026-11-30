SELECT
    CAST(shipperid AS integer) AS shipper_id,
    shippername                AS shipper_name,
    phone
FROM {{ source('bronze', 'shippers') }}