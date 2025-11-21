/*
1.Write a SELECT statement that returns these columns:
The count of the number of orders in the Orders table
The sum of the TaxAmount columns in the Orders table
*/

SELECT COUNT(*) AS OrderCount -- COUNT(*) counts all the orders in the orders table and aliases it as OrderCount
    , SUM(TaxAmount) AS TaxTotal -- SUM() gives the total of the Tax amount as tax total 
FROM Orders;  -- the only thing it asked for was from the orders table 

/*
2.Write a SELECT statement that returns one row for each category that has products
with these columns:
The CategoryName column from the Categories table
The count of the products in the Products table
The list price of the most expensive product in the Products table
Sort the result set so the category with the most products appears first.
*/

SELECT CategoryName
    , COUNT(*) AS ProductCount -- shows how many are in that category
    , MAX(ListPrice) AS MostExpensiveProduct -- MAX() finds highest priced item 
FROM Categories JOIN Products
    ON Categories.CategoryID = Products.CategoryID
GROUP BY CategoryName -- you have to have a group by clause if you use aggregate functions
ORDER BY ProductCount DESC; -- desc to put most expensive at the top

/*
3.Write a SELECT statement that returns one row for each customer that has orders
with these columns:

The EmailAddress column from the Customers table

The sum of the item price in the OrderItems table multiplied by the
quantiy in the OrderItems table

The sum of the discount amount column in the OrderItems table
multiplied by the quantiy in the OrderItems table

Sort the result set in descending sequence by the item price total for each customer.
*/

SELECT EmailAddress -- this select statement will join three tables showing every order belonging to that distinct email address
    , SUM(OrderItems.ItemPrice * OrderItems.Quantity) AS ItemPriceTotal 
    -- had to reread this part of the ask a couple times, first time I had to do math inside the sum function
    , SUM(OrderItems.DiscountAmount * OrderItems.Quantity) AS DiscountTotal
FROM Customers JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
    JOIN OrderItems 
    ON Orders.OrderID = OrderItems.OrderID
GROUP BY EmailAddress
ORDER BY ItemPriceTotal DESC; -- sorts highest to lowest

/*
4.Write a SELECT statement that returns one row for each customer that has orders
with these columns:
The EmailAddress column from the Customers table
A count of the number of orders

The total amount for each order (Hint: First, subtract the discount
amount from the price. Then, multiply by the quantity.)

Return only those rows where the customer has more than than 1 order.
Sort the result set in descending sequence by the sum of the line item amounts.
*/

SELECT EmailAddress
    , COUNT(DISTINCT Orders.OrderID) AS OrderCount
    , SUM((OrderItems.ItemPrice - OrderItems.DiscountAmount) * OrderItems.Quantity) AS TotalAmount
FROM Customers JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
    JOIN OrderItems 
    ON Orders.OrderID = OrderItems.OrderID
GROUP BY EmailAddress
HAVING COUNT(DISTINCT Orders.OrderID) > 1
ORDER BY TotalAmount DESC;
-- I felt "stretched" with this one, maybe im tired or need a break but I felt this one was tough.

/*
5.Modify the solution to exercise 4 so it only counts and totals line items that have an
ItemPrice value that’s greater than 400.
*/

SELECT EmailAddress
    , COUNT(DISTINCT Orders.OrderID) AS OrderCount
    , SUM((OrderItems.ItemPrice - OrderItems.DiscountAmount) * OrderItems.Quantity) AS TotalAmount
FROM Customers JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
    JOIN OrderItems 
    ON Orders.OrderID = OrderItems.OrderID
WHERE OrderItems.ItemPrice > 400 -- the WHERE controls what is filtered in the select statement 
GROUP BY EmailAddress
HAVING COUNT(DISTINCT Orders.OrderID) > 1
ORDER BY TotalAmount DESC;

/*
6.Write a SELECT statement that answers this question: What is the total amount
ordered for each product? Return these columns:

The product name from the Products table
The total amount for each product in the OrderItems table (Hint: You can
calculate the total amount by subtracting the discount amount from the
item price and then multiplying it by the quantity)

Use the WITH ROLLUP operator to include a row that gives the grand total.
*/
--Ive started to break down the question/ask into seperate parts, I may have found my way. 

SELECT ProductName
    , SUM((OrderItems.ItemPrice - OrderItems.DiscountAmount) * OrderItems.Quantity) AS TotalAmount
FROM Products JOIN OrderItems
    ON Products.ProductID = OrderItems.ProductID
GROUP BY ProductName WITH ROLLUP; 

/*
7.Write a SELECT statement that answers this question: Which customers have
ordered more than one product? Return these columns:
The email address from the Customers table
The count of distinct products from the customer’s orders
*/
-- for the longest five minutes of my life i could not figure out what was wrong
-- JOINing another table was my last idea, i thought at first my COUNT() was messed up.
-- btw its really hard to understand the error messages all the time.

SELECT EmailAddress
    , COUNT(DISTINCT OrderItems.ProductID) AS ProductCount
FROM Customers JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID 
    JOIN OrderItems 
    ON Orders.OrderID = OrderItems.OrderID
GROUP BY EmailAddress
HAVING COUNT(DISTINCT OrderItems.OrderID) > 1 -- i wish this could be called using the alias
ORDER BY ProductCount;