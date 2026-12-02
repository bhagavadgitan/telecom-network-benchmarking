
WITH tata_neighbors AS (

    -- Tata appears in as1
    SELECT as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 IN (6453, 4755)

    UNION

    -- Tata appears in as2
    SELECT as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 IN (6453, 4755)

),

competitor_neighbors AS (

    -- Airtel neighbors
    SELECT 'Airtel' AS company, as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 9498

    UNION

    SELECT 'Airtel' AS company, as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 9498

    UNION

    -- Jio neighbors
    SELECT 'Jio' AS company, as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 55836

    UNION

    SELECT 'Jio' AS company, as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 55836

),

competitor_unique_neighbors AS (

    SELECT DISTINCT c.company, c.neighbor_as
    FROM competitor_neighbors c
    WHERE NOT EXISTS (
        SELECT 1
        FROM tata_neighbors t
        WHERE t.neighbor_as = c.neighbor_as
    )

)

SELECT
    company,
    COUNT(*) AS unique_direct_neighbors_not_connected_to_tata
FROM competitor_unique_neighbors
GROUP BY company
ORDER BY company;
