WITH targets(company, asn) AS (
    VALUES
        ('Tata Communications', 6453),
        ('Tata Communications', 4755),
        ('Airtel', 9498),
        ('Jio', 55836)
),

neighbor_relationships AS (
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
    GROUP BY company, neighbor_as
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
),

role_counts AS (
    SELECT
        company,
        relationship_role,
        COUNT(*) AS unique_neighbors
    FROM classified_neighbors
    GROUP BY company, relationship_role
),

company_totals AS (
    SELECT
        company,
        SUM(unique_neighbors) AS total_neighbors
    FROM role_counts
    GROUP BY company
)

SELECT
    r.company,
    r.relationship_role,
    r.unique_neighbors,
    t.total_neighbors,
    ROUND(
        100.0 * r.unique_neighbors / t.total_neighbors,
        2
    ) AS percentage
FROM role_counts r
JOIN company_totals t
    ON r.company = t.company
ORDER BY
    r.company,
    r.relationship_role;