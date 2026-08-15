-- ============================================================
-- RETAIL E-COMMERCE SQL ANALYTICS
-- ============================================================
-- This file is part of the Retail E-Commerce SQL Analytics portfolio.
-- Database: retail_ecommerce_analytics
-- ============================================================

USE retail_ecommerce_analytics;

-- 3. PRODUCT PERFORMANCE
-- ============================================================

-- 3.1 Top 10 products by revenue
SELECT
    p.Product_ID,
    p.Product_Name,
    COUNT(*) AS transactions,
    SUM(s.Quantity) AS units_sold,
    ROUND(SUM(s.Total_Amount), 2) AS revenue,
    ROUND(AVG(s.Unit_Price), 2) AS avg_unit_price
FROM sales s
JOIN products p
    ON s.Product_ID = p.Product_ID
GROUP BY
    p.Product_ID,
    p.Product_Name
ORDER BY revenue DESC
LIMIT 10;

-- 3.2 Top 3 products within each category
WITH product_revenue AS (
    SELECT
        p.Product_ID,
        p.Product_Name,
        p.Category,
        SUM(s.Total_Amount) AS revenue
    FROM sales s
    JOIN products p
        ON s.Product_ID = p.Product_ID
    GROUP BY
        p.Product_ID,
        p.Product_Name,
        p.Category
),
ranked_products AS (
    SELECT
        Product_ID,
        Product_Name,
        Category,
        revenue,
        RANK() OVER (
            PARTITION BY Category
            ORDER BY revenue DESC
        ) AS category_rank
    FROM product_revenue
)
SELECT
    Product_ID,
    Product_Name,
    Category,
    ROUND(revenue, 2) AS revenue,
    category_rank
FROM ranked_products
WHERE category_rank <= 3
ORDER BY Category, category_rank;

-- 3.3 Revenue contribution by category
SELECT
    p.Category,
    COUNT(DISTINCT p.Product_ID) AS number_of_products,
    SUM(s.Quantity) AS units_sold,
    ROUND(SUM(s.Total_Amount), 2) AS category_revenue,
    ROUND(
        SUM(s.Total_Amount) * 100.0 /
        (SELECT SUM(Total_Amount) FROM sales),
        2
    ) AS revenue_percentage
FROM sales s
JOIN products p
    ON s.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY category_revenue DESC;

-- 3.4 Revenue per unit by category
SELECT
    p.Category,
    ROUND(SUM(s.Total_Amount), 2) AS total_revenue,
    SUM(s.Quantity) AS total_units_sold,
    ROUND(
        SUM(s.Total_Amount) / NULLIF(SUM(s.Quantity), 0),
        2
    ) AS revenue_per_unit
FROM sales s
JOIN products p
    ON s.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY revenue_per_unit DESC;

-- 3.5 Top 10 products within each category
WITH product_revenue AS (
    SELECT
        p.Category,
        p.Product_ID,
        p.Product_Name,
        SUM(s.Total_Amount) AS total_revenue
    FROM sales s
    JOIN products p
        ON s.Product_ID = p.Product_ID
    GROUP BY
        p.Category,
        p.Product_ID,
        p.Product_Name
),
ranked_products AS (
    SELECT
        Category,
        Product_ID,
        Product_Name,
        ROUND(total_revenue, 2) AS total_revenue,
        RANK() OVER (
            PARTITION BY Category
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM product_revenue
)
SELECT
    Category,
    Product_ID,
    Product_Name,
    total_revenue,
    revenue_rank
FROM ranked_products
WHERE revenue_rank <= 10
ORDER BY Category, revenue_rank;

-- 3.6 Top 10 products' revenue contribution within each category
WITH product_revenue AS (
    SELECT
        p.Category,
        p.Product_ID,
        p.Product_Name,
        SUM(s.Total_Amount) AS product_revenue
    FROM sales s
    JOIN products p
        ON s.Product_ID = p.Product_ID
    GROUP BY
        p.Category,
        p.Product_ID,
        p.Product_Name
),
ranked_products AS (
    SELECT
        Category,
        Product_ID,
        Product_Name,
        product_revenue,
        RANK() OVER (
            PARTITION BY Category
            ORDER BY product_revenue DESC
        ) AS revenue_rank
    FROM product_revenue
),
category_totals AS (
    SELECT
        Category,
        SUM(product_revenue) AS category_revenue
    FROM product_revenue
    GROUP BY Category
)
SELECT
    r.Category,
    ROUND(SUM(r.product_revenue), 2) AS top_10_revenue,
    ROUND(c.category_revenue, 2) AS total_category_revenue,
    ROUND(
        SUM(r.product_revenue) /
        NULLIF(c.category_revenue, 0) * 100,
        2
    ) AS top_10_revenue_share
FROM ranked_products r
JOIN category_totals c
    ON r.Category = c.Category
WHERE r.revenue_rank <= 10
GROUP BY
    r.Category,
    c.category_revenue
ORDER BY top_10_revenue_share DESC;


-- ============================================================
