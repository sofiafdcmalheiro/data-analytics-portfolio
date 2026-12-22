# Analytical SQL Projects — DataCamp Portfolio (PostgreSQL)

A collection of three practical **PostgreSQL** business case studies completed on **DataCamp DataLab**, demonstrating analytical SQL across B2B wholesale retail, nonprofit impact evaluation, and university public health research.

---

## Projects Overview

### 1. Analyzing Motorcycle Part Sales ([`01_Analyzing_Motorcycle_Part_Sales.sql`](./01_Analyzing_Motorcycle_Part_Sales.sql))
- **Goal:** Analyze monthly **Wholesale net revenue** (total sales minus payment fees) across product lines and 3 warehouses (*Central*, *North*, *West*) from June to August 2021.
- **SQL Concepts:** `EXTRACT(MONTH FROM ...)`, `CASE` expressions, aggregation (`SUM`), filtering, and multi-column sorting.
- **Key Insights:**
  - Total Wholesale net revenue reached **$159,640.08** across 48 product-line/month/warehouse combinations.
  - **Central** warehouse led with **$78,855.67 (49.4%)**, followed by **North** (**$58,065.50 / 36.4%**) and **West** (**$22,718.91 / 14.2%**).
  - *Frame & body* and *Suspension & traction* generated nearly half of total revenue, with the single highest peak in *Engine* at the Central warehouse in August (**$9,528.71**).

---

### 2. Impact Analysis of GoodThought NGO Initiatives ([`02_Impact_Analysis_GoodThought_NGO.sql`](./02_Impact_Analysis_GoodThought_NGO.sql))
- **Goal:** Explore the GoodThought NGO relational database (2010–2023) across `assignments`, `donations`, and `donors` to identify:
  1. The **Top 5 funded assignments** by donor type.
  2. The **highest-impact assignment** in each geographic region.
- **SQL Concepts:** Multi-table `JOIN`s, Common Table Expressions (CTEs), Window Functions (`ROW_NUMBER() OVER (PARTITION BY ...)`), and ranking.
- **Key Insights:**
  - Top-funded initiative: `Assignment_3033` in the *East* region (**$3,840.66** from Individual donors), followed by `Assignment_300` (*West*, **$3,133.98** from Organizations).
  - Identified top-scoring impact initiatives (up to **10.0 / 10**) across all 4 audited regions.

---

### 3. Analyzing Students' Mental Health ([`03_Analyzing_Students_Mental_Health.sql`](./03_Analyzing_Students_Mental_Health.sql))
- **Goal:** Investigate whether length of stay impacts mental health scores among **201 international university students** — measuring depression (`PHQ-9`), social connectedness (`SCS`), and acculturative stress (`ASISS`).
- **SQL Concepts:** Filtering, `GROUP BY`, `COUNT`, `ROUND(AVG(...), 2)`, and ordered aggregation.
- **Key Insights:** Quantified average mental health indicators by years of stay, providing a structured empirical view of how international students' wellbeing evolves over time.

---

## Documentation

- [`Relatorio_Projetos_SQL_DataCamp.docx`](./Relatorio_Projetos_SQL_DataCamp.docx) — Consolidated Executive & Technical Report covering all 3 PostgreSQL projects (PT)
