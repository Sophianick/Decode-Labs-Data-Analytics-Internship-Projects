--Viewing the Table Details
SELECT TOP 10 *
FROM Sales

--Total Rows
SELECT COUNT(*) AS Total_Rows
FROM Sales

--Total Columns
SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME ='Sales'

--Data Type
SELECT COLUMN_NAME,
DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME ='Sales'

--Data Cleaning
--Checking Missing Values
SELECT
    COUNT(CASE WHEN OrderID IS NULL THEN 1 END) AS Missing_OrderID,
    COUNT(CASE WHEN Date IS NULL THEN 1 END) AS Missing_Date,
    COUNT(CASE WHEN CustomerID IS NULL THEN 1 END) AS Missing_CustomerID,
    COUNT(CASE WHEN Product IS NULL THEN 1 END) AS Missing_Product,
    COUNT(CASE WHEN Quantity IS NULL THEN 1 END) AS Missing_Quantity,
    COUNT(CASE WHEN UnitPrice IS NULL THEN 1 END) AS Missing_UnitPrice,
    COUNT(CASE WHEN ShippingAddress IS NULL THEN 1 END) AS Missing_ShippingAddress,
    COUNT(CASE WHEN PaymentMethod IS NULL THEN 1 END) AS Missing_PaymentMethod,
    COUNT(CASE WHEN OrderStatus IS NULL THEN 1 END) AS Missing_OrderStatus,
    COUNT(CASE WHEN TrackingNumber IS NULL THEN 1 END) AS Missing_TrackingNumber,
    COUNT(CASE WHEN ItemsInCart IS NULL THEN 1 END) AS Missing_ItemsInCart,
    COUNT(CASE WHEN CouponCode IS NULL THEN 1 END) AS Missing_CouponCode,
    COUNT(CASE WHEN ReferralSource IS NULL THEN 1 END) AS Missing_ReferralSource,
    COUNT(CASE WHEN TotalPrice IS NULL THEN 1 END) AS Missing_TotalPrice
FROM Sales;

--Raplacing the nulls in coupn code
SELECT *
FROM Sales
WHERE CouponCode IS NULL

UPDATE Sales
SET CouponCode = 'No Coupon Used'
WHERE CouponCode IS NULL;

--Removing Duplicates
SELECT
    OrderID,
    Date,
    CustomerID,
    Product,
    Quantity,
    UnitPrice,
    ShippingAddress,
    PaymentMethod,
    OrderStatus,
    TrackingNumber,
    ItemsInCart,
    CouponCode,
    ReferralSource,
    TotalPrice,
    COUNT(*) AS DuplicateCount
FROM Sales
GROUP BY
    OrderID,
    Date,
    CustomerID,
    Product,
    Quantity,
    UnitPrice,
    ShippingAddress,
    PaymentMethod,
    OrderStatus,
    TrackingNumber,
    ItemsInCart,
    CouponCode,
    ReferralSource,
    TotalPrice
HAVING COUNT(*) > 1;

--checking data inconsistencies
SELECT DISTINCT Product
FROM Sales;

SELECT DISTINCT PaymentMethod
FROM Sales;

SELECT DISTINCT ReferralSource
FROM Sales;

SELECT DISTINCT OrderStatus
FROM Sales

SELECT DISTINCT CouponCode
FROM Sales;