/*
1.Write a SELECT statement that joins the Categories table to the 
Products table and returns these columns:

CategoryName, ProductName, ListPrice.

Sort the result set by CategoryName and then by ProductName in ascending order.
*/

USE MyGuitarShop
SELECT CategoryName
    , ProductName
    , ListPrice
FROM Categories JOIN Products ON
    Categories.CategoryID = Products.CategoryID
ORDER BY CategoryName
    , ProductName;

--------------------------------------------------------------------------------
/*
2.Write a SELECT statement that joins the Customers table to the Addresses table 
and returns these columns: FirstName, LastName, Line1, City, State, ZipCode.

Return one row for each address for the customer with an email address of
allan.sherwood@yahoo.com.
*/
SELECT FirstName
    , LastName
    , Line1
    , City 
    , State 
    , ZipCode
FROM Customers JOIN Addresses ON
        -- Probably the most confusing part to me is the on condition, 
        -- For every customer, find the unique CustomerID, THEN go find the matching
        -- CustomerID in the Addresses table and connect those two rows. 
    Customers.CustomerID = Addresses.CustomerID
WHERE Customers.EmailAddress = 'allen.sherwood@yahoo.com';

----------------------------------------------------------------
/*
3.Write a SELECT statement that joins the Customers table to the 
Addresses table and returns these columns:

FirstName, LastName, Line1, City, State, ZipCode.

Return one row for each customer, but only return addresses that 
are the shipping address for a customer.
*/
SELECT FirstName
    , LastName
    , Line1
    , City 
    , State 
    , ZipCode
FROM Customers JOIN Addresses ON 
    Customers.ShippingAddressID = Addresses.AddressID;

--------------------------------------------------------------------------------

/*
4.Write a SELECT statement that joins the Customers, Orders, OrderItems, and Products tables.
This statement should return these columns:

LastName, FirstName, OrderDate, ProductName, ItemPrice, DiscountAmount, and Quantity.

Use aliases for the tables.
Sort the final result set by LastName, OrderDate, and ProductName.
*/

SELECT LastName
    , FirstName
    , OrderDate
    , ProductName
    , ListPrice
    , DiscountAmount
    , Quantity
FROM Customers c 
    JOIN Orders o ON
    c.CustomerID = o.CustomerID 
    JOIN OrderItems oi ON
    o.OrderID = oi.OrderID
    JOIN Products p ON
    oi.ProductID = p.ProductID
        -- WITHOUT ALIASES --
        -- FROM Customers JOIN Orders ON 
        -- Customers.CustomerID = Orders.CustomerID
        -- JOIN OrderItems ON
        -- Orders.OrderID = OrderItems.OrderID
        -- JOIN Products ON 
        -- OrderItems.ProductID = Products.ProductID
ORDER BY LastName
    , OrderDate
    , ProductName; 

------------------------------------------------------------------------------

/*
5.Write a SELECT statement that returns the ProductName and ListPrice columns 
from the Products table.

Return one row for each product that has the same list price as another product. 
(Hint: Use a self-join to check that the ProductID columns aren’t equal but the ListPrice 
column is equal.)
Sort the result set by ProductName.
*/
SELECT DISTINCT 
    p1.ProductName
    , p1.ListPrice
FROM Products p1 JOIN Products p2 ON 
    p1.ListPrice = p2.ListPrice AND
    p1.ProductID = p2.ProductID
ORDER BY p1.ProductName;

----------------------------------------------------------

/*
6.Write a SELECT statement that returns these two columns:

CategoryName The CategoryName column from the Categories table 
ProductID The ProductID column from the Products table

Return one row for each category that has never been used.
(Hint: Use an outer join and only return rows where the ProductID column contains a null value.)
*/
SELECT CategoryName
    , ProductID
FROM Categories LEFT JOIN Products  ON 
    Categories.CategoryID = Products.CategoryID; 

-------------------------------------------------------------

/*
7.Use the UNION operator to generate a result set consisting of three columns 
from the Orders table:

ShipStatus A calculated column that contains a value of SHIPPED or NOT SHIPPED

OrderID The OrderID column
OrderDate The OrderDate column

If the order has a value in the ShipDate column, the ShipStatus column should 
contain a value of SHIPPED. Otherwise, it should contain a value of NOT SHIPPED.
Sort the final result set by OrderDate
*/
    SELECT 'SHIPPED' AS ShipStatus
        , OrderID
        , OrderDate
    FROM Orders
    WHERE ShipDate IS NOT NULL
UNION
    SELECT 'NOT SHIPPED' AS ShipStatus
        , OrderID
        , OrderDate
    FROM Orders
    WHERE ShipDate IS NULL

ORDER BY OrderDate;