-- easy LEVEL1
SELECT * FROM sales;

-- 1)Show only the SaleDate, Amount, and Boxes columns from the sales table.
SELECT SaleDate, Amount, Boxes from sales;


-- 2)Find all sales where Boxes is greater than 500. Sort by Boxes from highest to lowest.
SELECT * FROM sales
WHERE Boxes > 500
ORDER BY Boxes desc; 


-- 3)Show all sales from GeoID = 'G1'. How many rows come back?
SELECT * FROM sales
WHERE GeoID = 'G1';  -- no rows are 1261


-- 4) Create a calculated column called 'Boxes Per Sale' by dividing Boxes by Amount. Show it alongside SPID and SaleDate.
SELECT SPID, SaleDate, Boxes/Amount as 'Boxes per Sale' 
FROM sales;

-- LEVEL2- MEDIUM
-- 1)Find all sales where Amount is between 5000 and 15000. Sort by Amount ascending.
SELECT * FROM sales
WHERE Amount between 5000 and 15000
ORDER BY Amount;

-- 2) Show all sales made on a Friday (hint: what number is Friday in MySQL's WEEKDAY()?). Include SPID, SaleDate, and Amount.
SELECT SPID, Saledate, Weekday(Saledate) AS 'DAY OF WEEK' FROM sales
WHERE weekday(Saledate) = 4;

-- 3) Find sales where Amount is over 8000 AND Boxes is less than 100. What does this tell you about those orders?
SELECT * FROM sales
WHERE Amount >8000 AND Boxes < 100; -- Its empty it means no records are there

-- 4)Show all sales from the year 2021 only. Use YEAR(SaleDate) in your WHERE clause.
SELECT * FROM sales
WHERE year(SaleDate) = 2021;

-- Harder — IN, LIKE, combined conditions
--  From the people table, find all salespeople whose name ends in the letter 's'. Use LIKE.
SELECT * FROM people
WHERE salesperson like '%S';

-- From the people table, show everyone who is in either the 'Tempo' or 'Yummies' or 'Delish' team — using a single IN clause. Then rewrite the same query using OR instead of IN. Which feels cleaner?
SELECT * FROM people
WHERE Team IN('Tempo', 'Yummies', 'Delish');



-- CASE OPERATOR
SELECT * FROM sales;
select SaleDate, Amount,
       case when Amount < 1000 then 'under 1k'
			when Amount < 5000 then 'under 5k'
            when Amount < 10000 then 'under 10k'
            else '10k or more'
       end
       as 'Amount category'
       from sales;
