-- Superstore sales analysis (SQLite)
-- Table: orders
-- Assumed columns (common Kaggle version): "Order ID", "Order Date", "Segment",
-- "Region", "Category", "Sub-Category", "Product Name", "Sales", "Discount", "Profit"
-- If your column names differ, change them in the queries below.

-- Q1. Total sales, profit and profit margin
SELECT ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(100.0 * SUM(Profit) / SUM(Sales), 1) AS profit_margin_pct
FROM orders;

-- Q2. Sales and profit by region
SELECT Region,
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Profit), 2) AS profit,
       ROUND(100.0 * SUM(Profit) / SUM(Sales), 1) AS margin_pct
FROM orders
GROUP BY Region
ORDER BY profit DESC;

-- Q3. Profit by category and sub-category (look for losses)
SELECT Category, "Sub-Category",
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Profit), 2) AS profit
FROM orders
GROUP BY Category, "Sub-Category"
ORDER BY profit ASC;

-- Q4. Ten products with the biggest total losses
SELECT "Product Name",
       ROUND(SUM(Profit), 2) AS total_profit,
       COUNT(*) AS order_lines
FROM orders
GROUP BY "Product Name"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC
LIMIT 10;

-- Q5. Profit by discount level
SELECT CASE
         WHEN Discount = 0 THEN '0% (no discount)'
         WHEN Discount <= 0.2 THEN '1-20%'
         WHEN Discount <= 0.4 THEN '21-40%'
         ELSE 'Over 40%'
       END AS discount_band,
       COUNT(*) AS order_lines,
       ROUND(SUM(Profit), 2) AS profit,
       ROUND(AVG(Profit), 2) AS avg_profit_per_line
FROM orders
GROUP BY discount_band
ORDER BY MIN(Discount);

-- Q6. Profit by customer segment
SELECT Segment,
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Profit), 2) AS profit,
       ROUND(100.0 * SUM(Profit) / SUM(Sales), 1) AS margin_pct
FROM orders
GROUP BY Segment
ORDER BY profit DESC;
