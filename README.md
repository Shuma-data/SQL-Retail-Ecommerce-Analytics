# SQL Retail E-Commerce Analytics

## 📊 Project Overview

This project analyzes a retail e-commerce dataset using **MySQL** to uncover business insights across sales, products, customers, payments, delivery performance, geography, and customer demographics.

The analysis is structured as a series of business-focused SQL queries designed to answer practical questions such as:

- How is revenue distributed across product categories?
- Which products and customers generate the most revenue?
- Which payment methods contribute the most sales?
- Which states perform best in terms of revenue and orders?
- How long do customers typically wait for delivery?
- How does customer age relate to purchasing behavior?
- Which customer segments and age groups contribute the most revenue?
- How does product category performance vary across customer age groups?

The project demonstrates the use of SQL for **data exploration, aggregation, ranking, segmentation, and business analysis**.

---

##  Tools & Technologies

- **MySQL / MySQL Workbench**
- SQL
- Aggregate Functions
- JOINs
- GROUP BY & HAVING
- CASE Statements
- Subqueries
- Window Functions
- CTEs
- Date Functions
- Conditional Aggregation
- Ranking & Segmentation

---

## 📁 Database Structure

The analysis uses the following database:

`retail_ecommerce_analytics`

Main tables:

- `customers`
- `products`
- `sales`

---

##  Analysis Performed

### 1. Business Overview

`01_business_overview.sql`

Includes:

- Dataset validation
- Overall business KPIs
- Total customers
- Total orders
- Total units sold
- Total revenue
- Average order value
- Revenue trends
- Cumulative revenue analysis

---

### 2. Product Analysis

`02_product_analysis.sql`

Includes:

- Category-level performance
- Product revenue analysis
- Product rankings
- Top-performing products
- Revenue concentration
- Units sold by product/category

---

### 3. Customer Analysis

`03_customer_analysis.sql`

Includes:

- Customer spending analysis
- Customer rankings
- Total orders per customer
- Units purchased
- Average order value
- Repeat purchasing behavior
- Customer value segmentation

---

### 4. Sales & Operations Analysis

`04_sales_operations.sql`

Includes:

- Payment method performance
- Order status analysis
- State-level performance
- Delivery time analysis
- Order and revenue distribution across locations

---

### 5. Advanced Analysis

`05_advanced_sql.sql`

Includes:

- Customer demographic analysis
- Age-group performance
- Age × category analysis
- Advanced customer and sales segmentation
- Additional business-oriented analysis

---

 📈 Visualizations

The repository also contains visual outputs generated from the SQL analysis.

Key visualizations include:

- Category Revenue
- Top 10 Products
- Top Customers
- Payment Method Performance
- State Performance
- Delivery Time Distribution
- Age Group Performance
- Age Group × Category Analysis

These visualizations make the SQL findings easier to interpret from a business perspective.

---

 📂 Repository Structure

```text
SQL-Retail-Ecommerce-Analytics/
│
├── 01_business_overview.sql
├── 02_product_analysis.sql
├── 03_customer_analysis.sql
├── 04_sales_operations.sql
├── 05_advanced_sql.sql
│
├── 01_category_revenue.png
├── 02_top_10_products.png
├── 03_top_customers.png
├── 04_payment_method_performance.png
├── 05_state_performance.png
├── 06_delivery_time_distribution.png
├── 07_age_group_performance.png
├── 08_age_group_category_analysis.png
│
├── PROJECT_STRUCTURE.md
└── README.md

 👩‍💻 Author

Shuma Laka

Aspiring Data Analyst | SQL | Python | Power BI | Excel

**GitHub:** [Shuma-data](https://github.com/Shuma-data)

**LinkedIn:** [Shuma Laka](https://www.linkedin.com/in/shuma-data)
