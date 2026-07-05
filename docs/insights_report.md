# Coffee Shop Sales — Insights Report
**Period:** January 1 – December 31, 2024 | **Locations:** 6 | **Line Items Analyzed:** 79,218

## 1. Executive Summary
Total revenue across all locations reached **$406,603** in FY2024. Performance is driven far more by order *volume* than by order *size* — average order values are nearly identical across every location and every day of the week. This points the business toward traffic-generation and operational levers (staffing, hours, marketing) rather than menu or pricing changes as the primary growth path.

## 2. Revenue by Location
| Location | City | Revenue |
|---|---|---|
| Downtown Roastery | Seattle, WA | $83,906 |
| Maple Street Brew | Chicago, IL | $79,409 |
| Uptown Espresso Bar | Denver, CO | $69,987 |
| Sunset Grind | Austin, TX | $62,985 |
| Riverside Cafe | Portland, OR | $58,899 |
| Harbor View Coffee | San Diego, CA | $51,417 |

Downtown Roastery and Maple Street Brew together account for over 40% of total revenue. Harbor View Coffee trails the field by roughly $32,500 (39%) versus the top performer.

## 3. Category & Product Mix
- Beverages: 56% of revenue ($227,680)
- Food: 23% of revenue ($93,840)
- Bakery: 21% of revenue ($85,084)

Top 5 products by revenue: Avocado Toast, Breakfast Sandwich, Mocha, Matcha Latte, Latte. Notably, the two highest-revenue single products are food items, not beverages — food carries a higher price point that outweighs its lower order frequency.

## 4. Timing Patterns
- Revenue peaks between **7-9 AM**, the three highest-grossing hours of the day.
- Day-of-week average order value is essentially flat (ranging $5.11-$5.15), showing no strong weekend/weekday swing in what customers buy per visit.

## 5. Recommendations
1. **Diagnose Harbor View Coffee's traffic shortfall.** Since basket size is consistent across all locations, its revenue gap is a footfall issue — worth reviewing foot traffic data, local competition, hours of operation, and marketing spend specific to that location.
2. **Prioritize morning operations.** With 7-9 AM as the highest-revenue window, ensure adequate staffing, prep, and inventory to avoid bottlenecks during peak demand.
3. **Expand food offerings modestly.** Food items already generate outsized revenue per unit; a slightly larger food menu could lift average order value business-wide without requiring more foot traffic.
4. **Replicate what's working at top locations.** Downtown Roastery and Maple Street Brew's playbooks (staffing model, hours, local marketing) are worth documenting and testing at lower-performing sites.

## 6. Methodology Notes
- Data was synthetically generated to model realistic POS export patterns (see project README for details) — this is a portfolio/practice dataset, not real business data.
- Raw data included 792 duplicate rows, inconsistent location-name casing, ~400 missing category values, and 240 erroneous negative prices; all were corrected before analysis (see `data/cleaned/`).
- All Excel KPIs are formula-driven (SUMIF/COUNTIF/SUMPRODUCT) against the full 79,218-row transaction table, so they recalculate automatically if source data is updated.
