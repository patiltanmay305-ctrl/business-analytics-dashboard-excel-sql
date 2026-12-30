-- Business Analytics Dashboard: SQL queries
-- Schema plus 10 analysis queries mirroring the Excel workbook.
-- Note: date truncation syntax may need adapting to your SQL dialect (e.g. DATE_TRUNC is PostgreSQL).

-- 0. Schema
CREATE TABLE orders (
  order_id VARCHAR(12) PRIMARY KEY,
  order_date DATE NOT NULL,
  customer_id VARCHAR(12) NOT NULL,
  segment VARCHAR(20), region VARCHAR(20), city VARCHAR(40),
  channel VARCHAR(20), category VARCHAR(30), product VARCHAR(50),
  quantity INT, unit_price DECIMAL(10,2),
  discount_pct DECIMAL(4,2), unit_cost DECIMAL(10,2),
  sales DECIMAL(12,2), profit DECIMAL(12,2)
);

-- 1. Headline KPIs
SELECT COUNT(*) AS orders,
       COUNT(DISTINCT customer_id) AS unique_customers,
       SUM(sales) AS total_sales, SUM(profit) AS total_profit,
       SUM(profit)/SUM(sales) AS profit_margin,
       SUM(sales)/COUNT(*) AS avg_order_value
FROM orders;

-- 2. Monthly trend + MoM growth
WITH m AS (
  SELECT DATE_TRUNC('month',order_date) AS month, SUM(sales) AS sales, SUM(profit) AS profit
  FROM orders GROUP BY 1)
SELECT month, sales, profit,
       sales/LAG(sales) OVER (ORDER BY month)-1 AS mom_growth
FROM m ORDER BY month;  -- MySQL: DATE_FORMAT(order_date,'%Y-%m-01')

-- 3. Region performance
SELECT region, SUM(sales) AS sales, SUM(profit) AS profit,
       SUM(profit)/SUM(sales) AS margin,
       SUM(sales)/SUM(SUM(sales)) OVER () AS sales_share
FROM orders GROUP BY region ORDER BY sales DESC;

-- 4. Category & product ranking
SELECT category, product, SUM(sales) AS sales, SUM(profit) AS profit,
       RANK() OVER (PARTITION BY category ORDER BY SUM(sales) DESC) AS rank_in_category
FROM orders GROUP BY category, product ORDER BY category, sales DESC;

-- 5. Channel comparison
SELECT channel, COUNT(*) AS orders, SUM(sales) AS sales,
       SUM(sales)/COUNT(*) AS aov, SUM(profit)/SUM(sales) AS margin
FROM orders GROUP BY channel ORDER BY sales DESC;

-- 6. Top 10 customers (Pareto)
SELECT customer_id, COUNT(*) AS orders, SUM(sales) AS lifetime_sales,
       SUM(profit) AS lifetime_profit
FROM orders GROUP BY customer_id ORDER BY lifetime_sales DESC LIMIT 10;

-- 7. Repeat vs one-time customers
WITH c AS (SELECT customer_id, COUNT(*) AS n, SUM(sales) AS s FROM orders GROUP BY 1)
SELECT CASE WHEN n=1 THEN 'One-time' ELSE 'Repeat' END AS customer_type,
       COUNT(*) AS customers, SUM(s) AS sales
FROM c GROUP BY 1;

-- 8. Discount impact
SELECT CASE WHEN discount_pct=0 THEN 'No discount'
            WHEN discount_pct<=0.10 THEN '1-10%' ELSE '11%+' END AS discount_band,
       COUNT(*) AS orders, SUM(sales) AS sales, SUM(profit)/SUM(sales) AS margin
FROM orders GROUP BY 1 ORDER BY 1;

-- 9. Loss-making orders
SELECT order_id, order_date, product, channel, discount_pct, sales, profit
FROM orders WHERE profit < 0 ORDER BY profit ASC;

-- 10. Reconciliation check
SELECT (SELECT SUM(sales) FROM orders) AS total_sales,
       (SELECT SUM(s) FROM (SELECT SUM(sales) s FROM orders GROUP BY region) t) AS region_total,
       (SELECT SUM(s) FROM (SELECT SUM(sales) s FROM orders GROUP BY channel) t) AS channel_total;
-- All three must match — the check the original post was missing.
