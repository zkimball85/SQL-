/*
1. Write a SELECT statement that returns two columns from the Invoices table: 
VendorID and PaymentSum, where PaymentSum is the sum of the PaymentTotal column. 
Group the result set by VendorID.
*/

SELECT VendorID
    , SUM(PaymentTotal) AS PaymentSum
FROM Invoices
GROUP BY VendorID;

/*
2.Write a SELECT statement that returns two columns: VendorName and PaymentSum, 
where PaymentSum is the sum of the PaymentTotal column. Group the result set by VendorName. 
Return only 10 rows, corresponding to the 10 Vendors who’ve been paid the most.
Hint: Use the TOP clause and join Vendors to Invoices.
*/

SELECT TOP 10 VendorName
    , SUM(PaymentTotal) AS PaymentSum
FROM Invoices JOIN Vendors 
    ON Invoices.VendorID = Vendors.VendorID
GROUP BY VendorName 
-- I had to add the order by in order to get vendors who've been paid the most.
-- without it, the return only showed the first ten vendors in alphabetical order.  
ORDER BY PaymentSum DESC;

/*
3. Write a SELECT statement that returns three columns: VendorName, InvoiceCount, and InvoiceSum. 
InvoiceCount is the count of the number of invoices, InvoiceSum is the sum of the InvoiceTotal column. 
Group the result set by the vendor. Sort the result set so that the vendor with the highest number of invoices appears first.
*/
 
 SELECT VendorName
    , COUNT(*) AS InvoiceCount 
    , SUM(InvoiceTotal) AS InvoiceSum
FROM Invoices JOIN Vendors 
    ON Invoices.VendorID = Vendors.VendorID
GROUP BY VendorName
ORDER BY InvoiceCount DESC; 

/*
4. Write a SELECT statement that returns three columns: AccountDescription, LineItemCount, 
and LineItemSum. LineItemCount is the number of entries in the InvoiceLineItems table that 
have that AccountNo. LineItemSum is the sum of the InvoiceLineItemAmount column for that AccountNo. 
Filter the result set to include only those rows with LineItemCount greater than 1. Group the result 
set by account description, and sort it be descending LineItemCount.
Hint: Join the GLAccounts table to the InvoiceLineItems table.
*/
-- Had some trouble with this one, kinda tricky how it was worded. 
-- JOIN GLAccounts, do not join vendors to invoices, Thanks for the hint!
-- the HAVING threw me off as well, i have to start seeing that as a filter. 
-- *remember the WHERE clause filters rows before they are grouped
-- *to filter after the GROUP BY clause you need to use the HAVING clause.

SELECT AccountDescription
    , COUNT(*) AS LineItemCount
    , SUM(InvoiceLineItemAmount) AS LineItemSum
FROM GLAccounts JOIN InvoiceLineItems 
    ON GLAccounts.AccountNo = InvoiceLineItems.AccountNo
GROUP BY AccountDescription
HAVING COUNT(*) > 1
ORDER BY LineItemCount DESC;

/*
5. Modify the solution to exercise 4 to filter for invoices dated from December 1, 2022 to February 28, 2023.
Hint: Join to the Invoices table to code a search condition based on InvoiceDate.
*/
-- Not to hard as long as the original (4) is correct. Join one more table (Invoices) since InvoiceDate 
-- only exists in the invoices table and use the WHERE BY clause to filter using the InvoiceDate.
 
SELECT AccountDescription
    , COUNT(*) AS LineItemCount
    , SUM(InvoiceLineItemAmount) AS LineItemSum
FROM GLAccounts JOIN InvoiceLineItems 
    ON GLAccounts.AccountNo = InvoiceLineItems.AccountNo
    JOIN Invoices -- add this to your JOIN 
    ON InvoiceLineItems.InvoiceID = Invoices.InvoiceID
WHERE InvoiceDate BETWEEN '2022-12-01' AND '2023-02-28'
GROUP BY AccountDescription
HAVING COUNT(*) > 1
ORDER BY LineItemCount DESC;

/*
6. Write a SELECT statement that answers the following question: 
What is the total amount invoiced for each AccountNo? Use the WITH ROLLUP operator to 
include a row that gives the grand total.

Hint: Use the InvoiceLineItemAmount column of the InvoiceLineItems table.
*/
 -- the line 'total amount invoiced for each accountno' was my hint on this one, total says sum 
 -- and it tells where to select from
 -- although the question was presented differently from the rest, i tried to think of IRL and how a manager
 -- boss would ask and work it from that angle. 

SELECT AccountNo 
    , SUM(InvoiceLineItemAmount) AS TotalAmount 
FROM InvoiceLineItems
GROUP BY AccountNo WITH ROLLUP;

/*
7. Write a SELECT statement that returns four columns: VendorName, AccountDescription, 
LineItemCount, and LineItemSum. LineItemCount is the row count, and LineItemSum is the sum of the 
InvoiceLineItemAmount column. For each vendor and account, return the number and sum of line items, 
sorted first by vendor, then by account description.

Hint: Use a four-table join.
*/
 
SELECT VendorName
    , AccountDescription
    , COUNT(*) AS LineItemCount
    , SUM(InvoiceLineItemAmount) AS LineItemSum
FROM Vendors JOIN Invoices 
    ON Vendors.VendorID = Invoices.VendorID -- link vendors to their invoices
    JOIN InvoiceLineItems 
    ON Invoices.InvoiceID = InvoiceLineItems.InvoiceID -- than link the invoices to their line items
    JOIN GLAccounts
    ON InvoiceLineItems.AccountNo = GLAccounts.AccountNo -- and than link line items to the accounts
GROUP BY VendorName, AccountDescription -- this "bundles" both vendor name and account description no guarantee how they will be sorted.
ORDER BY VendorName, AccountDescription; -- this "sorts" the lists in an organized way

/*
8. Write a SELECT statement that answers this question: Which vendors are being paid from more than 
one account? Return two columns: the vendor name and the total number of accounts that apply to that vendor’s invoices.

Hint: Use the DISTINCT keyword to count InvoiceLineItems.AccountNo.
*/
 
SELECT VendorName
    , COUNT(DISTINCT InvoiceLineItems.AccountNo) AS TotalAccounts -- Specify the table
FROM Vendors JOIN Invoices 
    ON Vendors.VendorID = Invoices.VendorID -- link vendors to their invoices
    JOIN InvoiceLineItems
    ON Invoices.InvoiceID = InvoiceLineItems.InvoiceID -- link invoices to their line items
GROUP BY VendorName
HAVING COUNT(DISTINCT InvoiceLineItems.AccountNo) > 1 -- This filter now matches the SELECT
ORDER BY VendorName; 
 
/*
[OPTIONAL] (Question 9 is an optional question. If you want to attempt this one you will need to use the Over clause)
9. Write a SELECT statement that returns six columns:
VendorID             From the Invoices table

InvoiceDate         From the Invoices table
InvoiceTotal         From the Invoices table
VendorTotal         The sum of the invoice totals for each vendor
Vendorcount        The count of invoices for each vendor
VendorAvg         The average of the invoice totals for each vendor

The result set should include the individual invoices for each vendor. 
(This returns an odd result set with individual invoice information next to grouped invoice information, that's why this question is optional)
*/

SELECT VendorID
    , InvoiceDate
    , InvoiceTotal
    , SUM(InvoiceTotal) OVER (PARTITION BY VendorID) AS VendorTotal
    , COUNT(*) OVER (PARTITION BY VendorID) AS VendorCount 
    , AVG(InvoiceTotal) OVER (PARTITION BY VendorID) AS VendorAvg
FROM Invoices;