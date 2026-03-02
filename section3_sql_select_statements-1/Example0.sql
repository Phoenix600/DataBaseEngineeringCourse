CREATE PROCEDURE setup_sql_select_statements()
BEGIN
    CREATE DATABASE IF NOT EXISTS sql_select_statements;

    CREATE TABLE IF NOT EXISTS sql_select_statements.Customers
    (
        customer_id INT PRIMARY KEY,
        first_name VARCHAR(15),
        last_name VARCHAR(15),
        age INT,
        country VARCHAR(5)
    );

    INSERT IGNORE INTO sql_select_statements.Customers
    (customer_id, first_name, last_name, age, country) VALUES
    (1,'John','Doe',31,'USA'),
    (2,'Robert','Luna',22,'USA'),
    (3,'David','Robinson',22,'UK'),
    (4,'John','Reinhardt',25,'UK'),
    (5,'Betty','Doe',28,'UAE');

END;


-- Run Your Starter Scripts From Here

-- Switch database
USE sql_select_statements;

-- Call The Stored Procedure
CALL setup_sql_select_statements();

-- Fetch The Records From The Table
SELECT * FROM Customers;

-- Just In Case If You Mess Up The Table Data
TRUNCATE sql_select_statements.Customers;