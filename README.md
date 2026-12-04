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