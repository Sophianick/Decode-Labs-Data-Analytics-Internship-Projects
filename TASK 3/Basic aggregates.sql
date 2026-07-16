SELECT *
FROM Sales

--Total Orders
SELECT COUNT(*) AS Total_Orders
FROM Sales;

--Total Sales
SELECT SUM (TotalPrice)
 AS Total_Sales
FROM Sales

--Total Quantity Sold
SELECT SUM (Quantity)
AS Total_Quantity_Sold
FROM Sales

--Average order value
SELECT AVG (TotalPrice)
AS Average_Order_Value
FROM Sales

--Revenue by Product
SELECT Product,
SUM (TotalPrice) AS Revenue_Generated
FROM Sales
GROUP BY Product
ORDER BY Revenue_Generated DESC

--Number of Orders by Product
SELECT Product,
COUNT (OrderID) AS Total_Orders
FROM Sales
GROUP BY Product
ORDER BY Total_Orders DESC

--Revenue by Payment Method
SELECT PaymentMethod,
SUM (TotalPrice) AS Revenue_Generated
FROM Sales
GROUP BY PaymentMethod
ORDER BY Revenue_Generated DESC

--Orders by Referral Source
SELECT ReferralSource,
COUNT (OrderID) AS Total_Orders
FROM Sales
GROUP BY ReferralSource
ORDER BY Total_Orders DESC

--Order status
SELECT OrderStatus,
COUNT (OrderID) AS Total_Orders
FROM Sales
GROUP BY OrderStatus
ORDER BY Total_Orders DESC

