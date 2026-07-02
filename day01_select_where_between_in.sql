-- ============================================================
-- Topic:    SELECT, WHERE, BETWEEN, IN, LIKE
-- Dataset:  awesome_chocolates (sales & people tables)
-- Tool:     MySQL Workbench
-- Author:   Anjani Rayudu
-- Date:     2026-07
-- ============================================================


-- -------------------------------------------------------
-- SETUP: Select the database and explore available tables
-- -------------------------------------------------------

USE awesome_chocolates;

SHOW TABLES;        -- List all tables in this database
DESC sales;         -- Show column names and data types for the sales table


-- -------------------------------------------------------
-- SECTION 1: SELECT — choosing which columns to return
-- -------------------------------------------------------

-- Return every column from the sales table
SELECT * 
FROM sales;

-- Return only specific columns (less data, faster query)
SELECT SPID, GeoID, PID, Amount
FROM sales;

-- Create a calculated column: Amount divided by Boxes
-- Using an alias to give it a readable name
SELECT 
    SPID, 
    GeoID, 
    PID, 
    Amount, 
    Boxes, 
    Amount / Boxes AS 'Amount Per Box'
FROM sales;

-- Return a single column only
SELECT SPID 
FROM sales;


-- -------------------------------------------------------
-- SECTION 2: WHERE — filtering rows by a condition
-- -------------------------------------------------------

-- Filter: only rows where Amount is greater than 1000
SELECT * 
FROM sales
WHERE Amount > 1000;

-- Filter with ORDER BY: same filter, sorted highest to lowest
SELECT * 
FROM sales
WHERE Amount > 1000
ORDER BY Amount DESC;

-- Filter: only sales from a specific geography (GeoID = G6)
SELECT * 
FROM sales
WHERE GeoID = 'G6' 
ORDER BY PID;

-- Filter using AND: Amount over 10,000 AND year is 2022
-- YEAR() is a MySQL function that extracts the year from a date
SELECT * 
FROM sales
WHERE Amount > 10000 
  AND YEAR(SaleDate) = 2022
ORDER BY Amount DESC;

-- Filter: Boxes sold is more than 0 and up to 50 (using comparison operators)
SELECT * 
FROM sales
WHERE Boxes > 0 
  AND Boxes <= 50
ORDER BY Amount DESC;


-- -------------------------------------------------------
-- SECTION 3: BETWEEN — cleaner range filtering
-- -------------------------------------------------------

-- BETWEEN is equivalent to: Boxes >= 0 AND Boxes <= 50
-- More readable than two separate conditions
SELECT * 
FROM sales
WHERE Boxes BETWEEN 0 AND 50
ORDER BY Boxes;


-- -------------------------------------------------------
-- SECTION 4: WEEKDAY() — filtering by day of the week
-- -------------------------------------------------------

-- WEEKDAY() returns a number: 0 = Monday, 1 = Tuesday ... 6 = Sunday
-- This query finds all sales made on a Tuesday
SELECT 
    SPID, 
    SaleDate, 
    Boxes, 
    WEEKDAY(SaleDate) AS 'Sale Day of Week'
FROM sales
WHERE WEEKDAY(SaleDate) = 1;


-- -------------------------------------------------------
-- SECTION 5: Exploring the people table
-- -------------------------------------------------------

-- View all records in the people table
SELECT * 
FROM people;


-- -------------------------------------------------------
-- SECTION 6: IN — filtering by a list of values
-- -------------------------------------------------------

-- NOTE: This query below has a common mistake — avoid it!
-- WHERE Team = 'Delish' or 'Jucies' does NOT work as expected in SQL.
-- The OR clause evaluates 'Jucies' as a non-zero value (always TRUE).
-- This accidentally returns ALL rows!
-- 
-- SELECT * FROM people
-- WHERE Team = 'Delish' or 'Jucies';   <-- BUG: do not use this pattern

-- CORRECT way: use IN() to match multiple values in one column
SELECT * 
FROM people
WHERE Team IN ('Delish', 'Jucies');


-- -------------------------------------------------------
-- SECTION 7: LIKE — pattern matching on text
-- -------------------------------------------------------

-- LIKE 'B%' finds all salespersons whose name starts with the letter B
-- % is a wildcard meaning "any characters after this"
SELECT * 
FROM people
WHERE Salesperson LIKE 'B%';

-- Other useful LIKE patterns (for future reference):
-- LIKE '%son'   → names ending in 'son'
-- LIKE '%ar%'   → names containing 'ar' anywhere
-- LIKE '_ohn'   → names where 2nd–4th characters are 'ohn' (e.g. John)
