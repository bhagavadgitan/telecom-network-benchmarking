
WITH targets(company, asn) AS (
    VALUES
        ('Tata Communications', 6453),
        ('Tata Communications', 4755),
        ('Airtel', 9498),
        ('Jio', 55836)
),

raw_neighbors AS (

    -- Company appears in as1
    SELECT
        t.company,
        r.as2 AS neighbor_as,
        CASE r.relationship
            WHEN -1 THEN 'Customer'
            WHEN 0 THEN 'Peer'
            WHEN 1 THEN 'Provider'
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
            WHEN 0 THEN 'Peer'
            WHEN 1 THEN 'Customer'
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
    FROM raw_neighbors
),

classified_neighbors AS (
    SELECT
        company,
        neighbor_as,
        CASE
            WHEN COUNT(*) = 1 THEN MAX(relationship_role)
            ELSE 'Multiple roles'
        END AS relationship_role
    FROM unique_roles
    GROUP BY company, neighbor_as
),

unique_connectivity AS (

    -- Tata neighbors absent from both competitors
    SELECT
        'Tata-only' AS comparison_group,
        t.neighbor_as,
        t.relationship_role
    FROM classified_neighbors t
    WHERE t.company = 'Tata Communications'
      AND NOT EXISTS (
          SELECT 1
          FROM classified_neighbors c
          WHERE c.company IN ('Airtel', 'Jio')
            AND c.neighbor_as = t.neighbor_as
      )

    UNION ALL

    -- Airtel neighbors absent from Tata
    SELECT
        'Airtel-only' AS comparison_group,
        a.neighbor_as,
        a.relationship_role
    FROM classified_neighbors a
    WHERE a.company = 'Airtel'
      AND NOT EXISTS (
          SELECT 1
          FROM classified_neighbors t
          WHERE t.company = 'Tata Communications'
            AND t.neighbor_as = a.neighbor_as
      )

    UNION ALL

    -- Jio neighbors absent from Tata
    SELECT
        'Jio-only' AS comparison_group,
        j.neighbor_as,
        j.relationship_role
    FROM classified_neighbors j
    WHERE j.company = 'Jio'
      AND NOT EXISTS (
          SELECT 1
          FROM classified_neighbors t
          WHERE t.company = 'Tata Communications'
            AND t.neighbor_as = j.neighbor_as
      )
)

SELECT
    comparison_group,
    relationship_role,
    COUNT(*) AS unique_neighbors
FROM unique_connectivity
GROUP BY comparison_group, relationship_role
ORDER BY comparison_group, relationship_role;
