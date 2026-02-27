-- ============================================================
-- PROJECT: E-Commerce Sales Analysis
-- Author : Deepak Dwivedi
-- Tools  : MySQL + Excel + Power BI
-- Dataset: Superstore Sales (9,994 rows)
-- ============================================================

-- ── SETUP ────────────────────────────────────────────────────
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE IF NOT EXISTS superstore (
    order_id        VARCHAR(20),
    order_date      DATE,
    ship_date       DATE,
    ship_mode       VARCHAR(30),
    customer_id     VARCHAR(20),
    customer_name   VARCHAR(50),
    segment         VARCHAR(20),
    country         VARCHAR(30),
    city            VARCHAR(50),
    state           VARCHAR(30),
    region          VARCHAR(20),
    product_id      VARCHAR(20),
    category        VARCHAR(30),
    sub_category    VARCHAR(30),
    product_name    VARCHAR(200),
    sales           DECIMAL(10,2),
    quantity        INT,
    discount        DECIMAL(4,2),
    profit          DECIMAL(10,2)
);

-- NOTE: After creating table, import CSV via:
-- MySQL Workbench → Table Data Import Wizard → select superstore.csv


-- ============================================================
-- ANALYSIS 1: Overall Business KPIs
-- ============================================================
SELECT
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct,
    COUNT(DISTINCT order_id)                    AS total_orders,
    COUNT(DISTINCT customer_id)                 AS total_customers,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM superstore;


-- ============================================================
-- ANALYSIS 2: Revenue & Profit by Category
-- ============================================================
SELECT
    category,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct,
    SUM(quantity)                               AS units_sold
FROM superstore
GROUP BY category
ORDER BY total_revenue DESC;


-- ============================================================
-- ANALYSIS 3: Revenue by Region
-- ============================================================
SELECT
    region,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct,
    COUNT(DISTINCT order_id)                    AS total_orders
FROM superstore
GROUP BY region
ORDER BY total_revenue DESC;


-- ============================================================
-- ANALYSIS 4: Monthly Revenue Trend (Year-over-Year)
-- ============================================================
SELECT
    YEAR(order_date)                            AS year,
    MONTH(order_date)                           AS month,
    DATE_FORMAT(order_date, '%b %Y')            AS month_label,
    ROUND(SUM(sales), 2)                        AS monthly_revenue,
    ROUND(SUM(profit), 2)                       AS monthly_profit
FROM superstore
GROUP BY YEAR(order_date), MONTH(order_date), month_label
ORDER BY year, month;


-- ============================================================
-- ANALYSIS 5: Top 10 Best-Selling Products by Revenue
-- ============================================================
SELECT
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2)    AS total_revenue,
    ROUND(SUM(profit), 2)   AS total_profit,
    SUM(quantity)           AS units_sold
FROM superstore
GROUP BY product_name, category, sub_category
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 6: Discount Impact on Profit
-- KEY INSIGHT: High discounts killing profit margin
-- ============================================================
SELECT
    CASE
        WHEN discount = 0           THEN '0% - No Discount'
        WHEN discount <= 0.10       THEN '1-10% Discount'
        WHEN discount <= 0.20       THEN '11-20% Discount'
        WHEN discount <= 0.30       THEN '21-30% Discount'
        ELSE '30%+ Heavy Discount'
    END                                         AS discount_tier,
    COUNT(order_id)                             AS total_orders,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct
FROM superstore
GROUP BY discount_tier
ORDER BY discount_tier;


-- ============================================================
-- ANALYSIS 7: Customer Segment Performance
-- ============================================================
SELECT
    segment,
    COUNT(DISTINCT customer_id)                 AS total_customers,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(AVG(sales), 2)                        AS avg_order_value,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct
FROM superstore
GROUP BY segment
ORDER BY total_revenue DESC;


-- ============================================================
-- ANALYSIS 8: Bottom 10 Loss-Making Products
-- ============================================================
SELECT
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2)    AS total_revenue,
    ROUND(SUM(profit), 2)   AS total_profit,
    ROUND(AVG(discount)*100,1) AS avg_discount_pct
FROM superstore
GROUP BY product_name, category, sub_category
HAVING total_profit < 0
ORDER BY total_profit ASC
LIMIT 10;


-- ============================================================
-- ANALYSIS 9: Shipping Mode Analysis
-- ============================================================
SELECT
    ship_mode,
    COUNT(order_id)                             AS total_orders,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(AVG(DATEDIFF(ship_date, order_date)), 1) AS avg_shipping_days,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct
FROM superstore
GROUP BY ship_mode
ORDER BY total_orders DESC;


-- ============================================================
-- ANALYSIS 10: Top 10 States by Revenue
-- ============================================================
SELECT
    state,
    region,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    COUNT(DISTINCT customer_id)                 AS customers,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct
FROM superstore
GROUP BY state, region
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 11: Sub-Category Deep Dive
-- ============================================================
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    SUM(quantity)                               AS units_sold,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct,
    ROUND(AVG(discount) * 100, 1)              AS avg_discount_pct
FROM superstore
GROUP BY category, sub_category
ORDER BY category, total_revenue DESC;


-- ============================================================
-- ANALYSIS 12: KEY BUSINESS INSIGHT QUERY
-- Furniture high discount = negative profit problem
-- ============================================================
SELECT
    category,
    ROUND(AVG(discount) * 100, 1)              AS avg_discount_pct,
    ROUND(SUM(sales), 2)                        AS total_revenue,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)   AS profit_margin_pct,
    CASE
        WHEN SUM(profit) / SUM(sales) < 0.05 THEN '🔴 Critical - Review Pricing'
        WHEN SUM(profit) / SUM(sales) < 0.15 THEN '🟡 Warning - Monitor Discounts'
        ELSE '🟢 Healthy Margin'
    END AS margin_status
FROM superstore
GROUP BY category
ORDER BY profit_margin_pct ASC;
