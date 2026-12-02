WITH targets(company, asn) AS (
    VALUES
        ('Tata Communications', 6453),
        ('Tata Communications', 4755),
        ('Airtel', 9498),
        ('Jio', 55836)
),

neighbor_relationships AS (
    -- Company appears in as1
    SELECT
        t.company,
        r.as2 AS neighbor_as,
        CASE r.relationship
            WHEN -1 THEN 'Customer'
            WHEN  0 THEN 'Peer'
            WHEN  1 THEN 'Provider'
        END AS relationship_role
    FROM targets t
    JOIN as_relationships r
        ON r.as1 = t.asn

    UNION ALL

    -- Company appears in as2
    SELECT
        t.company,
        r.as1 AS neighbor_as,
        CASE r.relationship
            WHEN -1 THEN 'Provider'
            WHEN  0 THEN 'Peer'
            WHEN  1 THEN 'Customer'
        END AS relationship_role
    FROM targets t
    JOIN as_relationships r
        ON r.as2 = t.asn
),

unique_roles AS (
    SELECT DISTINCT
        company,
        neighbor_as,
        relationship_role
    FROM neighbor_relationships
),

neighbor_classification AS (
    SELECT
        company,
        neighbor_as,
        COUNT(*) AS role_count,
        MAX(relationship_role) AS single_role
    FROM unique_roles
    GROUP BY
        company,
        neighbor_as
),

classified_neighbors AS (
    SELECT
        company,
        neighbor_as,
        CASE
            WHEN role_count = 1 THEN single_role
            ELSE 'Multiple roles'
        END AS relationship_role
    FROM neighbor_classification
)

SELECT
    company,
    relationship_role,
    COUNT(*) AS unique_neighbors
FROM classified_neighbors
GROUP BY
    company,
    relationship_role
ORDER BY
    company,
    relationship_role;