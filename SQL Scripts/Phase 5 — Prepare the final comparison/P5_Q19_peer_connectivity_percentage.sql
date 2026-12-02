
WITH targets(company, asn) AS (
    VALUES
        ('Tata Communications', 6453),
        ('Tata Communications', 4755),
        ('Airtel', 9498),
        ('Jio', 55836)
),

all_neighbors AS (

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

peer_neighbors AS (

    -- Peer relationship, company appears in as1
    SELECT
        t.company,
        r.as2 AS peer_as
    FROM targets t
    JOIN as_relationships r
        ON r.as1 = t.asn
    WHERE r.relationship = 0

    UNION

    -- Peer relationship, company appears in as2
    SELECT
        t.company,
        r.as1 AS peer_as
    FROM targets t
    JOIN as_relationships r
        ON r.as2 = t.asn
    WHERE r.relationship = 0
),

neighbor_counts AS (
    SELECT
        company,
        COUNT(DISTINCT neighbor_as) AS total_neighbors
    FROM all_neighbors
    GROUP BY company
),

peer_counts AS (
    SELECT
        company,
        COUNT(DISTINCT peer_as) AS total_peers
    FROM peer_neighbors
    GROUP BY company
)

SELECT
    n.company,
    n.total_neighbors,
    p.total_peers,
    ROUND(
        p.total_peers * 100.0 / n.total_neighbors,
        2
    ) AS peer_percentage
FROM neighbor_counts n
JOIN peer_counts p
    ON n.company = p.company
ORDER BY peer_percentage DESC;
