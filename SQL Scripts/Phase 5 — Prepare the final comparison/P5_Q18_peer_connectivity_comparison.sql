
WITH targets(company, asn) AS (
    VALUES
        ('Tata Communications', 6453),
        ('Tata Communications', 4755),
        ('Airtel', 9498),
        ('Jio', 55836)
),

peer_neighbors AS (

    -- Company appears in as1
    SELECT
        t.company,
        r.as2 AS peer_as
    FROM targets t
    JOIN as_relationships r
        ON r.as1 = t.asn
    WHERE r.relationship = 0

    UNION

    -- Company appears in as2
    SELECT
        t.company,
        r.as1 AS peer_as
    FROM targets t
    JOIN as_relationships r
        ON r.as2 = t.asn
    WHERE r.relationship = 0
)

SELECT
    company,
    COUNT(DISTINCT peer_as) AS unique_peer_networks
FROM peer_neighbors
GROUP BY company
ORDER BY unique_peer_networks DESC;
