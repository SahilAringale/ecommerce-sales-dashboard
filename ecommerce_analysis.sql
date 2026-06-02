-- ================================================
-- Project  : E-commerce Sales Performance Analysis
-- Tool     : MySQL
-- Dataset  : Superstore Sales Dataset (Kaggle)
-- Date     : June 2026
-- ================================================

CREATE DATABASE ecommerce;
USE ecommerce;

-- ================================================
-- Q.1] Total Revenue, Profit and Orders
-- Business Question: What is our overall performance?
-- ================================================
SELECT 
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders
FROM sales;

-- ================================================
-- Q.2] Monthly Revenue Trend
-- Business Question: Which months had highest and lowest sales?
-- ================================================
SELECT 
    DATE_FORMAT(STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m') AS month,
    ROUND(SUM(Sales), 2) AS revenue
FROM sales
GROUP BY month
ORDER BY month;

-- ================================================
-- Q.3] Sales and Profit by Category
-- Business Question: Which category makes the most revenue?
-- ================================================
SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Category
ORDER BY total_sales DESC;

-- ================================================
-- Q.4] Profit by Sub-Category
-- Business Question: Which sub-categories are losing money?
-- ================================================
SELECT 
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY `Sub-Category`
ORDER BY total_profit DESC;

-- ================================================
-- Q.5] Top 10 Products by Sales
-- Business Question: Which are our best selling products?
-- ================================================
SELECT 
    `Product Name`,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;

-- ================================================
-- Q.6] Sales and Profit by Region
-- Business Question: Which region generates the most revenue?
-- ================================================
SELECT 
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Region
ORDER BY total_sales DESC;

-- ================================================
-- Q.7] Sales by Customer Segment
-- Business Question: Which customer segment buys the most?
-- ================================================
SELECT 
    Segment,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders
FROM sales
GROUP BY Segment
ORDER BY total_sales DESC;

-- ================================================
-- Q.8] Sales by Shipping Mode
-- Business Question: What is the most used shipping mode?
-- ================================================
SELECT 
    `Ship Mode`,
    COUNT(`Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY `Ship Mode`
ORDER BY total_orders DESC;