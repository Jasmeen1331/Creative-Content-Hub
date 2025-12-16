-- ============================================
-- Analytics & Business Intelligence Queries
-- Creative Content Hub (CCH)
-- ============================================

-- Query 1: Recent Orders (Last 30 Days)
-- Retrieve all orders placed in the last 30 days
SELECT OrderID, CustomerID, OrderDate 
FROM Orders 
WHERE OrderDate >= SYSDATE - INTERVAL '30' DAY 
ORDER BY OrderDate DESC;

-- Query 2: Top-Selling Content by Revenue
-- Identify top-selling content based on total revenue
SELECT 
    OC.ContentID, 
    CT.Title,
    SUM(OC.Quantity * OC.PriceAtOrderTime) AS TotalRevenue
FROM OrderContent OC
JOIN Content CT ON OC.ContentID = CT.ContentID
GROUP BY OC.ContentID, CT.Title
ORDER BY TotalRevenue DESC;

-- Query 3: Total Revenue by Supplier
-- Measure supplier performance by total revenue generated
SELECT 
    S.SupplierID, 
    S.CompanyName, 
    SUM(OC.Quantity * OC.PriceAtOrderTime) AS TotalRevenue
FROM Supplier S
JOIN SupplierContent SC ON S.SupplierID = SC.SupplierID
JOIN OrderContent OC ON SC.ContentID = OC.ContentID
GROUP BY S.SupplierID, S.CompanyName
ORDER BY TotalRevenue DESC;

-- Query 4: Monthly Revenue Trend (Last 12 Months)
-- Show monthly revenue trend over the last year
SELECT 
    TO_CHAR(O.OrderDate, 'YYYY-MM') AS Month,
    SUM(OC.Quantity * OC.PriceAtOrderTime) AS MonthlyRevenue
FROM Orders O
JOIN OrderContent OC ON O.OrderID = OC.OrderID
WHERE O.OrderDate >= ADD_MONTHS(SYSDATE, -12)
GROUP BY TO_CHAR(O.OrderDate, 'YYYY-MM')
ORDER BY Month DESC;

-- Query 5: Customer Lifetime Value
-- Calculate total sales for each customer
SELECT 
    C.CustomerID, 
    C.Name, 
    SUM(OC.Quantity * OC.PriceAtOrderTime) AS TotalSales
FROM Customer C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN OrderContent OC ON O.OrderID = OC.OrderID
GROUP BY C.CustomerID, C.Name
ORDER BY TotalSales DESC;

-- Query 6: Most Active Customers by Order Count
-- Identify customers based on number of orders placed
SELECT 
    C.CustomerID, 
    C.Name, 
    COUNT(O.OrderID) AS TotalOrders
FROM Customer C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.Name
ORDER BY TotalOrders DESC;

-- Query 7: Average Order Value by Customer
-- Calculate average value of orders per customer
SELECT 
    C.CustomerID, 
    C.Name, 
    AVG(OC.Quantity * OC.PriceAtOrderTime) AS AvgOrderValue
FROM Customer C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN OrderContent OC ON O.OrderID = OC.OrderID
GROUP BY C.CustomerID, C.Name
ORDER BY AvgOrderValue DESC;

-- Query 8: Content Sales by Category
-- Analyze sales distribution across content types
SELECT 
    CT.ContentType,
    SUM(OC.Quantity * OC.PriceAtOrderTime) AS TotalSales
FROM OrderContent OC
JOIN Content C ON OC.ContentID = C.ContentID
JOIN ContentType CT ON C.ContentTypeID = CT.ContentTypeID
JOIN Orders O ON OC.OrderID = O.OrderID
WHERE EXTRACT(MONTH FROM O.OrderDate) = EXTRACT(MONTH FROM SYSDATE)
  AND EXTRACT(YEAR FROM O.OrderDate) = EXTRACT(YEAR FROM SYSDATE)
GROUP BY CT.ContentType
ORDER BY TotalSales DESC;
