-- Introduction To IN Operator

-- We use the IN operator with the WHERE clause to match values in a list.

-- Syntax:
-- SELECT column1, column2, ...  
-- FROM table
-- WHERE column IN (value1, value2, ...);

-- Selects The Row If The Country Is USA
SELECT first_name, last_name
FROM Customers
WHERE country IN ('USA');


-- Selects The Row If The Country Is USA OR UK
SELECT first_name, last_name
FROM Customers
WHERE country IN ('USA','UK');


