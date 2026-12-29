CREATE DATABASE project_db;

USE project_db;

-- DATA IMPORT SANITY CHECK
SELECT COUNT(*) AS Total_Rows FROM pizza_sales_clean;

-- TOTAL REVENUE
SELECT
    CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Revenue
FROM pizza_sales_clean;

-- AVERAGE ORDER VALUE
SELECT
    CAST(SUM(total_price) * 1.0 / COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS Average_order_value
FROM pizza_sales_clean;

-- TOTAL PIZZA SOLD
SELECT
    SUM(quantity) AS Total_pizza_sold
FROM pizza_sales_clean;

-- TOTAL ORDERS
SELECT
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales_clean;

-- AVERAGE PIZZA PER ORDER
SELECT
    CAST(SUM(quantity) * 1.0 / COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS Average_pizza_per_order
FROM pizza_sales_clean;

-- HOURLY TREND FOR TOTAL PIZZA SALES
SELECT
    DATEPART(HOUR, order_time) AS order_hours,
    SUM(quantity) AS Total_pizza_sold
FROM pizza_sales_clean
GROUP BY DATEPART(HOUR, order_time)
ORDER BY order_hours;

-- WEEKLY TREND FOR ORDERS (ISO weeks 1-53)
SELECT
    DATEPART(ISO_WEEK, order_date) AS WeekNumber,
    YEAR(order_date) AS Year,
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales_clean
GROUP BY DATEPART(ISO_WEEK, order_date), YEAR(order_date)
ORDER BY Year, WeekNumber;

-- DAILY TREND FOR ORDERS (matches Python Orders by Day chart)
SELECT
    DATENAME(WEEKDAY, order_date) AS day_name,
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales_clean
GROUP BY DATENAME(WEEKDAY, order_date)
ORDER BY CASE DATENAME(WEEKDAY, order_date)
    WHEN 'Monday' THEN 1
    WHEN 'Tuesday' THEN 2
    WHEN 'Wednesday' THEN 3
    WHEN 'Thursday' THEN 4
    WHEN 'Friday' THEN 5
    WHEN 'Saturday' THEN 6
    WHEN 'Sunday' THEN 7
END;

-- PERCENTAGE SALES BY PIZZA CATEGORY
SELECT
    pizza_category,
    CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_sales,
    CAST(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER() AS DECIMAL(10,2)) AS Percentage_sales
FROM pizza_sales_clean
GROUP BY pizza_category
ORDER BY Total_sales DESC;

-- PERCENTAGE SALES BY PIZZA SIZE
SELECT
    pizza_size,
    CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_sales,
    CAST(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER() AS DECIMAL(10,2)) AS Percentage_sales
FROM pizza_sales_clean
GROUP BY pizza_size
ORDER BY pizza_size;

-- TOTAL PIZZA SOLD AND ORDERS BY PIZZA CATEGORY
SELECT
    pizza_category,
    SUM(quantity) AS Total_quantity_sold,
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales_clean
GROUP BY pizza_category
ORDER BY Total_quantity_sold DESC;

-- TOP 5 PIZZA BY REVENUE
SELECT TOP 5
    pizza_name,
    CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_revenue
FROM pizza_sales_clean
GROUP BY pizza_name
ORDER BY Total_revenue DESC;

-- BOTTOM 5 PIZZA BY REVENUE
SELECT TOP 5
    pizza_name,
    CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_revenue
FROM pizza_sales_clean
GROUP BY pizza_name
ORDER BY Total_revenue ASC;

-- TOP 5 PIZZA BY QUANTITY
SELECT TOP 5
    pizza_name,
    SUM(quantity) AS Total_quantity
FROM pizza_sales_clean
GROUP BY pizza_name
ORDER BY Total_quantity DESC;

-- BOTTOM 5 PIZZA BY QUANTITY
SELECT TOP 5
    pizza_name,
    SUM(quantity) AS Total_quantity
FROM pizza_sales_clean
GROUP BY pizza_name
ORDER BY Total_quantity ASC;

-- TOP 5 PIZZA BY TOTAL ORDERS
SELECT TOP 5
    pizza_name,
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales_clean
GROUP BY pizza_name
ORDER BY Total_orders DESC;

-- BOTTOM 5 PIZZA BY TOTAL ORDERS
SELECT TOP 5
    pizza_name,
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales_clean
GROUP BY pizza_name
ORDER BY Total_orders ASC;