SELECT DISTINCT
    CAST(TO_CHAR(order_date, 'YYYYMMDD') AS integer) AS date_id,
    CAST(order_date AS date)                         AS date,
    EXTRACT(YEAR FROM order_date)::int               AS year,
    EXTRACT(QUARTER FROM order_date)::int            AS quarter,
    EXTRACT(MONTH FROM order_date)::int              AS month,
    TRIM(TO_CHAR(order_date, 'Month'))               AS month_name,
    EXTRACT(DAY FROM order_date)::int                AS day
FROM {{ ref('stg_orders') }}