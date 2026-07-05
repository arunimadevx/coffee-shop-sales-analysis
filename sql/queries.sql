-- Coffee Shop Sales Analysis — Example SQL
-- Assumes a table `sales` loaded from data/cleaned/coffee_shop_sales_cleaned.csv
-- Columns: order_id, date, hour, location, city, product, category, unit_price, quantity, line_total

-- 1. Total revenue and orders by location
SELECT
    location,
    city,
    SUM(line_total)                         AS total_revenue,
    COUNT(DISTINCT order_id)                AS total_orders,
    ROUND(SUM(line_total) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM sales
GROUP BY location, city
ORDER BY total_revenue DESC;

-- 2. Revenue and share by product category
SELECT
    category,
    SUM(line_total) AS revenue,
    ROUND(100.0 * SUM(line_total) / SUM(SUM(line_total)) OVER (), 1) AS pct_of_total
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- 3. Top 10 products by revenue
SELECT
    product,
    category,
    SUM(line_total)     AS revenue,
    SUM(quantity)        AS units_sold,
    ROUND(SUM(line_total) / SUM(quantity), 2) AS avg_price
FROM sales
GROUP BY product, category
ORDER BY revenue DESC
LIMIT 10;

-- 4. Monthly revenue trend
SELECT
    strftime('%Y-%m', date) AS month,
    SUM(line_total)          AS revenue,
    COUNT(DISTINCT order_id) AS orders
FROM sales
GROUP BY month
ORDER BY month;

-- 5. Revenue by hour of day (find peak demand window)
SELECT
    hour,
    SUM(line_total) AS revenue
FROM sales
GROUP BY hour
ORDER BY revenue DESC;

-- 6. Location performance by day of week (heatmap source query)
SELECT
    location,
    CASE CAST(strftime('%w', date) AS INTEGER)
        WHEN 0 THEN 'Sunday' WHEN 1 THEN 'Monday' WHEN 2 THEN 'Tuesday'
        WHEN 3 THEN 'Wednesday' WHEN 4 THEN 'Thursday' WHEN 5 THEN 'Friday'
        ELSE 'Saturday' END AS day_of_week,
    SUM(line_total) AS revenue
FROM sales
GROUP BY location, day_of_week
ORDER BY location, revenue DESC;
