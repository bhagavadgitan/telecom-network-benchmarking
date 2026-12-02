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
),

shared_peers AS (
    SELECT peer_as FROM tata_peers
    INTERSECT
    SELECT peer_as FROM jio_peers
)

SELECT COUNT(*) AS shared_peer_networks
FROM shared_peers;