-- Create a database named ev_sales_india
CREATE DATABASE ev_sales_india;

-- Select the database to use for upcoming operations
USE ev_sales_india;

-- Create a table sales_data to store data
CREATE TABLE sales_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Sales_Date DATE,
    State VARCHAR(50),
    Vehicle_Category VARCHAR(20),
    Manufacturer VARCHAR(50),
    EV_Sales INT,
    Total_Vehicle_Sales INT,
    Penetration_Rate DECIMAL(5,2)
);

-- Total EV Sales by State
SELECT
    state,
    SUM(ev_sales) AS total_ev_sales
FROM sales_data
GROUP BY state
ORDER BY total_ev_sales DESC;

-- Top 5 States
SELECT
    state,
    SUM(ev_sales) AS total_sales
FROM sales_data
GROUP BY state
ORDER BY total_sales DESC
LIMIT 5;

-- Monthly Sales Trend
SELECT
    YEAR(Sales_Date) AS year,
    MONTH(Sales_Date) AS month,
    SUM(ev_sales) AS total_sales
FROM sales_data
GROUP BY year, month
ORDER BY year, month;

-- EV Penetration Rate
SELECT
    state,
    ROUND(
        SUM(ev_sales) * 100.0 /
        SUM(total_vehicle_sales),
        2
    ) AS penetration_rate
FROM sales_data
GROUP BY state;

-- Best Manufacturer
SELECT
    manufacturer,
    SUM(ev_sales) AS sales
FROM sales_data
GROUP BY manufacturer
ORDER BY sales DESC;

SELECT * FROM sales_data;

-- Verify and Clean the Data
SELECT *
FROM sales_data
WHERE Sales_Date IS NULL
   OR State IS NULL
   OR EV_Sales IS NULL;
   
-- Check negative or incorrect values
SELECT *
FROM sales_data
WHERE EV_Sales < 0
   OR Total_Vehicle_Sales < 0;
   
-- Yearly EV Growth Rate
SELECT
    YEAR(Sales_Date) AS year,
    SUM(EV_Sales) AS total_sales
FROM sales_data
GROUP BY year
ORDER BY year;

-- Top Performing Manufacturers by State
SELECT
    State,
    Manufacturer,
    SUM(EV_Sales) AS total_sales
FROM sales_data
GROUP BY State, Manufacturer
ORDER BY State, total_sales DESC;

-- Compare 2-Wheeler vs 4-Wheeler EV Sales
SELECT
    Vehicle_Category,
    SUM(EV_Sales) AS total_sales
FROM sales_data
GROUP BY Vehicle_Category;

-- Highest EV Penetration States
SELECT
    State,
    ROUND(
        SUM(EV_Sales) * 100 /
        SUM(Total_Vehicle_Sales),
        2
    ) AS penetration_rate
FROM sales_data
GROUP BY State
ORDER BY penetration_rate DESC;

-- Rank States by EV Sales
SELECT
    State,
    SUM(EV_Sales) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(EV_Sales) DESC
    ) AS sales_rank
FROM sales_data
GROUP BY State;

-- Running Monthly Sales Total
SELECT
    Sales_Date,
    SUM(EV_Sales) AS monthly_sales,
    SUM(SUM(EV_Sales)) OVER (
        ORDER BY Sales_Date
    ) AS running_total
FROM sales_data
GROUP BY Sales_Date;

-- State Summary View
CREATE VIEW state_sales_summary AS
SELECT
    State,
    SUM(EV_Sales) AS total_ev_sales,
    SUM(Total_Vehicle_Sales) AS total_vehicle_sales,
    ROUND(
        SUM(EV_Sales) * 100 /
        SUM(Total_Vehicle_Sales),
        2
    ) AS penetration_rate
FROM sales_data
GROUP BY State;

SELECT * FROM state_sales_summary;

