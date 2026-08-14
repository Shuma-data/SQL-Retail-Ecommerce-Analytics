-- ============================================================
-- RETAIL E-COMMERCE SQL ANALYTICS
-- ============================================================
-- This file is part of the Retail E-Commerce SQL Analytics portfolio.
-- Database: retail_ecommerce_analytics
-- ============================================================

USE retail_ecommerce_analytics;

-- 4. CUSTOMER ANALYSIS
-- ============================================================

-- 4.1 Top customers by spending and AOV
SELECT
    Customer_ID,
    COUNT(DISTINCT Order_ID) AS total_orders,
    SUM(Quantity) AS total_units_purchased,
    ROUND(SUM(Total_Amount), 2) AS total_spent,
    ROUND(
        SUM(Total_Amount) / COUNT(DISTINCT Order_ID),
        2
    ) AS average_order_value
FROM sales
GROUP BY Customer_ID
ORDER BY total_spent DESC
LIMIT 10;

-- 4.2 Customer spending ranking using RANK()
WITH customer_spending AS (
    SELECT
        Customer_ID,
        COUNT(DISTINCT Order_ID) AS total_orders,
        SUM(Total_Amount) AS total_spent
    FROM sales
    GROUP BY Customer_ID
)
SELECT
    Customer_ID,
    total_orders,
    ROUND(total_spent, 2) AS total_spent,
    RANK() OVER (ORDER BY total_spent DESC) AS spending_rank
FROM customer_spending
ORDER BY spending_rank
LIMIT 10;

-- 4.3 One-time vs repeat customers
WITH customer_orders AS (
    SELECT
        Customer_ID,
        COUNT(DISTINCT Order_ID) AS order_count
    FROM sales
    GROUP BY Customer_ID
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS number_of_customers
FROM customer_orders
GROUP BY
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END
ORDER BY number_of_customers DESC;

-- 4.4 Customer value segmentation
WITH customer_spending AS (
    SELECT
        Customer_ID,
        SUM(Total_Amount) AS total_spent
    FROM sales
    GROUP BY Customer_ID
)
SELECT
    CASE
        WHEN total_spent >= 500000 THEN 'High Value'
        WHEN total_spent >= 100000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment,
    COUNT(*) AS number_of_customers,
    ROUND(SUM(total_spent), 2) AS segment_revenue,
    ROUND(AVG(total_spent), 2) AS avg_customer_spend
FROM customer_spending
GROUP BY
    CASE
        WHEN total_spent >= 500000 THEN 'High Value'
        WHEN total_spent >= 100000 THEN 'Medium Value'
        ELSE 'Low Value'
    END
ORDER BY segment_revenue DESC;


-- ============================================================
