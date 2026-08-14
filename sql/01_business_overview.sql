-- ============================================================
-- RETAIL E-COMMERCE SQL ANALYTICS
-- ============================================================
-- This file is part of the Retail E-Commerce SQL Analytics portfolio.
-- Database: retail_ecommerce_analytics
-- ============================================================

USE retail_ecommerce_analytics;

-- 1. DATA VALIDATION / OVERVIEW
-- ============================================================

-- 1.1 Dataset row counts
SELECT
    (SELECT COUNT(*) FROM customers) AS customers,
    (SELECT COUNT(*) FROM products) AS products,
    (SELECT COUNT(*) FROM sales) AS sales;

-- 1.2 Overall transaction and revenue overview
SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT Order_ID) AS unique_orders,
    COUNT(DISTINCT Customer_ID) AS active_customers,
    COUNT(DISTINCT Product_ID) AS products_sold,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS average_transaction_value
FROM sales;


-- ============================================================


-- 2. BUSINESS & REVENUE ANALYSIS
-- ============================================================

-- 2.1 Monthly revenue trend
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS month,
    COUNT(*) AS transactions,
    ROUND(SUM(Total_Amount), 2) AS revenue,
    ROUND(AVG(Total_Amount), 2) AS avg_transaction_value
FROM sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY month;

-- 2.2 Top 10 revenue months
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS month,
    COUNT(*) AS transactions,
    ROUND(SUM(Total_Amount), 2) AS revenue
FROM sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY revenue DESC
LIMIT 10;

-- 2.3 Monthly revenue and month-over-month growth
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(Order_Date, '%Y-%m') AS month,
        SUM(Total_Amount) AS revenue
    FROM sales
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND(LAG(revenue) OVER (ORDER BY month), 2) AS previous_month_revenue,
    ROUND(
        revenue - LAG(revenue) OVER (ORDER BY month),
        2
    ) AS revenue_change,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / NULLIF(LAG(revenue) OVER (ORDER BY month), 0) * 100,
        2
    ) AS growth_percentage
FROM monthly_revenue
ORDER BY month;

-- 2.4 Cumulative revenue
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(Order_Date, '%Y-%m') AS month,
        SUM(Total_Amount) AS revenue
    FROM sales
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND(
        SUM(revenue) OVER (
            ORDER BY month
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS cumulative_revenue
FROM monthly_revenue
ORDER BY month;


-- ============================================================
