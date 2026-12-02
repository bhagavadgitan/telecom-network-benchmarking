
WITH targets(company, asn) AS (
    VALUES
        ('Tata Communications', 6453),
        ('Tata Communications', 4755),
        ('Airtel', 9498),
        ('Jio', 55836)
),

company_neighbors AS (

    -- Company appears in as1
    SELECT
        t.company,
        r.as2 AS neighbor_as
    FROM targets t
    JOIN as_relationships r
        ON r.as1 = t.asn

    UNION

    -- Company appears in as2
    SELECT
        t.company,
        r.as1 AS neighbor_as
    FROM targets t
    JOIN as_relationships r
        ON r.as2 = t.asn
),

exclusive_neighbors AS (

    SELECT
        c.company,
        c.neighbor_as
    FROM company_neighbors c
    WHERE NOT EXISTS (
        SELECT 1
        FROM company_neighbors other
        WHERE other.company <> c.company
          AND other.neighbor_as = c.neighbor_as
    )
)

SELECT
    company,
    COUNT(DISTINCT neighbor_as) AS exclusive_direct_neighbors
FROM exclusive_neighbors
GROUP BY company
ORDER BY exclusive_direct_neighbors DESC;
