WITH tata_neighbors AS (

    SELECT 6453 AS tata_asn, as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 6453

    UNION

    SELECT 6453 AS tata_asn, as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 6453

    UNION

    SELECT 4755 AS tata_asn, as2 AS neighbor_as
    FROM as_relationships
    WHERE as1 = 4755

    UNION

    SELECT 4755 AS tata_asn, as1 AS neighbor_as
    FROM as_relationships
    WHERE as2 = 4755
)

SELECT
    tata_asn,
    COUNT(DISTINCT neighbor_as) AS unique_direct_neighbors
FROM tata_neighbors
GROUP BY tata_asn
ORDER BY tata_asn;