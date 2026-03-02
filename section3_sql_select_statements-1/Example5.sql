-- Active: 1771986623509@@127.0.0.1@3306
-- Lesson On SQL SELECT AS Alias
-- Nicknanming tables or columns

SHOW TABLES;
SELECT *
FROM `Companies`;

-- AS keyword is used to give columns or tables a temporary name that can be used to identify that column or table later.

-- Syntax:

-- SELECT column_1 AS alias_1, 
--        column_2 AS alias_2, 
-- ... ...column_n AS alias_n
-- FROM table_name;

SELECT first_name
FROM Customers;

-- Nicknaming The Single Column
SELECT first_name as name
FROM Customers;

-- Using AS Keyword With More Than One Columns
SELECT  customer_id AS c_id,
        first_name  AS f_name,
        last_name   AS l_name
FROM Customers;

-- SQL AS With Expression
-- We can combine data from multiple columns and represent it in a single column using the CONCAT() function. For example,
SELECT CONCAT(first_name, ' ',last_name) AS full_name
FROM Customers;

-- SQL AS Keyword With Functions
SELECT COUNT(*) AS total_customers
FROM Customers;

-- SQL AS Keyword With Table
SELECT cu.first_name, cu.last_name,cu.country
FROM Customers AS cu;