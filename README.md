# Business Analytics Dashboard — Excel + SQL

A sales, profit and customer analytics dashboard built in **Excel** and **SQL**, analysing 1,200 orders from January 2024 to December 2025 across 5 regions, 4 product categories, 3 sales channels and 3 customer segments.

> **Data note:** This project uses a clearly labelled **synthetic practice dataset** generated for portfolio purposes (Indian regions/cities, values in ₹). It is not real company data. The analysis method transfers directly to real order data.

## Headline KPIs

| Metric | Value |
|---|---|
| Total sales | ₹3.56 crore |
| Total profit | ₹80.8 lakh |
| Profit margin | 22.7% |
| Orders | 1,200 |
| Unique customers | 393 |
| Average order value | ₹29,633 |
| Units sold | 2,861 |
| Repeat customers | 324 of 393 (82%) |

## What's inside

- **`business-analytics-dashboard-excel-sql.xlsx`** — the full workbook:
  - `Dashboard` — KPI cards and charts (monthly trend, region, category, channel, segment)
  - `Analysis` — live `SUMIFS`/`COUNTIFS` breakdowns by region, category, channel, segment, product and month
  - `Orders_Data` — the 1,200-row source table (one row = one order); Sales, Profit and First Order Flag are formulas
  - `SQL_Queries` — schema plus the SQL queries below
  - `Insights` — findings and recommendations
  - `Checks` — reconciliation proof that every breakdown matches the source totals
  - `Resume_Kit` — project summary and talking points
- **`sql/business_analytics_queries.sql`** — schema plus 10 queries mirroring every Excel view: headline KPIs, monthly trend with month-on-month growth (`LAG`), region performance, category/product ranking (`RANK`), channel comparison, top-10 customers, repeat vs one-time customers, discount impact, loss-making orders, and a reconciliation check.
- **`data/orders_data.csv`** — the source dataset as CSV, for loading into any SQL database.

## Key definitions

- **Sales** = Quantity × Unit Price × (1 − Discount %)
- **Profit** = Sales − (Quantity × Unit Cost)
- **Profit margin** = Profit ÷ Sales
- **Average order value** = Total Sales ÷ Orders
- **Unique customers** = distinct Customer IDs (first-occurrence flag in Excel; `COUNT(DISTINCT customer_id)` in SQL)
- **Repeat customer** = 2 or more orders

## Key insights

1. **West** is the largest region (~₹91 lakh, 26% of sales); **Electronics** is the largest category (~₹2.35 crore).
2. **Online** is the leading channel (~₹1.61 crore).
3. Electronics has the thinnest category margin (**19.5%**) — discount discipline there matters most.
4. **82%** of customers ordered more than once; converting the 69 one-time buyers is the cheapest growth lever to test.
5. Only **5 orders (0.4%)** were loss-making, driven by deep discounts on low-margin products.
6. Peak month was **September 2025** (~₹21.3 lakh) — plan inventory and staffing ahead of the festive quarter.

## Recommendations

- Set category-wise discount guardrails; require approval above 10% on low-margin lines.
- Run a repeat-purchase campaign for one-time customers and measure it against the current repeat rate.
- Replicate the workbook on a real dataset by swapping the source table — formulas and SQL carry over.

## Skills demonstrated

Excel (`SUMIFS`, `COUNTIFS`, KPI design, charts, reconciliation checks) · SQL (aggregation, CTEs, window functions — `LAG`, `RANK`) · Data modelling definitions · Business storytelling
