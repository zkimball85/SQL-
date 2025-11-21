-- these created copies for the assignment
-- something about messing up on a copy doesnt seem so serious. 
SELECT *
INTO CategoryCopy
FROM Categories

SELECT *
INTO CustomerCopy
FROM Customers

SELECT *
INTO ProductCopy
FROM Products

-- 1. Write an INSERT statement that adds this row to the Categories table:
-- CategoryName: Brass
-- Code the INSERT statement so SQL Server automatically generates the value for the CategoryID column.

-- ** by leaving out the categoryID column sql server auto fills the value
BEGIN TRAN

INSERT CategoryCopy (CategoryName)
OUTPUT INSERTED.*
VALUES ('Brass')

ROLLBACK TRAN
---------------------------------------------------------------------------------------------------

-- 2. Write an UPDATE statement that modifies the row you just added to the Categories table. 
-- This statement should change the CategoryName column to "Woodwinds", 
-- and it should use the CategoryID column to identify the row.
BEGIN TRAN

UPDATE CategoryCopy
SET CategoryName = 'Woodwinds'
OUTPUT
    DELETED.CategoryName AS OldName
    , INSERTED.CategoryName AS NewName
WHERE CategoryID = (7)

SELECT * FROM CategoryCopy

ROLLBACK TRAN
---------------------------------------------------------------------------------------------------

-- 3. Write a DELETE statement that deletes the row you added to the Categories table in exercise 1.
-- This statement should use the CategoryID column to identify the row.

BEGIN TRAN

DELETE FROM CategoryCopy
OUTPUT DELETED.CategoryName
WHERE CategoryName = 'Woodwinds'

ROLLBACK TRAN
SELECT * FROM CategoryCopy
---------------------------------------------------------------------------------------------------

-- 4. Write an INSERT statement that adds this row to the Products table:
-- ProductID: The next automatically generated ID 

-- CategoryID: 4
-- ProductCode: dgx_640
-- ProductName: Yamaha DGX 640 88-Key Digital Piano
-- Description: Long description to come.
-- ListPrice: 799.99
-- DiscountPercent: 0
-- DateAdded: Today's date/time.
-- Use a column list for this statement.
-- ** using a column list feels better to me, it helps me know im 
-- matching the correct values in the correct spots **
BEGIN TRAN

INSERT ProductCopy
    (CategoryID, ProductCode, ProductName, Description, ListPrice
    , DiscountPercent, DateAdded)
OUTPUT INSERTED.*
VALUES (4, 'dgx_640', 'Yamaha DGX 88-key Digital Piano', 'Long description to come'
, 799.99, 0, GETDATE())

ROLLBACK TRAN
---------------------------------------------------------------------------------------------------

-- 5. Write an UPDATE statement that modifies the product you added in exercise 4. 
-- This statement should change the DiscountPercent column from 0% to 35%.

BEGIN TRAN

UPDATE ProductCopy
SET DiscountPercent = 35
OUTPUT 
    DELETED.DiscountPercent AS OldPercent
    , INSERTED.DiscountPercent AS NewPercent
WHERE DiscountPercent = 0

ROLLBACK TRAN
---------------------------------------------------------------------------------------------------

-- 6. Write a DELETE statement that deletes the row in the Categories table that has an ID of 4. 
-- When you execute this statement, it will produce an error since the category has related rows in the Products table.
-- To fix that, precede the DELETE statement with another DELETE statement that deletes all products in this category.
-- ** I didnt have any issue running the statement with out the preceeding delete
-- makes me wonder is something I did is messed up, although I dont know where...

BEGIN TRAN

DELETE FROM ProductCopy
OUTPUT
    DELETED.ProductID
    , DELETED.ProductName
    , DELETED.CategoryID
WHERE CategoryID = 4
ROLLBACK TRAN

BEGIN TRAN

DELETE FROM CategoryCopy
OUTPUT DELETED.CategoryID
WHERE CategoryID = 4
SELECT * FROM CategoryCopy
ROLLBACK TRAN
---------------------------------------------------------------------------------------------------

-- 7. Write an INSERT statement that adds this row to the Customers table:
--  EmailAddress: rick@raven.com
--  Password: Make this no password by using an empty string (Just two single quotes ' ' )
--  FirstName: Rick
--  LastName: Raven
--  Use a column list for this statement.
BEGIN TRAN

INSERT CustomerCopy
    (EmailAddress, Password, FirstName, LastName
    )
OUTPUT INSERTED.*
VALUES ('rick@raven.com', '', 'Rick', 'Raven')

ROLLBACK TRAN
---------------------------------------------------------------------------------------------------

-- 8. Write an UPDATE statement that modifies the Customers table. 
-- Change the password column to "secret" for the customer with an email address of rick@raven.com.
BEGIN TRAN

UPDATE CustomerCopy
SET Password = 'secret'
OUTPUT
    INSERTED.Password AS NewPassword
WHERE EmailAddress = 'rick@raven.com'

ROLLBACK TRAN
SELECT * FROM CustomerCopy
---------------------------------------------------------------------------------------------------

-- 9. Write an UPDATE statement that modifies the Customers table. 
-- Change the password column to "reset" for every customer in the table. 
 
BEGIN TRAN

UPDATE CustomerCopy
SET Password = 'reset'
OUTPUT INSERTED.Password AS NewPassword
ROLLBACK TRAN

-- when you dont add a WHERE clause it will assign every password in customers
-- with reset