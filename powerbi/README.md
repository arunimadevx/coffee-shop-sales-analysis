# Power BI — Build Spec

A native `.pbix` isn't included here — it has to be compiled inside Power BI Desktop, which isn't available in this environment. Everything needed to rebuild it in ~10 minutes is below, plus sample chart exports in `screenshots/` showing the intended output.

## Data Source
Load `coffee_shop_sales_cleaned.csv` (same file as `data/cleaned/` in the project root) via **Get Data → Text/CSV**.

## Suggested Data Model
Single flat table is sufficient at this volume, but for a cleaner model, split into:
- `Sales` (fact): order_id, date, hour, location, product, unit_price, quantity, line_total
- `Locations` (dim): location, city
- `Products` (dim): product, category
- `Calendar` (date table, marked as the official Power BI date table for time intelligence)

## Suggested Measures (DAX)
```
Total Revenue = SUM(Sales[line_total])
Total Orders = DISTINCTCOUNT(Sales[order_id])
Avg Order Value = DIVIDE([Total Revenue], [Total Orders])
Revenue MoM % = DIVIDE([Total Revenue] - CALCULATE([Total Revenue], DATEADD(Calendar[date], -1, MONTH)), CALCULATE([Total Revenue], DATEADD(Calendar[date], -1, MONTH)))
```

## Suggested Dashboard Pages
1. **Overview** — KPI cards (Total Revenue, Total Orders, AOV) + revenue-by-location bar chart + monthly trend line chart
2. **Location Deep Dive** — location slicer + revenue by category, top products, hourly trend for the selected location
3. **Product Mix** — category donut chart, top-10 products bar chart, price-vs-volume scatter

## Sample Exports
`screenshots/` contains the matplotlib-generated chart equivalents (revenue by location, monthly trend, category mix, top products, hourly revenue, location × day-of-week heatmap) so you can see the intended visuals even without opening Power BI Desktop.
