# Investigating Netflix Movies — Exploratory Data Analysis (Python)

An exploratory data analysis (EDA) project built in **Python (Pandas & Matplotlib)** on **DataCamp DataLab**, investigating the 1990s movie catalog on Netflix to support a nostalgic-content production company.

---

## Key Results

| Metric | Value | Detail |
| :--- | :--- | :--- |
| **Total Records Analyzed** | **4,812** | 4,677 movies & 135 TV shows |
| **1990s Movies Subset** | **183** | Movies released between 1990 and 1999 |
| **Most Frequent Duration (Mode)** | **94 min** | Most common runtime among 1990s movies |
| **Short Action Movies (< 90 min)** | **7** | **14.6%** of the 48 Action movies from the 1990s |

---

## Methodology

1. **Data Filtering:** Subsetted `netflix_data.csv` using compound boolean masks to isolate movies (`type == "Movie"`) released between `1990` and `1999` (183 titles).
2. **Modal Duration Analysis:** Computed the statistical mode of the `duration` column via `.mode()[0]` to identify **94 minutes** as the most frequent movie length in the 1990s.
3. **Genre & Runtime Segmentation:** Filtered the 1990s subset for `genre == "Action"` and `duration < 90`, identifying **7 short Action movies**.

---

## Files Included

- [`Investigating_Netflix_Movies.ipynb`](./Investigating_Netflix_Movies.ipynb) — Jupyter Notebook with complete Python code and outputs
- [`netflix_data.csv`](./netflix_data.csv) — Netflix catalog dataset (4,812 rows × 11 columns)
- [`redpopcorn.jpg`](./redpopcorn.jpg) — Visual header asset used in the notebook
- [`Certificado_Investigating_Netflix_Movies.pdf`](./Certificado_Investigating_Netflix_Movies.pdf) — DataCamp project completion certificate
- [`Relatorio_Projeto_Python_Netflix_DataCamp.docx`](./Relatorio_Projeto_Python_Netflix_DataCamp.docx) — Project Report (PT)
