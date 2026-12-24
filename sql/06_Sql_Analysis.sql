CREATE DATABASE Retail_Inventory_Analytics;
USE Retail_Inventory_Analytics;


USE Retail_Inventory_Analytics;
GO

SELECT TOP 10 *
FROM Retail_Inventory;

SELECT COUNT(*) AS Total_Records
FROM Retail_Inventory;

SELECT
    Store_ID,
    SUM(Units_Sold) AS Total_Units_Sold
FROM Retail_Inventory
GROUP BY Store_ID
ORDER BY Total_Units_Sold DESC;

SELECT
    Category,
    SUM(Units_Sold) AS Total_Units_Sold
FROM Retail_Inventory
GROUP BY Category
ORDER BY Total_Units_Sold DESC;


SELECT
    Store_ID,
    AVG(CAST(Inventory_Level AS FLOAT)) AS Avg_Inventory
FROM Retail_Inventory
GROUP BY Store_ID
ORDER BY Avg_Inventory DESC;




SELECT
    Store_ID,
    COUNT(*) AS Potential_Shortage_Records
FROM Retail_Inventory
WHERE Inventory_Level < Demand_Forecast
GROUP BY Store_ID
ORDER BY Potential_Shortage_Records DESC;


SELECT
    Category,
    SUM(Units_Sold) AS Total_Actual_Sales,
    SUM(Demand_Forecast) AS Total_Demand_Forecast,
    SUM(Units_Sold - Demand_Forecast) AS Sales_Forecast_Difference
FROM Retail_Inventory
GROUP BY Category
ORDER BY Sales_Forecast_Difference DESC;


SELECT
    Category,
    COUNT(*) AS Potential_Shortage_Records
FROM Retail_Inventory
WHERE Inventory_Level < Demand_Forecast
GROUP BY Category
ORDER BY Potential_Shortage_Records DESC;


SELECT
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(Units_Sold) AS Total_Monthly_Sales
FROM Retail_Inventory
WHERE Date < '2024-01-01'
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Sales_Year, Sales_Month;

SELECT
    Holiday_Promotion,
    AVG(CAST(Units_Sold AS FLOAT)) AS Avg_Units_Sold,
    COUNT(*) AS Total_Records
FROM Retail_Inventory
GROUP BY Holiday_Promotion
ORDER BY Holiday_Promotion;


-- SQL Business Analysis

-- Project Overview
--SQL analysis was performed on the cleaned Retail Store Inventory dataset using Microsoft SQL Server and SSMS. The objective was to answer business questions related to store performance, category sales, inventory shortages, demand forecasting, monthly sales trends, and promotional activity.

-- Key Findings
-- Store S003 recorded the highest total sales of 2,022,696 units.
-- Furniture had the highest category sales volume at 2,025,017 units.
-- Store S003 maintained the highest average inventory level.
-- Store S004 had the highest potential stock shortage records.
-- Groceries had the highest category-wise potential shortage count.
-- Actual sales were lower than demand forecasts across all product categories.
-- July 2023 recorded the highest monthly sales, while February 2023 had the lowest.
-- Average sales were nearly identical during promotion and non-promotion periods.

-- Business Insights
--Store and category performance was relatively consistent across the dataset. Potential inventory shortages were concentrated slightly more in Store S004 and the Groceries category. Demand forecasts generally exceeded actual sales. Promotion records did not show higher average sales than non-promotion records.

-- Tools & Technologies
-- Microsoft SQL Server
-- SQL Server Management Studio (SSMS)
-- SQL
-- Aggregate Functions
-- GROUP BY
-- ORDER BY
-- Filtering and Conditional Analysis

--- Conclusion
---SQL analysis helped answer practical retail business questions using structured queries. It provided additional business insights and demonstrated SQL-based analytical skills alongside Python data analysis.
