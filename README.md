# UPI Payments Analysis (2016–2025)

An end-to-end data analysis project exploring 9 years of India's UPI digital payments growth using real NPCI data.

**Stack:** Python · Pandas · SQLite · Matplotlib · Seaborn · Jupyter Notebook

---

## Key Findings

- 📈 UPI grew **65,000x** in transaction volume from 2016 to 2024 (2.65 Mn → 172,208 Mn transactions)
- 💸 Average transaction value **fell from ₹3,154 to ₹1,242** — signalling shift from bank transfers to everyday micro-payments
- 🦠 COVID-19 (2020) **accelerated** UPI adoption rather than slowing it — contactless payments surged during lockdowns
- 🚀 The Hypergrowth era (Jul 2021–present) accounts for **more transaction volume than all previous eras combined**
- 🏦 Bank participation grew from **21 banks (2016) to 688 banks (2025)**, correlating directly with volume growth

---

## Project Structure
```
upi-payments-analysis/
├── data/
│   ├── raw/                  # Original Kaggle dataset
│   └── processed/            # Cleaned data (clean_upi.csv)
├── notebooks/
│   ├── 01_cleaning.ipynb     # Data cleaning and preparation
│   ├── 02_analysis.ipynb     # SQL queries via SQLite
│   └── 03_visualizations.ipynb  # Charts and visualizations
├── sql/
│   └── analysis.sql          # All SQL queries (10 queries)
├── charts/                   # Exported visualizations
├── README.md
└── requirements.txt
```
---

## Data Source

- **Source:** [Kaggle — UPI Transaction Data](https://www.kaggle.com) mirroring NPCI published statistics
- **Coverage:** April 2016 – August 2025 (113 months)
- **Columns:** Monthly transaction volume, value, bank count, average transaction value

---

## SQL Concepts Demonstrated

| Query | Concept |
|---|---|
| Yearly aggregation | `GROUP BY`, `SUM` |
| Year-on-year growth | `LAG()` window function |
| Rolling 3-month average | `AVG() OVER (ROWS BETWEEN...)` |
| Era-wise comparison | `GROUP BY` + `MIN()` ordering |
| Top 10 months | `DENSE_RANK()` window function |
| Month-on-month change | `LAG()` + arithmetic |
| Cumulative volume | `SUM() OVER (ORDER BY...)` |
| Bank adoption vs volume | Aggregation + derived metric |
| Quarterly ranking | `RANK() OVER (PARTITION BY...)` |
| COVID anomaly detection | `CASE` + date range filtering |

---

## Visualizations

### 1. UPI Growth Timeline (2016–2025)
![UPI Growth](charts/01_upi_growth_timeline.png)

### 2. Year-on-Year Growth %
![YoY Growth](charts/02_yoy_growth.png)

### 3. Average Transaction Value Decline
![Avg Txn Value](charts/03_avg_txn_value.png)

### 4. Era-wise Volume Comparison
![Era Volume](charts/04_era_volume.png)

### 5. COVID Period Analysis
![COVID](charts/05_covid_anomaly.png)

---

## How to Run

```bash
git clone https://github.com/[ojasvimaladkar]/upi-payments-analysis
cd upi-payments-analysis
pip install -r requirements.txt
jupyter notebook
```

Run notebooks in order: `01_cleaning` → `02_analysis` → `03_visualizations`

---

## Author

[Ojasvi Maladkar] — IT Engineering Student, Mumbai  
[LinkedIn](https://www.linkedin.com/in/ojasvi-m-4511a3340) · [GitHub](https://github.com/ojasvimaladkar)