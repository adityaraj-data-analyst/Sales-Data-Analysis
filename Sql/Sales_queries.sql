-- =========================================
-- Sales Data Analysis Project
-- Author: Aditya Raj
-- Description: SQL Analysis on Sales Dataset
-- =========================================


-- 1. View Dataset
SELECT * 
FROM sales_data;


-- 2. Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM sales_data;


-- 3. Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM sales_data;


-- 4. Total Sales by Region
SELECT Region, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 5. Total Sales by Category
SELECT Category, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;


-- 6. Total Sales by Product
SELECT Product, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC;


-- 7. Top 5 Customers
SELECT Customer_name , SUM(sales) AS Total_Sales
FROM sales_data
GROUP BY Customer_name
ORDER BY Total_Sales DESC
LIMIT 5;


-- 8. Top 5 Products
SELECT Product , SUM(sales) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 5;


-- 9. Top Region
SELECT Region , SUM(sales) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC
LIMIT 1;


-- 10. Total Orders
SELECT COUNT(Order_id) AS Total_Orders
FROM sales_data;


-- 11. Total Quantity
SELECT SUM(Quantity) AS Total_Quantity
FROM sales_data;