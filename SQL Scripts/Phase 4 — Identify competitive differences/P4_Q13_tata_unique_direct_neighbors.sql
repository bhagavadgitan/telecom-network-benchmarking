
WITH all_direct_neighbors AS (

    -- Tata Communications: company appears in as1
    SELECT DISTINCT as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 IN (6453, 4755)

    UNION

    -- Tata Communications: company appears in as2
    SELECT DISTINCT as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 IN (6453, 4755)

),

competitor_neighbors AS (

    -- Airtel and Jio: company appears in as1
    SELECT as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 IN (9498, 55836)

    UNION

    -- Airtel and Jio: company appears in as2
    SELECT as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 IN (9498, 55836)

),

tata_unique_neighbors AS (

    SELECT neighbor_as
    FROM all_direct_neighbors

    EXCEPT

    SELECT neighbor_as
    FROM competitor_neighbors

)

SELECT COUNT(*) AS tata_unique_direct_neighbors
FROM tata_unique_neighbors;
