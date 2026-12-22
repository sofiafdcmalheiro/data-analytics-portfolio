# AdventureWorks — Data Quality Audit, Analytical Modeling & Sales Analysis (T-SQL)

An end-to-end **Microsoft SQL Server (T-SQL)** data engineering and analytics project built on the **AdventureWorks** relational database. The project covers contact data quality auditing, schema optimization, building a semantic layer of BI views, and multi-year revenue trend analysis (2012–2014).

---

## Project Highlights

| Metric | Value | Detail |
| :--- | :--- | :--- |
| **Records Audited** | **19,972** | `Person.Person` contact audit |
| **Overall Completeness** | **98.59%** | Only **1.41%** missing critical fields |
| **Analytical Views Built** | **5 Views** | Customer profile, product hierarchy & sales summary |
| **T-SQL Deliverables** | **10 Scripts** | Data quality, DDL optimization, views & CTE analysis |

---

## Key Findings

- **Contact Data Quality:** Auditing 19,972 person records showed strong overall completeness (**98.59%**). `LastName` accounted for the largest gap (**4.76%** missing), while `PhoneNumber` (**0.15%**) and `EmailAddress` (**0.19%**) were nearly complete.
- **BI Semantic Layer:** Built clean, reusable SQL views unifying customer contact validation, product hierarchy (`Product → Subcategory → Category`), and a 6-table `vw_SalesSummary` with `NetRevenue` and geographic dimensions.
- **Revenue Decline Detection:** Used CTEs and conditional pivoting across 2012–2014 sales data to flag products experiencing consecutive year-over-year revenue decline.

---

## Script Inventory

| File | Phase | Description |
| :--- | :--- | :--- |
| [`1.sql`](./1.sql) | Part 1 — Audit | Identifies contacts missing email/phone (`NULL` or empty) and detects duplicate email addresses |
| [`2.sql`](./2.sql) | Part 1 — Optimization | Optimizes `ModifiedDate` column type (`ALTER COLUMN` to `DATE NULL`) in `BusinessEntityAddress` |
| [`3.sql`](./3.sql) | Part 1 — Denormalization | Creates `unified_person_view` integrating person, email, and phone using `ROW_NUMBER()` for latest records |
| [`4.sql`](./4.sql) | Part 1 — Scoring | Calculates missing-value percentages per field, `missing_data_person_view`, and record-level `CompletenessPct` |
| [`vw_CustomerProfile.sql`](./vw_CustomerProfile.sql) | Part 2 — Modeling | Creates `dbo.vw_CustomerProfile` filtering active customers with all 4 critical contact fields valid |
| [`vw_ProductHierarchy.sql`](./vw_ProductHierarchy.sql) | Part 2 — Modeling | Creates `dbo.vw_ProductHierarchy` joining Product → Subcategory → Category via `LEFT JOIN` |
| [`vw_SalesSummary.sql`](./vw_SalesSummary.sql) | Part 2 — Modeling | Creates central 6-table `dbo.vw_SalesSummary` view with `NetRevenue`, geography, and product hierarchy |
| [`part 3.sql`](./part%203.sql) | Part 3 — Analysis | Multi-year (2012–2014) CTE & conditional pivot analysis detecting consecutive revenue-declining products |
| [`vw_SalesSummary - ultimo.sql`](./vw_SalesSummary%20-%20ultimo.sql) | Validation | Final verification query for `dbo.vw_SalesSummary` |
| [`vw_SQLsql.sql`](./vw_SQLsql.sql) | Validation | Quality-control sampling (`TOP 100`) on `Sales.vw_SalesSummary` |
| [`Relatorio_Projeto_SQL_AdventureWorks.docx`](./Relatorio_Projeto_SQL_AdventureWorks.docx) | Documentation | Full Executive & Technical Report (PT) |
