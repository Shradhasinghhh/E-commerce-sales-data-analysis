-- Run these queries against the sales table in ecommerce_sales.db.

-- 1. Overall performance
SELECT COUNT(DISTINCT OrderID) AS total_orders,
       COUNT(DISTINCT CustomerID) AS unique_customers,
       ROUND(SUM(Revenue), 2) AS total_revenue,
       ROUND(AVG(Revenue), 2) AS average_order_value
FROM sales;

-- 2. Revenue by product category
SELECT Category, ROUND(SUM(Revenue), 2) AS revenue
FROM sales
GROUP BY Category
ORDER BY revenue DESC;

-- 3. Revenue by region
SELECT Region, ROUND(SUM(Revenue), 2) AS revenue
FROM sales
GROUP BY Region
ORDER BY revenue DESC;

-- 4. Monthly sales trend
SELECT substr(OrderDate, 1, 7) AS month,
       COUNT(DISTINCT OrderID) AS orders,
       ROUND(SUM(Revenue), 2) AS revenue
FROM sales
GROUP BY month
ORDER BY month;

-- 5. Best-selling products by units
SELECT Product, SUM(Quantity) AS units_sold,
       ROUND(SUM(Revenue), 2) AS revenue
FROM sales
GROUP BY Product
ORDER BY units_sold DESC, revenue DESC
LIMIT 10;
