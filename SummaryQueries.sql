/*
A Summary Query that counts unpaid invoices and calculates the total due
*/

SELECT COUNT(*) AS NumberOfInvoices, 
    SUM(InvoiceTotal - PaymentTotal - CreditTotal) AS TotalDue
FROM Invoices 
WHERE InvoiceTotal - PaymentTotal - CreditTotal > 0;

/*
A summary query that uses the COUNT(*), AVG, and SUM functions
*/

SELECT 'After 7/1/2022' AS SelectionDate, COUNT(*) AS NumberOfInvoices, 
    AVG(InvoiceTotal) AS AverageInvoiceAmount,
    SUM(InvoiceTotal) AS TotalInvoiceAmoiunt
FROM Invoices
WHERE InvoiceDate > '2022-07-01';

/*
A summary query that uses the MIN and MAX functions
*/

SELECT 'After 7/1/2022' AS SelectionDate, COUNT(*) AS NumberOfInvoices,
    MAX(InvoiceTotal) AS HighestInvoiceTotal, 
    MIN(InvoiceTotal) AS LowestInvoiceTotal
FROM Invoices
WHERE InvoiceDate > '2022-07-01';

/*
A summary query that works on non-numeric columns
*/

SELECT MIN(VendorName) AS FirstVendor,
    MAX(Vendorname) AS LastVendor, 
    COUNT(VendorName) AS NumberOfVendors
FROM Vendors;

/*
A summary query that uses the DISTINCT keyword
*/

SELECT COUNT(DISTINCT VendorID) AS NumberOfInvoices,
    COUNT(VendorID) AS NumberOfInvoices,
    AVG(InvoiceTotal) AS AverageInvoiceAmount, 
    SUM(InvoiceTotal) AS TotalInvoiceAmount
FROM Invoices
WHERE InvoiceDate > '2022-07-01';

/* 
The syntax of the SELECT statement with the GROUP BY clause and HAVING condition
*/

/*
SELECT select_list
FROM table_name
WHERE condition
GROUP BY group_by_list
HAVING having_condition
ORDER BY order_by_list;
*/

/*
A summary query that calculates the average invoice amount by vendor
*/

SELECT VendorID, AVG(InvoiceTotal) AS AverageInvoiceAmount
FROM Invoices
GROUP BY VendorID
HAVING AVG(InvoiceTotal) > 2000
ORDER BY AverageInvoiceAmount DESC;

/*
A summary query that counts the number of invoices by vendor
*/

SELECT VendorID, COUNT(*) AS InvoiceQuantity
FROM Invoices
GROUP BY VendorID;

/*
A summary query that calculates the number of invoices and the average invoice amount 
for the vendors in each state and city
*/

SELECT VendorState, VendorCity, 
    COUNT(*) AS InvoiceQty,
    AVG(InvoiceTotal) AS InvoiceAvg
FROM Invoices i 
    JOIN Vendors v ON i.VendorID = v.VendorID
GROUP BY VendorState, VendorCity
ORDER BY VendorState, VendorCity;

/*
A summary query that limits the groups to those with two or more invoices
*/

SELECT VendorState, VendorCity, COUNT(*) AS InvoiceQty,
    AVG(InvoiceTotal) AS InvoiceAvg
FROM Invoices i
    JOIN Vendors v ON i.VendorID = v.VendorID
GROUP BY VendorState, VendorCity
HAVING COUNT(*) >= 2
ORDER BY VendorState, VendorCity;

/*
A summary query with a search condition in the HAVING clause
*/

SELECT VendorName, COUNT(*) AS InvoiceQty,
    AVG(InvoiceTotal) AS InvoiceAvg
FROM Vendors JOIN Invoices ON Vendors.VendorID = Invoices.VendorID
GROUP BY VendorName
HAVING AVG(InvoiceTotal) > 500
ORDER By InvoiceQty DESC;

/*
A summary query with a search condition in the WHERE clause
*/

SELECT VendorName
    , COUNT(*) AS InvoiceQty
    , AVG(InvoiceTotal) AS InvoiceAvg
FROM Vendors JOIN Invoices ON Vendors.VendorID = Invoices.VendorID
WHERE InvoiceTotal > 500
GROUP BY VendorName
ORDER By InvoiceQty DESC;

/*
A summaryt query with a compound condition in the HAVING clause
*/

SELECT InvoiceDate
    , COUNT(*) AS InvoiceQty
    , SUM(InvoiceTotal) AS InvoiceSum
FROM Invoices
GROUP BY InvoiceDate
HAVING InvoiceDate BETWEEN '2023-01-01' AND '2023-01-31'
    AND COUNT(*) > 1
    AND SUM(InvoiceTotal) > 100
ORDER BY InvoiceDate DESC;

/*
The same query coded with a WHERE clause
*/

SELECT InvoiceDate
    , COUNT(*) AS InvoiceQty
    , SUM(InvoiceTotal) AS InvoiceSum
FROM Invoices
WHERE InvoiceDate BETWEEN '2023-01-01' AND '2023-01-31'
GROUP BY InvoiceDate
HAVING COUNT(*) > 1
    AND SUM(InvoiceTotal) > 100
ORDER BY InvoiceDate DESC;

/*
A summary query that includes a final summary row
summary extensions: ROLLUP, CUBE, GROUPING SETS and the OVER() clause
*/

SELECT VendorID
    , COUNT(*) AS InvoiceCount
    , SUM(InvoiceTotal) AS LowestInvoiceTotal
FROM Invoices
GROUP BY ROLLUP(VendorID);
-- Another way to code the GROUP BY clause,
-- GROUP BY VendorID WITH ROLLUP;

/*
A Summary query that includes a summary row for each grouping level 
*/

SELECT VendorState, VendorCity, COUNT(*) AS QtyVendors
FROM Vendors
WHERE VendorState IN ('IA', 'NJ')
GROUP BY ROLLUP(VendorState, VendorCity)
-- Another way to code the GROUP BY clause,
-- GROUP BY VendorState, VendorCity WITH ROLLUP
ORDER BY VendorState DESC, VendorCity DESC;

/*
A summary query that includes a final summary row
*/

SELECT VendorID, COUNT(*) AS InvoiceCount,
    SUM(InvoiceTotal) AS InvoiceTotal
FROM Invoices
GROUP BY CUBE(VendorID);
-- Another way to code the GROUP BY clause,
-- GROUP BY VendorID WITH CUBE;

/*
A summary query that includes a summary row for each set of groups
*/

SELECT VendorState, VendorCity, COUNT(*) AS QtyVendors
FROM Vendors
WHERE VendorState IN ('IA', 'NJ')
GROUP BY CUBE(VendorState, VendorCity)
-- Another way to code the GROUP BY clause,
-- GROUP BY VendorState, VendorCity WITH CUBE
ORDER BY VendorState DESC, VendorCity DESC;

/*
A summary query with two groups
*/

SELECT VendorState
, VendorCity
, COUNT(*) AS QtyVendors
FROM Vendors
WHERE VendorState IN ('IA', 'NJ')
GROUP BY GROUPING SETS (VendorState, VendorCity)
ORDER BY VendorState DESC, VendorCity DESC;

/*
A summary query with a composite grouping
*/

SELECT VendorState
    , VendorCity
    , VendorZipCode
    , COUNT(*) AS QtyVendors
FROM Vendors
WHERE VendorState IN ('IA', 'NJ')
GROUP BY GROUPING SETS (
    (VendorState, VendorCity),
    VendorState, VendorZipCode, ()
)
ORDER BY VendorState DESC, VendorCity DESC;

-- A summary query with a group that uses the ROLLUP operator
-- GROUP BY GROUPING SETS(ROLLUP(VendorState, VendorCity), VendorZipCode)

/*
The Syntax of the OVER() clause
*/

aggregate_function OVER ([partition_by_clause] [order_by_clause])

/*
A query that groups the summary data by date
*/

SELECT InvoiceNumber, InvoiceDate, InvoiceTotal,
    SUM(InvoiceTotal) OVER (PARTITION BY InvoiceDate) AS DateTotal,
    COUNT(InvoiceTotal) OVER (PARTITION BY InvoiceDate) AS DateCount,
    AVG(InvoiceTotal) OVER (PARTITION BY InvoiceDate) AS DateAvg
FROM Invoices;

/*
A query that calculates a cumulative total and moving avgerage
*/

SELECT InvoiceNumber, InvoiceDate, InvoiceTotal,
    SUM(InvoiceTotal) OVER (ORDER BY InvoiceDate) AS CumTotal,
    COUNT(InvoiceTotal) OVER (ORDER BY InvoiceDate) AS Count,
    AVG(InvoiceTotal) OVER (ORDER BY InvoiceDate) AS MovingAvg
FROM Invoices;

/*
The same query grouped by TermsID
*/
SELECT InvoiceNumber, TermsID, InvoiceDate, InvoiceTotal,
    SUM(InvoiceTotal) OVER (PARTITION BY TermsID ORDER BY InvoiceDate) AS CumTotal,
    COUNT(InvoiceTotal) OVER (PARTITION BY TermsID ORDER BY InvoiceDate) AS Count,
    AVG(InvoiceTotal) OVER (PARTITION BY TermsID ORDER BY InvoiceDate) AS MovingAvg
FROM Invoices;