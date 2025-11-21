-- EXAMPLE --

-- Making copies of tables
SELECT *
INTO GLAccountCopy
FROM GLAccounts;

BEGIN TRAN
    UPDATE Vendors
    SET VendorAddress1 = '4500 steilacoom blvd'
    WHERE VendorID = 1
    SELECT *
    FROM Vendors
ROLLBACK TRAN

-- to see the rows that have been effected

BEGIN TRAN
    DELETE FROM Invoices
    OUTPUT DELETED.*  --<--- shows result set for what you did
    WHERE PaymentTotal > 1000
ROLLBACK TRAN

-- INSERT clause

BEGIN TRAN
    INSERT INTO GLAccountCopy (AccountNo, AccountDescription)
    OUTPUT INSERTED.*
    VALUES (100, 'Joe''s Cash')
ROLLBACK TRAN