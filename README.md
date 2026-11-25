# Sprint-1---Data-Analyst

## Place Laurier — Due-diligence EDA for Marché Nordique Capital 
## 420-977-VA · AI Development Project · LEA.EU Data Science & AI ·  
## Sprint window: Tuesday 24 November → Saturday 5 December 2026 · Formative (pass / revise)

### 1. The situation 
Marché Nordique Capital (MNC), a Montréal investment firm, is considering a significant stake in Place 
Laurier, a Québec online marketplace where 1 200 third-party sellers sell to consumers across the province. 
Place Laurier can either ship orders itself (« fulfillment = seller ») or through Laurier's own warehouse (« 
laurier »). MNC's investment committee meets in two weeks and has sent twenty questions. The data room 
contains a raw export of the marketplace back-end: two years of orders (2024–2025), customers, sellers, 
products, order lines, payments and reviews. 
You are the data analyst on the deal team. The committee does not read code: every answer must be backed 
by data, by the right statistical test when a comparison is claimed, and by one chart that a board member 
can read in ten seconds. Your conclusions are written in dollars, days and percentage points — not in p
values. 
Why this sprint exists. A data analyst is hired for three things: turning a vague business question into a 
measurable one, trusting nothing in a raw export, and separating « statistically significant » from « matters 
». This sprint is a full rehearsal of a data-analyst case interview. 

### 2. Learning outcomes (what you must be able to do afterwards) 
- Audit a multi-table export, find its defects, and document every fix in a cleaning log. 
- Build an order-level fact table with SQL and pandas and define KPIs (GMV, AOV, on-time rate, repeat 
rate, retention) precisely. 
- Choose and run the right test for a comparison — Welch t / Mann-Whitney, chi-square with 
confidence intervals, Kruskal-Wallis, Spearman — and always pair it with an effect size (Cohen's d, 
Cliff's δ, risk difference, relative risk). 
- Recognise Simpson's paradox, selection effects and « significant but negligible » results, and explain 
them to a non-technical audience. 
- Write recommendations ranked by impact and effort, and say which data would change the answer. 

### 3. Data 
Seven tables, 75 000 orders, 32 000 customers, 1 200 sellers, 4 000 products, January 2024 to December 
2025. Two ways to access them; both give identical raw tables: 
- CSV files in data/raw/ (customers, sellers, products, orders, order_items, payments, reviews). 
- Neon PostgreSQL, schema laurier_raw, read-only credentials in the course space; copy .env.example to .env and set DATABASE_URL. The helper src/data_access.py (load_tables, sql) handles both. 

#### *Warning.* 
The export is raw. It contains duplicates, placeholder values, impossible timestamps, inconsistent 
labels, orphan records and missing values — at least ten distinct defect types. Any KPI computed before the 
audit is wrong. Finding and documenting these defects is part of the grade. 

#### *Definitions used by the committee.*
- GMV = Σ(unit_price × quantity) + freight on non-cancelled orders
- AOV = GMV ÷ orders ·
- On time = delivered on or before estimated_delivery_date
- Delivery time = delivered_ts − order_purchase_ts (days)
- Approval delay = order_approved_ts − order_purchase_ts (hours)
- Repeat buyer = customer with ≥ 2 non-cancelled orders. 
