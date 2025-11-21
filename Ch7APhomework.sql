-- 1. Write SELECT INTO statements to create two test tables named
--  VendorCopy and InvoiceCopy that are complete copies of the Vendors and Invoices tables. 
--  If VendorCopy and InvoiceCopy already exist, first code two DROP TABLE statements to delete them.

DROP TABLE InvoiceCopy;
DROP TABLE VendorCopy;

SELECT *
INTO InvoiceCopy
FROM Invoices;

SELECT *
INTO VendorCopy
FROM Vendors;

--------------------------------------------------------------------------------------------------

-- 2. Write an INSERT statement that adds a row to the InvoiceCopy table with the following values:
-- VendorID:32
-- InvoiceTotal:$434.58
-- TermsID:2
-- InvoiceNumber:AX-014-027    <- use quotes for - or / seperated values as the computer see it as math problem if you dont
-- PaymentTotal:$0.00          <- trailing zeros dont matter 
-- InvoiceDueDate:07/8/16
-- InvoiceDate:06/21/16
-- CreditTotal:$0.00
-- PaymentDate:null

INSERT InvoiceCopy
    (VendorID, InvoiceTotal, TermsID, InvoiceNumber, PaymentTotal, InvoiceDueDate
    , InvoiceDate, CreditTotal, PaymentDate)
OUTPUT INSERTED.*                   --<-- shows you the actual table with changes not just 1 row affected message.
VALUES (32, 434.58, 2, 'AX-014-027', 0.0, '2016-07-08', '2016-06-21', 0.0, NULL)

--------------------------------------------------------------------------------------------------------

-- 3. Write an INSERT statement that adds a row to the VendorCopy table for each non-California vendor 
-- in the Vendors table. (This will result in duplicate vendors in the VendorCopy table.)
-- Note to self DO NOT USE select * for an insert statement when destination
-- table has an indentity column. 
-- use the drop down menu <-- to check commonalities between tables. 

INSERT VendorCopy (
    VendorName, VendorAddress1, VendorAddress2, VendorCity, VendorState, VendorZipCode
    , VendorPhone, VendorContactLName, VendorContactFName, DefaultTermsID, DefaultAccountNo
)
OUTPUT INSERTED.*
SELECT VendorName, VendorAddress1, VendorAddress2, VendorCity, VendorState, VendorZipCode
    , VendorPhone, VendorContactLName, VendorContactFName, DefaultTermsID, DefaultAccountNo
FROM Vendors
WHERE VendorState != 'CA';

--------------------------------------------------------------------------------------------------------

-- 4. Write and UPDATE statement that modifies the VendorCopy table. 
-- Change the default account number to 403 for each vendor that has a default account number of 400.

BEGIN TRAN

UPDATE VendorCopy
SET DefaultAccountNo = 403
OUTPUT 
    DELETED.DefaultAccountNo AS Old
    , INSERTED.DefaultAccountNo AS New
WHERE DefaultAccountNo = 400

ROLLBACK TRAN

--------------------------------------------------------------------------------------------------------

-- 5. Write an UPDATE statement that modifies the InvoiceCopy table. 
-- Change the PaymentDate to today's date and the PaymentTotal to the balance due for each invoice with a balance due. 
-- Set today's date with a literal date string, or use the GETDATE() function.

BEGIN TRAN

UPDATE InvoiceCopy
SET PaymentDate = GETDATE()
    , PaymentTotal = InvoiceTotal - CreditTotal 
 OUTPUT DELETED.PaymentDate AS OldDate
     , INSERTED.PaymentDate AS NewDate
WHERE (InvoiceTotal - PaymentTotal - CreditTotal) > 0;

ROLLBACK TRAN

--------------------------------------------------------------------------------------------------------

-- 6. Write an UPDATE statement that modifies the InvoiceCopy table. 
-- Change TermsID to 2 for each invoice that's from a vendor with a DefaultTermsID of 2. Use a subquery.

BEGIN TRAN

UPDATE InvoiceCopy
SET TermsID = 2
    (
        SELECT VendorID
        FROM Vendors
        WHERE DefaultTermsID = 2
    )


ROLLBACK TRAN

--------------------------------------------------------------------------------------------------------

-- 7.Solve exercise 6 using a join rather than a subquery.

BEGIN TRAN

UPDATE InvoiceCopy
SET TermsID = 2
FROM InvoiceCopy JOIN VendorCopy
    ON InvoiceCopy.VendorID = VendorCopy.VendorID
WHERE DefaultTermsID = 2

ROLLBACK TRAN

--------------------------------------------------------------------------------------------------------

-- 8. Write a DELETE statement that deletes all vendors in the state of Minnesota from the VendorCopy table.

BEGIN TRAN

DELETE FROM VendorCopy
OUTPUT DELETED.VendorState
WHERE VendorState = 'MN'

ROLLBACK TRAN

--------------------------------------------------------------------------------------------------------

-- 9. Write a DELETE statement for the VendorCopy table. 
-- Delete the vendors that are located in states from which no vendor has ever sent an invoice.
-- **Hint:** Use a subquery coded with "SELECT DISTINCT VendorState" introduced with the NOT IN operator. 
-- The subquery itself should return a list of states that DO have invoices. Then the outer query will delete Vendors not in those states

-- Breaking it up into blocks can really help with order of operations, treat each as its own
-- and at least for me if each works indepedent of the other they should work together.


BEGIN TRAN

DELETE FROM VendorCopy
WHERE VendorState NOT IN
    (
        SELECT DISTINCT VendorCopy.VendorState
        FROM VendorCopy JOIN InvoiceCopy
            ON VendorCopy.VendorID = InvoiceCopy.VendorID
    )

ROLLBACK TRAN 