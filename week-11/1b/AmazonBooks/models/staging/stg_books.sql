WITH cleaned AS (
    SELECT
        TRIM(isbn)                                   AS isbn,
        NULLIF(NULLIF(TRIM(title), ''), '#NÁZOV?')   AS title,
        NULLIF(TRIM(author), '')                     AS author,
        CASE WHEN year ~ '^\d{4}$'
              AND CAST(year AS integer) BETWEEN 1000 AND EXTRACT(year FROM now())
             THEN CAST(year AS integer) END          AS release_year,
        NULLIF(TRIM(publisher), '')                  AS publisher,
        ROW_NUMBER() OVER (PARTITION BY TRIM(isbn) ORDER BY _loaded_at) AS rn
    FROM {{ source('bronze', 'books') }}
)
SELECT isbn, title, author, release_year, publisher
FROM cleaned
WHERE rn = 1