/*
1. Write a SELECT statement that returns all columns 
from the Vendors table inner-joined with the Invoices table
*/
USE AP

SELECT *
FROM Vendors JOIN Invoices 
    ON Vendors.VendorID = Invoices.VendorID


--------------------------------------------------------------------------

/*
2. Write a SELECT statement that returns four columns:

VendorName          From the Vendors table
InvoiceNumber       From the Invoices table
InvoiceDate         From the Invoices table
Balance             InvoiceTotal minus the sum of PaymentTotal and CreditTotal

The result set should have one row for each invoice with a non-zero balance. 
Sort the result set by VendorName in ascending order.
*/


SELECT 
      VendorName
    , InvoiceNumber
    , InvoiceDate
    , InvoiceTotal - (PaymentTotal + CreditTotal) AS Balance
FROM Vendors AS v 
    JOIN Invoices AS i 
        ON v.VendorID = i.VendorID
ORDER BY VendorName; 


------------------------------------------------------------------

/*
3. Write a SELECT statement that returns three columns:

VendorName              From the Vendors table

DefaultAccountNo        From the Vendors table

AccountDescription      From the GLAccounts table

The result set should have one row for each vendor, 
with the account number and account description for that 
vendor's default account number. Sort the result set by 
AccountDescription, then by VendorName.
*/

SELECT 
      VendorName
    , DefaultAccountNo
    , AccountDescription
FROM Vendors
    JOIN GLAccounts
        ON Vendors.DefaultAccountNo = GLAccounts.AccountNo 
ORDER BY AccountDescription, VendorName; 


-------------------------------------------------------------------------------

/*
4. Generate the same result set described in exercise 2, 
but with the implicit join syntax.
*/


SELECT 
      VendorName
    , InvoiceNumber
    , InvoiceDate
    , InvoiceTotal - (PaymentTotal + CreditTotal) AS Balance
FROM Vendors AS v, Invoices AS i
WHERE InvoiceTotal - (PaymentTotal + CreditTotal) > 0 
    AND v.VendorID = i.VendorID
ORDER BY VendorName;


-------------------------------------------------------------------------------

/*
5.Write a SELECT statement that returns five columns from three tables, 
all using column aliases:

Vendor                 VendorName column
Date                   InvoiceDate column
Number                 InvoiceNumber column
#                      InvoiceSequence column
LineItem               InvoiceLineItemAmount column

Assign the following correlation names to the tables:

v                    Vendors table
i                    Invoices table
li                   InvoiceLineItems table

Sort the final result set by Vendor, Date, Number, and #.
*/


SELECT 
    VendorName AS Vendor
    , InvoiceDate AS Date
    , InvoiceNumber AS Number
    , InvoiceSequence AS #
    , InvoiceLineItemAmount AS LineItem
FROM Vendors AS v 
    JOIN Invoices AS i ON v.VendorID = i.VendorID 
    JOIN InvoiceLineItems AS li ON i.InvoiceID = li.InvoiceID
ORDER BY Vendor
    , Date
    , Number
    , '#';


--------------------------------------------------------------------------

/*
6.Write a SELECT statement that returns three columns:

VendorID                        From the Vendors table

VendorName                      From the Vendors table

Name                            A concatenation of VendorContactFName and 
                                VendorContactLName, with a space in between

 The result set should have one row for each vendor whose contact has the 
 same first name as another vendors contact. Sort the final result set by Name.

Hint: Use a self-join
*/


SELECT DISTINCT 
      v1.VendorID
    , v1.VendorName
    , v1.VendorContactFName + ' ' + v1.VendorContactLName AS Name 
FROM Vendors AS v1
    JOIN Vendors AS v2 
    ON v1.VendorContactFName = v2.VendorContactFName 
    AND v1.VendorID <> v2.VendorID
ORDER BY Name;


-------------------------------------------------------------------------

/*
7.Write a SELECT statement that returns two columns from the GLAccounts table: 
AccountNo and AccountDescription. The result set should have one row for each 
account number that has never been used. Sort the final result set by AccountNo.

Hint: Use an outer join to the InvoiceLineItems table.
*/


SELECT 
      g.AccountNo
    , g.AccountDescription
FROM GLAccounts AS g 
    LEFT JOIN InvoiceLineItems AS li 
    ON g.AccountNo = li.AccountNo
WHERE li.AccountNo IS NULL 
ORDER BY g.AccountNo;
-- This Uses a Left Outer Join to find all accounts in the GLAccounts table that do not 
-- have a matching row in InvoiceLineItems table
-- Left Join includes all rows from the LEFT table regardless if they have a matching
-- row in the RIGHT table
-- the WHERE clause filters the result set effectively isolating accounts that were never used
-- I used g and li to alias my tables making it more readable/interpretable


---------------------------------------------------------------------------------

/*
8.Use the UNION operator to generate a result set consisting of two columns 
from the Vendors table: VendorName and VendorState. If the vendor is in California,
the VendorState value should be "CA" otherwise, the VendorState value should be
"Outside CA". Sort the final result set by VendorName
*/

-- A Union combines data from two or more tables. Instead of combining columns 
-- from base tables
-- A Union combines rows from two or more result sets


SELECT VendorName
    , 'CA' AS VendorState
FROM Vendors
WHERE VendorState = 'CA'
UNION
SELECT VendorName
    , 'Outside CA' AS VendorState
FROM Vendors
WHERE VendorState <> 'CA'
ORDER BY VendorName;



