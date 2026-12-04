# Place Laurier — due-diligence EDA for Marché Nordique Capital

**420-977-VA · AI Development Project · Sprint 1 · Data Analyst**
Vanier College · LEA.EU Data Science & AI · Instructor: Steve Ataky, Ph.D.
Author: **Konstantinos Nikopoulos** · Submitted: Sat 5 Dec 2026 · Individual submission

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