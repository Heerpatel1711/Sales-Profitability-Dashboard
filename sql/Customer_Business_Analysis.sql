-- Practice project using generated sample sales data

-- 1. Total revenue and profit
SELECT
    SUM(Sales) AS Total_Revenue,
	ROUND(SUM(Profit), 2) AS Total_Profit
FROM sales_data;

-- 2. Category-wise performance
SELECT
    Category,
    SUM(Sales) AS Revenue,
    SUM(Profit) AS Profit
FROM sales_data
GROUP BY Category
ORDER BY Revenue DESC;

-- 3. Top 10 customers by revenue
SELECT
    CustomerID,
    CustomerName,
    SUM(Sales) AS Total_Revenue
FROM sales_data
GROUP BY CustomerID, CustomerName
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 4. Regional performance
SELECT
    Region,
    SUM(Sales) AS Revenue,
    SUM(Profit) AS Profit
FROM sales_data
GROUP BY Region
ORDER BY Revenue DESC;

-- 5. Monthly sales trend
SELECT
    DATE_FORMAT(OrderDate, '%Y-%m') AS Sales_Month,
    SUM(Sales) AS Monthly_Revenue
FROM sales_data
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY Sales_Month;

-- 6. Segment-wise performance
SELECT
    Segment,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Revenue
FROM sales_data
GROUP BY Segment
ORDER BY Revenue DESC;

-- 7. Product profitability
SELECT
    Product,
    SUM(Sales) AS Revenue,
    SUM(Profit) AS Profit
FROM sales_data
GROUP BY Product
ORDER BY Profit DESC;

-- 8. Customer purchase frequency
SELECT
    CustomerID,
    CustomerName,
    COUNT(DISTINCT OrderID) AS Purchase_Count,
    SUM(Sales) AS Total_Spending
FROM sales_data
GROUP BY CustomerID, CustomerName
ORDER BY Purchase_Count DESC;
