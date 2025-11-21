/*
1) Write a SQL query that will return one row 
from the Products table 
that contains the total number of Products, 
the most expensive product using the MSRP column
and the total sum of all the quantityInStock for all products.
-- once you break down the question into sections its not to bad --
*/

SELECT COUNT(*) AS TotalProducts -- total num products means COUNT(*) star means all
    , MAX(MSRP) AS MostExpensive -- highest priced or most expensive
    , SUM(quantityInStock) AS TotalStock -- add quantity in stock for total stock
FROM Products; 


/*
2) Select all the columns from the offices table. Sort by
country, then state, then city.
*/

SELECT *            -- Not much to this one, this query flowed right off the tip of my fingers
FROM Offices
ORDER BY country, state, city;

/*
3) Select the employee number and employee name (firstName and
lastName) of all the employees who work in the Sydney
Australia office.
*/

SELECT employeeNumber
    , (firstName + ' ' + lastName) AS EmployeeName  -- while working out this problem i was running into an issue w/ this line
FROM Employees JOIN Offices                         -- it wouldnt recognize it with commas. I found out the + operator in this 
    ON Employees.officeCode = Offices.officeCode    -- statement is exclusive to microsoft sql, other programs (oracle etc) use
WHERE city = 'Sydney' AND country = 'Australia';    -- concat() for strings or the pipes 

/*
4) Select the CustomerName from the Customers table, and the
Representative name for that customer from the employees table
(Concatenate the employees lastname and firstname. Ex. Record
- “Ortiz, Joseph”). Give the customers table an alias
(correlation name) of C and the Employees table an alias of E.
Sort the result set by customer name.
*/

SELECT C.CustomerName   -- Im not a huge fan of single letter aliases not yet anyway
    , (lastName + ', ' + firstName) AS RepName
FROM Customers AS C JOIN Employees AS E
    ON C.salesRepEmployeeNumber = E.employeeNumber -- this was confusing at first tbh the aliases didnt help
ORDER BY C.CustomerName;

/*
5) Select all products that have the word “Renault” or “Mazda”
(do not include the quotes) in the productName column.
*/

SELECT * -- all products
FROM Products
WHERE productName LIKE '%Renault%' OR productName LIKE '%Mazda%'; -- % wildcard looks for those specific words in any product names

/*
6) Select the Products that THAT HAVE NOT been ordered. Use the
OrderDetails and Products table. The result set should contain
the productName column from the products table.
*/

SELECT productName
FROM Products LEFT JOIN OrderDetails -- haha for like 5 agonizing minutes I could not figure it out then I remembered your lecture
    ON Products.productCode = OrderDetails.productCode -- and bang there it was an outer JOIN, btw 85' supra is an amazing car!!
WHERE quantityOrdered IS NULL;

/*
7) Select orderNumber, orderDate, status, and comments 
for orders
whose shippedDate is between June 01, 2003 and April 01, 2004
and the status is “Cancelled” (don’t include the quotes). 
Sort the results by orderDate in descending order.
--when the question is split up like this its easier to translate to sql 
*/

SELECT orderNumber
    , orderDate
    , status 
    , comments 
FROM Orders             -- Note to self Dates need dashes and are order by year, month, day
WHERE shippedDate BETWEEN '2003-06-01' AND '2004-04-01' AND status = 'Cancelled'
ORDER BY orderDate DESC; --IRL this is relevant (DESC) as data changes day to day or minute to minute