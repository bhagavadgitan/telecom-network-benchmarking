WITH tata_6453_neighbors AS (

    SELECT as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 6453

    UNION

    SELECT as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 6453
),

tata_4755_neighbors AS (

    SELECT as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 4755

    UNION

    SELECT as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 4755
),

shared AS (

    SELECT neighbor_as
    FROM tata_6453_neighbors

    INTERSECT

    SELECT neighbor_as
    FROM tata_4755_neighbors
)

SELECT COUNT(*) AS shared_neighbors
FROM shared;