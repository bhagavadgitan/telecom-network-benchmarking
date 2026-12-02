# Telecom Network Benchmarking

### An AS-Level Connectivity Analysis of Tata Communications, Airtel, and Jio Using PostgreSQL

A data analytics project that explores and compares the Internet connectivity structures of **Tata Communications, Airtel, and Jio** using real-world routing relationship data from [CAIDA](https://www.caida.org/).

The project demonstrates how raw Internet routing data can be prepared, stored, analyzed, and transformed into meaningful comparative insights using PostgreSQL.

![PostgreSQL](https://img.shields.io/badge/SQL-PostgreSQL-blue?logo=postgresql)
![Data Analytics](https://img.shields.io/badge/Project-Data%20Analytics-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)

---

## Project Overview

The Internet is not one single network. It is a collection of thousands of independently operated networks that connect and exchange traffic with one another.

This project explores one question:

> **How does Tata Communications' Internet network connectivity compare with Airtel and Jio?**

To investigate this, I used CAIDA's Autonomous System (AS) Relationships dataset and PostgreSQL to analyze the direct connections and relationship structures of the three telecom companies.

The analysis focuses on **network connectivity structure**—how many other networks a company is connected to, what kinds of relationships it has, and which connections it shares with or maintains independently of its competitors.

## Understanding the Network

### What is an Autonomous System (AS)?

An **Autonomous System (AS)** is a group of IP networks and routers managed by a single organization under a common routing policy.

For example, Tata Communications operates networks identified by Autonomous System Numbers (ASNs), including:

| Company | Autonomous System Number |
|---|---|
| Tata Communications | AS6453, AS4755 |
| Airtel | AS9498 |
| Jio | AS55836 |

An ASN is a unique number used to identify an autonomous system in Internet routing.

### How do Autonomous Systems connect?

Autonomous Systems connect to one another to exchange Internet traffic. These connections are commonly described through three relationship types:

- **Provider–Customer:** One network provides connectivity to another, typically in exchange for payment.
- **Peer–Peer:** Two networks exchange traffic between their respective customers, usually without paying each other for that traffic.
- **Customer–Provider:** A network purchases Internet connectivity from another network.

These relationships help describe the structure of the Internet at the AS level.

### Understanding the CAIDA relationship data

CAIDA provides inferred AS relationships in a structured format. Each relationship record identifies two ASNs and the relationship between them.

In the CAIDA dataset used here:

| Relationship value | Meaning |
|---|---|
| `-1` | AS1 is the provider of AS2 |
| `0` | AS1 and AS2 are peers |
| `1` | AS1 is the customer of AS2 |

A **direct neighbor** is another AS that has a recorded relationship with the company's AS. In this project, direct neighbors include provider, peer, and customer relationships.

This means that a network with more direct neighbors has more recorded direct AS-level connections in this dataset. It does not automatically mean that the network is faster or better.

## Data and Repository Structure

The project materials are organized into four main sections. Each section represents a stage in the data analytics workflow, from obtaining the original dataset to presenting the final findings.

```text
telecom-network-benchmarking/
│
├── README.md
│
├── Raw Data/
│   └── 20261101.as-rel2.txt
│
├── Processed Data/
│   └── 20261101.as-rel2-clean.txt
│
├── SQL Scripts/
│   ├── Phase 1/
│   │   └── phase1_analysis.sql
│   ├── Phase 2/
│   │   └── phase2_analysis.sql
│   ├── Phase 3/
│   │   └── phase3_analysis.sql
│   ├── Phase 4/
│   │   └── phase4_analysis.sql
│   └── Phase 5/
│       └── phase5_analysis.sql
│
└── Reports/
    ├── P1_Output/
    ├── P2_Output/
    ├── P3_Output/
    ├── P4_Output/
    ├── P5_Output/
    │
    ├── BarCharts/
    │   ├── direct_neighbor_connectivity.png
    │   ├── peer_connectivity_percentage.png
    │   └── exclusive_direct_neighbors.png
    │
    └── Final_Benchmarking_Report.pdf
```

### 1. Raw Data

This section contains the **original CAIDA Series-2 AS Relationships data**, extracted from the downloaded compressed dataset.

The raw data is retained as the source dataset for the project. It contains the original relationship records and CAIDA metadata, including comment or header lines beginning with `#`.

Keeping the raw data separate allows the analysis to be traced back to its original source.

**Dataset:** CAIDA AS Relationships Serial-2  
**Snapshot:** November 1, 2026  
**Original file:** `20261101.as-rel2.txt`

### 2. Processed Data

This section contains the prepared dataset used for PostgreSQL analysis.

The original data was cleaned by:

- Removing metadata and comment lines beginning with `#`.
- Keeping only the AS relationship records.
- Retaining the relationship fields required for analysis.
- Preparing the data in a consistent pipe-delimited format for database import.

The processed dataset contains the AS relationship information used in the project, including the two ASNs, relationship type, and source field.

Approximately **680,178 records** were imported into PostgreSQL.

The processed data is the bridge between the original CAIDA dataset and the SQL analysis.

### 3. SQL Scripts

This section contains the SQL commands used to explore, analyze, compare, and validate the network relationships.

The scripts use the imported AS relationship table to calculate direct connectivity, relationship composition, peer connectivity, shared neighbors, and exclusive neighbors.

The analysis includes:

- Counting unique direct neighbors for Tata Communications, Airtel, and Jio.
- Comparing Tata Communications' AS6453 and AS4755 individually.
- Identifying neighbors shared between Tata's two ASNs.
- Examining provider, peer, and customer relationship composition.
- Comparing peer connectivity across the three companies.
- Identifying shared peer networks.
- Finding direct neighbors connected to Tata but not directly connected to Airtel or Jio.
- Comparing exclusive direct neighbors.
- Calculating peer connectivity percentages.
- Validating counts and relationships using SQL.

The SQL scripts contain the actual queries used to produce the analytical results. They are intended to make the project transparent and reproducible.

### 4. Reports

This section contains the outputs and final documentation of the project.

It brings together the results generated from the SQL analysis and presents them in a form that is easier to understand and communicate.

The section includes:

- **Final query results:** The output of the SQL queries used to support the analysis.
- **Visualizations:** Three charts generated from PostgreSQL query results.
- **Final report:** A consolidated benchmarking report explaining the analysis, findings, and limitations.

The reports connect the SQL work to the final conclusions, allowing readers to review both the numerical evidence and its interpretation.

## Analytical Overview

The analysis was conducted as a continuous comparison of the three companies' AS-level connectivity structures.

First, I established the direct connectivity baseline by counting the unique AS neighbors of each company. Tata Communications was analyzed using both AS6453 and AS4755 together, while also examining the two Tata ASNs individually. Their overlapping neighbors were identified to avoid double-counting when calculating Tata's combined connectivity.

Next, I examined the composition of these connections. The relationship records were classified into provider, peer, and customer categories to understand how each company's direct neighbors were distributed across different relationship types.

The analysis then focused on peer connectivity. I counted each company's peer ASNs, calculated peer connectivity percentages, and identified peer networks shared between Tata Communications and its competitors. This helped distinguish Tata's shared peer relationships from those not recorded as peer relationships with Airtel or Jio.

Finally, I compared the networks' shared and exclusive direct neighbors. This identified the ASNs directly connected to Tata but not directly connected to either competitor, as well as the direct neighbors of Airtel and Jio that were not directly connected to Tata.

Together, these comparisons provide a structured view of the three companies' connectivity differences in the selected CAIDA snapshot.

## Key Findings

| Metric | Tata Communications | Airtel | Jio |
|---|---:|---:|---:|
| Unique direct neighbors | 1,418 | 1,736 | 212 |
| Peer ASNs | 78 | 770 | 5 |
| Peer connectivity | 5.50% | 44.35% | 2.36% |
| Exclusive direct neighbors | 799 | 1,111 | 81 |

**Key observation:** Airtel had the highest direct-neighbor count and peer connectivity percentage in this snapshot. Tata Communications had 1,418 unique direct neighbors, including 799 that were not directly connected to Airtel or Jio.

These findings describe the recorded AS-level connectivity structure—not overall Internet performance.

## Visual Insights

### Direct Neighbor Connectivity

The number of unique AS networks directly connected to each company.

![Direct Neighbor Connectivity](results/charts/direct_neighbor_connectivity.png)

### Peer Connectivity

The percentage of each company's unique direct neighbors that have a peer relationship.

![Peer Connectivity Percentage](results/charts/peer_connectivity_percentage.png)

### Exclusive Direct Neighbors

The number of AS networks directly connected to exactly one of the three companies.

![Exclusive Direct Neighbors](results/charts/exclusive_direct_neighbors.png)

## Technology Stack

| Technology | Purpose |
|---|---|
| CAIDA | Source of Internet AS relationship data |
| PostgreSQL | Data storage, querying, and analysis |
| pgAdmin 4 | Database management and SQL execution |
| SQL | Data exploration, aggregation, comparison, and validation |

## Reproducing the Analysis

1. Download the CAIDA AS Relationships Serial-2 dataset.
2. Extract the downloaded compressed file.
3. Prepare the processed dataset by removing metadata and retaining the AS relationship records.
4. Create the PostgreSQL database and relationship table.
5. Import the processed data.
6. Execute the SQL scripts.
7. Review the query results, charts, and final report.

**Dataset source:** [CAIDA AS Relationships Serial-2](https://data.caida.org/datasets/as-relationships/serial-2/)

The original raw dataset is not included in this repository. Obtain it directly from CAIDA and follow its applicable access and usage terms.

## Limitations

This project analyzes inferred AS-level relationships from a **single CAIDA snapshot**.

It does not measure:

- Internet speed
- Latency
- Bandwidth
- Traffic volume
- Packet loss
- Network reliability
- Overall network performance

The results should therefore be interpreted as a comparison of **network connectivity structure**, not as a ranking of network quality.

## Conclusion

This project demonstrates how a large real-world Internet routing dataset can be transformed into structured analytical insights using PostgreSQL.

From the original CAIDA data to the processed records, SQL analysis, visualizations, and final report, the project covers a practical data analytics workflow and provides a reproducible comparison of Tata Communications, Airtel, and Jio at the AS level.
