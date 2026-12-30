# Massachusetts General Hospital — Financial & Operational Analysis (Power BI)

An interactive **Microsoft Power BI** solution analyzing the financial and operational performance of **Massachusetts General Hospital (MGH)** from **2011 to 2022**, covering hospital encounters, insurance coverage rates, patient demographics, and clinical procedure costs.

> **[View Live Interactive Power BI Dashboard](https://app.powerbi.com/view?r=eyJrIjoiOTQ5NjRhNDctMGZiZS00OGZlLWFiMzctYzM2ZjdjNzgzY2U1IiwidCI6ImQ1MWRlNTk2LTQ1YTAtNGFhNS1hMGQ4LTQ3ZDFjOTU4YWEzMiIsImMiOjh9)**

---

## Key Metrics (2011–2022)

| Metric | Value | Detail |
| :--- | :--- | :--- |
| **Total Claim Cost** | **$101.51M** | Average **$3,639.68** per encounter |
| **Total Base Cost** | **$3.24M** | Average **$116.18** per encounter |
| **Insurance Coverage Rate** | **30.63%** | **$31.10M** covered by payers |
| **Uncovered Gap** | **$70.42M** | **69.37%** without payer reimbursement |
| **Total Encounters** | **27,891** | Across 6 encounter classes |
| **Unique Patients** | **974** | 50.7% Male \| 49.3% Female |
| **Medical Procedures** | **47,701** | **$105.52M** total procedure base cost |
| **Payers Analyzed** | **10** | Public, private, and uninsured |

---

## Key Executive Insights

- **High Uninsured Cost Share:** Nearly half of total hospital claim costs (**$49.26M**, or **48.5%**) stem from uninsured encounters (`NO_INSURANCE`).
- **Encounter Class Contrast:** *Ambulatory* care accounts for the largest financial volume (**$36.28M**, 35.7% of total cost across 12,537 encounters), while *Urgent Care* has the lowest coverage rate (**13.1%**) and *Inpatient* encounters have the highest average cost (**$7,761** per encounter).
- **Procedure Cost Concentration:** A single procedure — *Electrical cardioversion* — represents **34.0%** of total procedure base costs (**$35.82M**).

---

## Data Model & Architecture

- **Schema:** Star / Snowflake relational model (**5 tables**, **76,577 total records**):
  - **Fact tables:** `encounters` (27,891 rows), `procedures` (47,701 rows)
  - **Dimension tables:** `patients` (974 rows), `payers` (10 rows), `organizations` (1 row)
- **Dashboard Structure (5 Interactive Pages):**
  1. **Encounter Overview** — KPI cards, cost & volume by encounter class, and annual trend combo chart.
  2. **Patients Overview** — Demographic cost segmentation by gender and calculated patient age.
  3. **Payers Overview** — Payer coverage breakdown, county-level geographic map, and cost vs. age scatter plot.
  4. **Procedures Base Cost** — Hierarchical time-series analysis (Year/Quarter/Month/Day) with interactive year slicer.
  5. **Key Influencers** — Root-cause cost diagnostics using Power BI AI Visual (*Decomposition Tree*) and Average Base Cost by Encounter Class analysis.

---

## Files Included

- [`MGH_Healthcare_Cost_Analysis.pbix`](./MGH_Healthcare_Cost_Analysis.pbix) — Complete Power BI Desktop report (data model, DAX, and 5 interactive pages)
- [`Relatorio_Executivo_Massachusetts_General_Hospital.pdf`](./Relatorio_Executivo_Massachusetts_General_Hospital.pdf) — Executive Business Intelligence Report (PT)
- [`Relatorio_Tecnico_PowerBI_Massachusetts_General_Hospital.pdf`](./Relatorio_Tecnico_PowerBI_Massachusetts_General_Hospital.pdf) — Technical Documentation: Data Model, DAX & Visuals (PT)
