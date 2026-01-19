-- Task 3 SQL Queries
-- Dataset: Chinook Database
-- Tool: Free Online SQLite

-- 1. Check tables
SELECT name FROM sqlite_master WHERE type='table';

-- 2. View sample customers
SELECT * FROM Customer LIMIT 5;

-- 3. Filter invoices by country and sort
SELECT * FROM Invoice
WHERE BillingCountry = 'USA'
ORDER BY Total DESC;

-- 4. Country-wise total sales (exported to CSV)
SELECT BillingCountry, SUM(Total) AS total_sales
FROM Invoice
GROUP BY BillingCountry;

-- 5. Countries with sales > 100
SELECT BillingCountry, SUM(Total) AS total_sales
FROM Invoice
GROUP BY BillingCountry
HAVING SUM(Total) > 100;

-- 6. Invoices in date range
SELECT * FROM Invoice
WHERE InvoiceDate BETWEEN '2012-01-01' AND '2012-12-31';

-- 7. Customer name pattern search
SELECT * FROM Customer
WHERE FirstName LIKE 'A%';
