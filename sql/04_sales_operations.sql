-- ============================================================
-- RETAIL E-COMMERCE SQL ANALYTICS
-- ============================================================
-- This file is part of the Retail E-Commerce SQL Analytics portfolio.
-- Database: retail_ecommerce_analytics
-- ============================================================

USE retail_ecommerce_analytics;

-- 5. SALES & OPERATIONS
-- ============================================================

-- 5.1 Payment method performance
SELECT
    Payment_Mode,
    COUNT(DISTINCT Order_ID) AS total_orders,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS average_order_value
FROM sales
GROUP BY Payment_Mode
ORDER BY total_revenue DESC;

-- 5.2 Order status analysis
SELECT
    Order_Status,
    COUNT(DISTINCT Order_ID) AS total_orders,
    SUM(Quantity) AS total_units,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS average_order_value
FROM sales
GROUP BY Order_Status
ORDER BY total_orders DESC;

-- 5.3 State-wise performance
SELECT
    State,
    COUNT(DISTINCT Order_ID) AS total_orders,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Total_Amount), 2) AS total_revenue,
    ROUND(AVG(Total_Amount), 2) AS average_order_value
FROM sales
GROUP BY State
ORDER BY total_revenue DESC;

-- 5.4 Top 3 customers within each state
WITH customer_state_revenue AS (
    SELECT
        State,
        Customer_ID,
        COUNT(DISTINCT Order_ID) AS total_orders,
        ROUND(SUM(Total_Amount), 2) AS total_spent
    FROM sales
    GROUP BY State, Customer_ID
),
ranked_customers AS (
    SELECT
        State,
        Customer_ID,
        total_orders,
        total_spent,
        RANK() OVER (
            PARTITION BY State
            ORDER BY total_spent DESC
        ) AS spending_rank
    FROM customer_state_revenue
)
SELECT
    State,
    Customer_ID,
    total_orders,
    total_spent,
    spending_rank
FROM ranked_customers
WHERE spending_rank <= 3
ORDER BY State, spending_rank;

-- 5.5 Average delivery time by state
SELECT
    State,
    COUNT(DISTINCT Order_ID) AS total_orders,
    ROUND(
        AVG(DATEDIFF(Delivery_Date, Order_Date)),
        2
    ) AS avg_delivery_days,
    MIN(DATEDIFF(Delivery_Date, Order_Date)) AS min_delivery_days,
    MAX(DATEDIFF(Delivery_Date, Order_Date)) AS max_delivery_days
FROM sales
WHERE Delivery_Date IS NOT NULL
  AND Order_Date IS NOT NULL
GROUP BY State
ORDER BY avg_delivery_days DESC;

-- 5.6 Delivery-time distribution
SELECT
    DATEDIFF(Delivery_Date, Order_Date) AS delivery_days,
    COUNT(DISTINCT Order_ID) AS total_orders,
    ROUND(
        COUNT(DISTINCT Order_ID) * 100.0 /
        (
            SELECT COUNT(DISTINCT Order_ID)
            FROM sales
            WHERE Delivery_Date IS NOT NULL
              AND Order_Date IS NOT NULL
        ),
        2
    ) AS order_percentage
FROM sales
WHERE Delivery_Date IS NOT NULL
  AND Order_Date IS NOT NULL
GROUP BY DATEDIFF(Delivery_Date, Order_Date)
ORDER BY delivery_days;


-- ============================================================
