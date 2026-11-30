SELECT
    CAST(orderid AS integer)      AS order_id,
    CAST(customerid AS integer)   AS customer_id,
    CAST(employeeid AS integer)   AS employee_id,
    CAST(orderdate AS timestamp)  AS order_date,
    CAST(shipperid AS integer)    AS shipper_id
FROM {{ source('bronze', 'orders') }}