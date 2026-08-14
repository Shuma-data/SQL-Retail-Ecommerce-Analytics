# Retail E-Commerce SQL Analytics

##  Project Overview

This project analyzes a retail e-commerce dataset using MySQL to understand revenue performance, product performance, customer behavior, payment patterns, geographic performance, delivery operations, and customer demographics.

The analysis was designed as a business-focused SQL portfolio project, moving from basic aggregations into CTEs, window functions, ranking, segmentation, and cross-dimensional analysis.

##  Business Objective

The project aims to answer questions such as:

- Which categories and products drive revenue?
- Which customers generate the highest value?
- Which payment methods contribute the most revenue?
- Which states are the strongest markets?
- How consistent is delivery performance?
- Which customer age groups are most valuable?
- How do customer demographics relate to category purchasing?

##  Tools & SQL Techniques

**Tools:** MySQL / MySQL Workbench

**SQL techniques demonstrated:**
- SELECT, WHERE, GROUP BY, HAVING, ORDER BY
- COUNT, SUM, AVG
- JOINs
- CTEs (`WITH`)
- CASE WHEN
- Subqueries
- RANK()
- LAG()
- SUM() OVER()
- PARTITION BY
- Running totals
- Percentage contribution
- Date and delivery-time calculations

## 📊 Dataset

The database contains four main tables:

- `customers`
- `products`
- `sales`
- `sales_staging`

The `sales` table contains transaction-level information including customer, product, order date/time, quantity, pricing, discounts, total amount, payment mode, order status, rating, location, and customer age information.

## Analysis Areas

### 1. Business & Revenue Analysis
- Overall business KPIs
- Monthly revenue trends
- Revenue growth
- Cumulative revenue
- Category revenue contribution

### 2. Product Performance
- Top revenue-generating products
- Category-level product performance
- Top products within each category
- Revenue contribution of leading products
- Revenue per unit

### 3. Customer Analytics
- Top customers by spending
- Customer ranking
- Customer value segmentation
- Repeat/one-time customer analysis

### 4. Sales & Operations
- Payment-method performance
- Order-status performance
- State-wise revenue
- High-value customers by state
- Average delivery time
- Delivery-time distribution

### 5. Customer Demographics
- Age-group performance
- Age group × category analysis

##  Key Findings

### 1. Electronics is the dominant revenue category

Electronics generated approximately **₹4.31 billion**, representing **72.61% of total revenue**. It substantially outperformed every other category.

### 2. Revenue is highly concentrated in Electronics

The next-largest category, Home, generated approximately **₹716.13 million**, while Sports generated approximately **₹475.84 million**.

This indicates that Electronics is the primary commercial engine in the dataset.

### 3. A small set of products drives substantial category revenue

The category-level ranking identified strong individual products such as:

- Samsung Mobile V4 — approximately **₹38.51M**
- IKEA Chair V2 — approximately **₹7.37M**
- Nike T-shirt V4 — approximately **₹4.23M**
- Nike Shoes V9 — approximately **₹3.30M**
- Mamaearth Facewash V1 — approximately **₹327.56K**
- Nescafe Coffee V10 — approximately **₹392.43K**
- Comics V4 — approximately **₹179.85K**

### 4. High-value customers are not determined by order frequency alone

The highest-spending customer generated approximately **₹1.07M** across 10 orders, while the second-ranked customer placed 11 orders but generated approximately **₹947K**.

This demonstrates why customer-value analysis should consider both **order frequency and monetary contribution**.

### 5. UPI is the leading payment method

UPI recorded approximately **128K orders**, **160K units**, and **₹3.18B in revenue**.

Credit Card had the highest average order value among the payment methods shown, at approximately **₹26.53K**.

### 6. Electronics dominates younger customer segments

Electronics was the leading category for customers aged 18–25, 26–35, and 36–45.

The 26–35 group generated approximately **₹1.89B from Electronics**, making this an especially important customer-category combination.

### 7. Home becomes more important among older customers

For customers aged 46 and above, **Home** was the leading category in the available age × category results.

This suggests a clear opportunity for age-specific category targeting.

### 8. Delivery performance is relatively consistent

Average delivery time was approximately **4.5 days across the states analyzed**.

The delivery-time distribution was also highly balanced from 2 to 7 days, with each bucket accounting for roughly **16.6–16.8% of orders**.

This indicates no strong concentration around a single delivery-time bucket.

### 9. Geography shows several strong markets

Among the states shown in the analysis, **Uttar Pradesh, Rajasthan, and Haryana** were among the strongest in order volume and revenue.

State-level customer ranking also identified high-value customers within each major market.

## 📈 Business Recommendations

### 1. Prioritize Electronics inventory and availability
Because Electronics contributes the majority of revenue, stock availability, pricing, and promotional planning for high-performing Electronics products should receive priority.

### 2. Use age-based category targeting
Younger customers can be targeted with Electronics-focused campaigns, while Home products can receive greater emphasis among older customer segments.

### 3. Protect high-value products
The strongest products within each category should be monitored closely for inventory availability and promotional performance because they represent important revenue contributors.

### 4. Optimize the UPI experience
UPI is the dominant payment channel by transaction volume and revenue. Checkout reliability and payment experience for UPI customers should therefore be treated as a priority.

### 5. Develop high-value customer strategies
Customer rankings can be used to identify valuable customers for loyalty programs, personalized offers, and retention campaigns.

### 6. Maintain delivery consistency
The analysis does not indicate a major delivery-time concentration or strong state-level delivery imbalance. Maintaining this consistency should remain an operational priority.

##  Portfolio Takeaway

This project demonstrates how SQL can move beyond simple querying into business analysis by combining:

**aggregation → joins → CTEs → window functions → segmentation → business interpretation**

The goal is not only to calculate metrics, but to translate those metrics into actionable business insights.

##  Author

Shuma Laka

Data Analytics | SQL | Python | Power BI

🔗 [LinkedIn](https://www.linkedin.com/in/shuma-data)  
💻 [GitHub](https://github.com/Shuma-data)
