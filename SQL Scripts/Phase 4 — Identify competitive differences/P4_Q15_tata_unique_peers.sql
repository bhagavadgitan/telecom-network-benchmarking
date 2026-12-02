
WITH tata_peers AS (

    -- Tata appears in as1
    SELECT as2 AS peer_as
    FROM as_relationships
    WHERE as1 IN (6453, 4755)
      AND relationship = 0

    UNION

    -- Tata appears in as2
    SELECT as1 AS peer_as
    FROM as_relationships
    WHERE as2 IN (6453, 4755)
      AND relationship = 0

),

competitor_peers AS (

    -- Airtel peers
    SELECT as2 AS peer_as
    FROM as_relationships
    WHERE as1 = 9498
      AND relationship = 0

    UNION

    SELECT as1 AS peer_as
    FROM as_relationships
    WHERE as2 = 9498
      AND relationship = 0

    UNION

    -- Jio peers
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

SELECT COUNT(*) AS tata_unique_peers
FROM tata_peers
WHERE peer_as NOT IN (
    SELECT peer_as
    FROM competitor_peers
);
