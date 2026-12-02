
WITH company_neighbors AS (

    -- Tata: company ASN appears in as1
    SELECT 'Tata Communications' AS company, as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 IN (6453, 4755)

    UNION

    -- Tata: company ASN appears in as2
    SELECT 'Tata Communications' AS company, as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 IN (6453, 4755)

    UNION

    -- Airtel: company ASN appears in as1
    SELECT 'Airtel' AS company, as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 9498

    UNION

    -- Airtel: company ASN appears in as2
    SELECT 'Airtel' AS company, as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 9498

    UNION

    -- Jio: company ASN appears in as1
    SELECT 'Jio' AS company, as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 55836

    UNION

    -- Jio: company ASN appears in as2
    SELECT 'Jio' AS company, as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 55836
)

SELECT
    company,
    COUNT(DISTINCT neighbor_as) AS unique_direct_neighbors
FROM company_neighbors
GROUP BY company
ORDER BY unique_direct_neighbors DESC;