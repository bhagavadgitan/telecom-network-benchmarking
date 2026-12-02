WITH tata_peers AS (
    SELECT as2 AS peer_as
    FROM as_relationships
    WHERE as1 IN (6453, 4755)
      AND relationship = 0

    UNION

    SELECT as1 AS peer_as
    FROM as_relationships
    WHERE as2 IN (6453, 4755)
      AND relationship = 0
),
airtel_peers AS (
    SELECT as2 AS peer_as
    FROM as_relationships
    WHERE as1 = 9498
      AND relationship = 0

    UNION

    SELECT as1 AS peer_as
    FROM as_relationships
    WHERE as2 = 9498
      AND relationship = 0
),
jio_peers AS (
    SELECT as2 AS peer_as
    FROM as_relationships
    WHERE as1 = 55836
      AND relationship = 0

    UNION

    SELECT as1 AS peer_as
    FROM as_relationships
    WHERE as2 = 55836
      AND relationship = 0
)
SELECT peer_as
FROM tata_peers
INTERSECT
SELECT peer_as
FROM airtel_peers
INTERSECT
SELECT peer_as
FROM jio_peers
ORDER BY peer_as;