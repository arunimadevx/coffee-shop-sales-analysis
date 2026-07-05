# Tableau — Build Spec

A native `.twbx` isn't included here — it has to be compiled inside Tableau Desktop/Public, which isn't available in this environment. Everything needed to rebuild it in ~10 minutes is below, plus sample chart exports in `screenshots/` showing the intended output.

## Data Source
Connect to `coffee_shop_sales_cleaned.csv` (same file as `data/cleaned/` in the project root) via **Connect → Text File**.

## Suggested Calculated Fields
```
Avg Order Value = SUM([line_total]) / COUNTD([order_id])
Revenue Share % = SUM([line_total]) / TOTAL(SUM([line_total]))
```

## Suggested Dashboard ("Coffee Shop Performance Story")
1. **Sheet 1 — Revenue by Location**: horizontal bar, sorted descending, colored by revenue
2. **Sheet 2 — Monthly Trend**: line chart, date on columns, SUM(line_total) on rows
3. **Sheet 3 — Category Mix**: pie or treemap of revenue by category
4. **Sheet 4 — Location × Day-of-Week Heatmap**: highlight table, location on rows, day-of-week on columns, color by revenue
5. **Dashboard**: combine all four sheets with a location filter action (click a bar in Sheet 1 to filter the rest)
6. **Story**: 3-4 story points walking through Overview → Location Performance → Product Mix → Recommendations

## Publishing
Once built, publish to **Tableau Public** and link it from the main project README — an interactive, clickable dashboard is far more compelling in a portfolio than a static screenshot.

## Sample Exports
`screenshots/` contains the matplotlib-generated chart equivalents (revenue by location, monthly trend, category mix, top products, hourly revenue, location × day-of-week heatmap) so you can see the intended visuals even without opening Tableau.
