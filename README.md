# Coffee Shop Sales Analysis ☕

A data analysis project examining sales performance across 6 coffee shop locations over FY2024, built to demonstrate an end-to-end analytics workflow — from messy raw data to cleaned datasets, formula-driven Excel reporting, and dashboard-ready exports for Power BI and Tableau.

## Project Overview
- **Scope:** 6 locations, 14 products across 3 categories (Beverage, Bakery, Food), Jan 1 – Dec 31, 2024
- **Volume:** 79,218 cleaned line items across ~48,000 orders
- **Total revenue analyzed:** $406,603

## Business Objective
Identify which locations, products, and time periods drive revenue, and surface where staffing, inventory, or marketing changes could improve performance — for example, whether underperforming locations are a traffic problem or a basket-size problem.

## Data
- **Source:** Synthetically generated to model realistic coffee shop POS data (this is a portfolio/practice dataset, not real business data)
- `data/raw/coffee_shop_sales_raw.csv` — raw export, intentionally includes duplicates, inconsistent casing, missing categories, and a few negative price entries to mirror real-world POS exports
- `data/cleaned/coffee_shop_sales_cleaned.csv` — deduplicated, standardized, and validated dataset used for all analysis

## Tools Used
| Tool | Purpose |
|---|---|
| **Python (pandas)** | Data generation, cleaning, validation |
| **Excel** | Ad-hoc exploration, formula-driven KPI summaries, pivot-style breakdowns |
| **Power BI** | Internal-facing interactive dashboard (data + spec provided; see `powerbi/`) |
| **Tableau** | External-facing visual story (data + spec provided; see `tableau/`) |

## Data Cleaning Steps
1. Removed 792 duplicate transaction rows
2. Standardized inconsistent location name casing (e.g. `DOWNTOWN ROASTERY` → `Downtown Roastery`)
3. Corrected 240 negative unit-price entries (data entry errors)
4. Backfilled ~400 missing `category` values by mapping from the product master list

## Key Insights
- **Downtown Roastery led all locations** with $83.9K in revenue, 60% ahead of the lowest-performing location (Harbor View Coffee, $51.4K) — driven primarily by higher order volume, not larger basket sizes (average order value is flat across locations, ~$5.13-$5.15).
- **Beverages drive 56% of revenue** ($227.7K), with Food (23%) and Bakery (21%) roughly splitting the rest — food items carry a much higher price point (Avocado Toast and Breakfast Sandwich are the #1 and #2 products by revenue despite lower unit sales).
- **7-9 AM is the revenue-critical window**, accounting for the three highest-grossing hours of the day — over a third of daily revenue is earned before 10 AM, reinforcing that morning staffing and prep are the highest-leverage operational levers.
- **Day-of-week revenue is remarkably flat** (all days average $5.11-$5.15 per line item), suggesting the business doesn't have a strong weekday/weekend pattern in basket size — growth opportunities are more about driving traffic than changing what people buy.
- **Top 5 products are a mix of categories** — Avocado Toast, Breakfast Sandwich, Mocha, Matcha Latte, and Latte — indicating no single category dominates the best-sellers list, which supports keeping a diversified menu rather than over-indexing on coffee alone.

## Recommendations
1. **Investigate Harbor View Coffee's traffic gap** — since basket size is consistent across locations, the ~$32K annual revenue gap vs. the top location is a footfall problem (location, hours, or marketing), not a menu or pricing problem.
2. **Protect and staff the 7-9 AM window** — this is the highest-revenue period; stockouts or slow service here have outsized impact on daily totals.
3. **Lean into food as a margin/ticket-size lever** — food items already outperform on revenue-per-unit; a modest food-menu expansion could lift average order value across all locations.

## Repository Structure
```
coffee-shop-sales-analysis/
├── README.md                          # This file
├── data/
│   ├── raw/                           # Original, unprocessed export
│   └── cleaned/                       # Cleaned dataset used in all analysis
├── excel/
│   └── coffee_sales_analysis.xlsx     # KPI dashboard + formula-driven pivot summaries
├── powerbi/                           # Power BI-ready data + build notes
├── tableau/                           # Tableau-ready data + build notes
├── images/                            # Exported charts (revenue, trend, mix, heatmap)
├── docs/
│   └── insights_report.md             # Standalone findings & recommendations write-up
└── sql/
    └── queries.sql                    # Example SQL for the same analysis
```

## Excel Workbook (`excel/coffee_sales_analysis.xlsx`)
- **KPI Dashboard** — top-line metrics (total revenue, orders, top location, top product), all formula-driven
- **Location Summary** — SUMIF/COUNTIF-based revenue, orders, and AOV by location, with chart
- **Product Summary** — revenue and units sold by product/category
- **Monthly Trend** — SUMPRODUCT-based monthly revenue with trend chart
- **Transaction Data** — full 79,218-row cleaned dataset as a native Excel Table
- Zero formula errors; all calculations recalculate dynamically if source data changes

## Power BI & Tableau
This project ships the underlying data and a build spec rather than pre-made `.pbix`/`.twbx` files, since those require the respective desktop applications to compile natively. See `powerbi/README.md` and `tableau/README.md` for the exact dashboard layout, fields, and calculated measures to reproduce — plus sample chart exports in each `screenshots/` folder so you can see the intended output.

## How to Reproduce
1. Load `data/cleaned/coffee_shop_sales_cleaned.csv` into Excel, Power BI, or Tableau
2. Excel: open `excel/coffee_sales_analysis.xlsx` directly — all pivots and KPIs are pre-built
3. Power BI / Tableau: follow the build spec in the respective folder's README
