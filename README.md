# Place Laurier — due-diligence EDA for Marché Nordique Capital

**420-977-VA · AI Development Project · Sprint 1 · Data Analyst**
Vanier College · LEA.EU Data Science & AI · Instructor: Steve Ataky, Ph.D.
Author: **Konstantinos Nikopoulos** · Due: Mon 7 Dec 2026 · Individual submission

Marché Nordique Capital (MNC) is evaluating an investment in Place Laurier, a Québec online marketplace
(32,000 customers, 1,200 sellers, 75,000 orders, Jan 2024 – Dec 2025). This repository audits the raw export,
builds an order-level fact table, answers the investment committee's 20 questions with a statistical test and an
effect size each, and turns the results into ranked recommendations.

## Headline findings

| | Finding | Q |
| --- | --- | --- |
| Growth | GMV +25.7 % in 2025 (8.06 → 10.13 M$); +1.9 %/month after removing seasonality | 1 |
| Delivery | 70.5 % on time; remote regions 31–43 %. Region-specific promises would reach 92–95 % everywhere | 12, 13 |
| Satisfaction | Late orders get 2.2 stars vs 4.2 on time; 66 % vs 11 % give 1–2 stars | 19 |
| Cancellations | Orders approved after 48 h are cancelled 6.2× more often (21 % vs 3.4 %) | 16 |
| Seller risk | The 3rd-largest seller has delivered ~100 % of orders late since July 2025 | 11 |
| Acquisition | BIENVENUE10 customers come back 11.7 points less often than organic customers | 7 |
| Fulfilment | Simpson's paradox: Laurier fulfilment looks slower overall but is faster in all 14 regions | 14 |
| BNPL | The "+274 $ basket" of Paiement en 4 is eligibility selection (≥ 150 $), not a real effect | 18 |

Full scorecard, 11 ranked recommendations and limitations: section 6 of the notebook.

## Repository layout

```
├── README.md                     ← this file
├── environment.yml               ← conda environment (Python 3.12 + requirements.txt)
├── requirements.txt
├── .env.example                  ← copy to .env and set DATABASE_URL (optional)
├── data/
│   ├── raw/                      ← the 7 raw CSV files, as received
│   ├── cleaning_log.csv          ← written by the notebook (section 2)
│   └── processed/                ← fact_orders.parquet, written by the notebook (git-ignored)
├── notebooks/
│   └── eda_place_laurier.ipynb   ← the analysis: audit → fact table → EDA → 20 questions → synthesis
├── sql/
│   ├── schema.sql                ← Postgres DDL for schema laurier_raw
│   ├── eda_queries_examples.sql  ← starter queries from the course
│   └── eda_queries.sql           ← my five audit / EDA queries (run in the notebook appendix)
├── src/
│   ├── data_access.py            ← load_tables() / sql(): same tables from CSV or Postgres
│   └── load_to_neon.py           ← loads the CSVs into Neon
├── docs/
│   └── executive_summary.pdf     ← one-page summary for the investment committee
└── tests/
    └── test_data_quality.py      ← sanity tests on the raw files
```

## How to reproduce

Tested on Windows with Anaconda and Python 3.12.

1. **Create the environment** (Anaconda Prompt, from the repository root):
   ```bat
   conda env create -f environment.yml
   conda activate laurier
   python -m ipykernel install --user --name laurier --display-name "Python (laurier)"
   ```
2. **Check the raw files:** `python -m pytest -q tests` → 3 passed, 2 skipped (the skipped tests need the instructor's ground truth).
3. **Optional — Postgres.** Without a database the notebook reads the CSV files, with identical results.
   I used my own Neon project, loaded with the course script:
   ```powershell
   $env:DATABASE_URL = 'postgresql://USER:PASSWORD@HOST.neon.tech/DBNAME?sslmode=require'
   python src/load_to_neon.py
   ```
   Then copy `.env.example` to `.env` and set the same URL with the `+psycopg` driver:
   `DATABASE_URL=postgresql+psycopg://USER:PASSWORD@HOST.neon.tech/DBNAME?sslmode=require`.
   `python src/data_access.py` should print `source: Neon PostgreSQL (laurier_raw)`.
4. **Run the analysis:** open `notebooks/eda_place_laurier.ipynb` with the *Python (laurier)* kernel and run all cells,
   or headless: `jupyter nbconvert --to notebook --execute --inplace notebooks/eda_place_laurier.ipynb`.
   The notebook stops on an `assert` if any reconciliation check fails. A full run takes about two minutes.

## Definitions

- **GMV** = Σ (unit_price × quantity) + freight on non-cancelled orders (status not `canceled` / `unavailable`), from cleaned order lines.
- **AOV** = GMV ÷ number of sale orders with a value.
- **On time** = delivered on or before `estimated_delivery_date`; defined only for delivered orders.
- **Repeat buyer** = customer with ≥ 2 non-cancelled orders. **Cohort** = month of the first non-cancelled order.

## Data cleaning summary

35 checks were run and 15 defect types handled (full log in `data/cleaning_log.csv` and the notebook appendix), including
300 duplicate orders, 500 duplicate order lines (one a near-duplicate), 25 placeholder prices of 99 999 $, 40 zero quantities,
30 negative freights, 50 deliveries before shipment, 150 orders without payment, 60 reviews on cancelled orders, category and
city spelling variants, 800 missing postal codes, and an unreliable `signup_date`. Cleaning lowers GMV by 2.9 M$ (−13.7 %).
The fact table reconciles to the cent with the cleaned order lines and with the course's example SQL.

## Personal data and Law 25

The `customers` table contains personal information: customer identifier, city, postal FSA (first three characters of the
postal code) and language preference. In this project:

- the data was used only for this course analysis, on my own machine and a private Neon database;
- every chart and table is **aggregated** (by region, category, cohort or segment); no customer-level row is published in the
  notebook outputs, the report or the dashboard;
- postal FSA and language were not used in any output; city was used only to correct spelling variants;
- the database credentials are kept in `.env`, which is excluded from the repository by `.gitignore`.

## Use of AI tools

I used Claude (Anthropic) as a coding and writing assistant. Every AI-assisted code cell is marked
`# AI-assisted (Claude) — reviewed and adapted by Konstantinos Nikopoulos`, and every AI-assisted answer is marked in its heading.
AI help covered: the cleaning and fact-table code, the statistics helper functions, the chart code,
and assisting with the organization and writing of the 20 questions answers and sections of the synthesis. I ran every cell, checked the numbers against the outputs, and can explain each line of code.

## Limitations

The data is observational: findings on BIENVENUE10, approval delay, Paiement en 4 and weekend/Q4 delivery are associations
that need experiments before they are relied on. GMV is not revenue (no commissions, discounts or returns), reviews cover
70 % of delivered orders, and two years of data give only two seasonal cycles. Details in notebook section 6.4.
