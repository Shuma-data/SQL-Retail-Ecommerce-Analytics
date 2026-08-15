-- ============================================================
-- RETAIL E-COMMERCE SQL ANALYTICS
-- ============================================================
-- This file is part of the Retail E-Commerce SQL Analytics portfolio.
-- Database: retail_ecommerce_analytics
-- ============================================================

USE retail_ecommerce_analytics;

-- 6. CUSTOMER DEMOGRAPHICS
-- ============================================================

-- 6.1 Age-group performance
SELECT
    Customer_Age_Group,
    COUNT(DISTINCT Customer_ID) AS unique_customers,
    COUNT(DISTINCT Order_ID) AS total_orders,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS average_order_value
FROM sales
GROUP BY Customer_Age_Group
ORDER BY total_revenue DESC;

-- 6.2 Age group × category performance
SELECT
    s.Customer_Age_Group,
    p.Category,
    COUNT(DISTINCT s.Order_ID) AS total_orders,
    ROUND(SUM(s.Total_Amount), 2) AS total_revenue,
    ROUND(AVG(s.Total_Amount), 2) AS average_order_value
FROM sales s
JOIN products p
    ON s.Product_ID = p.Product_ID
GROUP BY
    s.Customer_Age_Group,
    p.Category
ORDER BY
    s.Customer_Age_Group,
    total_revenue DESC;


-- ============================================================


-- 7. OPTIONAL / BONUS ANALYSIS
-- ============================================================

-- 7.1 Customer value ranking within each customer segment
WITH customer_spending AS (
    SELECT
        Customer_ID,
        SUM(Total_Amount) AS total_spent
    FROM sales
    GROUP BY Customer_ID
),
customer_segments AS (
    SELECT
        Customer_ID,
        total_spent,
        CASE
            WHEN total_spent >= 500000 THEN 'High Value'
            WHEN total_spent >= 100000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_segment
    FROM customer_spending
)
SELECT
    Customer_ID,
    customer_segment,
    ROUND(total_spent, 2) AS total_spent,
    RANK() OVER (
        PARTITION BY customer_segment
        ORDER BY total_spent DESC
    ) AS segment_rank
FROM customer_segments
ORDER BY customer_segment, segment_rank;

-- ============================================================
-- END OF ANALYSIS
-- ============================================================
