-- Active: 1771986623509@@127.0.0.1@3306@sql_select_statements
-- Understanding The LIMIT & OFFSET Keywords

-- The SQL LIMIT Keyword Allows To Specify The Number Of Records In The Result Set

-- Fetching Data From Table Without Limit
-- This Returns The Complete Data Inside The Table
SELECT first_name, age
FROM Customers;

-- Using LIMIT Keyword
SELECT first_name, age
FROM Customers
LIMIT 2;

-- Uderstanding The OFFSET Clause
-- Selects 2 rows starting from the fourth row.
-- OFFSET 3 means the first 3 rows are excluded.
SELECT first_name, last_name
FROM Customers
LIMIT 2 OFFSET 3;


SELECT * FROM Customers`
LIMIT 2 OFFSET 1
ORDER BY customer_id DESC;
