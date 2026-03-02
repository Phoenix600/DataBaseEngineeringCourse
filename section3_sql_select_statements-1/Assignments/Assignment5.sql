-- Active: 1771986623509@@127.0.0.1@3306@sql_select_statements
-- 📘 Assignment: SQL Conversion Funnel Challenge

-- 📝 Write an SQL query to find the number of users who have logged in 
-- but haven't added products to the cart.

-- 📊 Suppose you have a table named Activities. 
-- The schema of this table is as follows:

-- 🗂️ Activities

-- Column Name      Data Type
-- --------------------------------
-- user_id          INT
-- session_id       INT
-- activity_date    DATE
-- activity_type    VARCHAR(100)

-- 🏢 Business Context:
-- Amazon seeks to enhance its conversion funnel by identifying users 
-- who log in but do not engage in key activities, such as adding products to their cart.

-- 🎯 Your Task:
-- Write an SQL query to find the number of distinct users 
-- who have logged in but haven't added products to the cart.

-- 💡 Hints:
-- 1. Identify users who performed the 'login' activity. 🔐
-- 2. Exclude users who have at least one 'add_to_cart' activity. 🛒
-- 3. Ensure each user is counted only once. 🔁
-- 4. You may use subqueries, NOT EXISTS, NOT IN, or GROUP BY with HAVING. 🧠



-- 🧪 Dummy Data Example:

-- user_id | session_id | activity_date | activity_type
-- -----------------------------------------------------
-- 1       | 101        | 2024-01-01    | login
-- 1       | 101        | 2024-01-01    | add_to_cart
-- 2       | 102        | 2024-01-02    | login
-- 3       | 103        | 2024-01-03    | login
-- 3       | 103        | 2024-01-03    | view_product
-- 4       | 104        | 2024-01-04    | login
-- 4       | 104        | 2024-01-04    | add_to_cart
-- 5       | 105        | 2024-01-05    | login
-- 6       | 106        | 2024-01-06    | add_to_cart

-- 📌 Explanation of Dummy Data:
-- User 1: Logged in and added to cart ❌ (should NOT be counted)
-- User 2: Logged in only ✅ (should be counted)
-- User 3: Logged in but did not add to cart ✅ (should be counted)
-- User 4: Logged in and added to cart ❌ (should NOT be counted)
-- User 5: Logged in only ✅ (should be counted)
-- User 6: Added to cart but never logged in ❌ (should NOT be counted)

-- 🛠️ Step 1: Write the SQL command to create the Activities table 
-- using the schema provided above.
    CREATE TABLE IF NOT EXISTS Activities
    (
        user_id INT,
        session_id INT,
        activity_date DATE,
        activity_type VARCHAR(100)
    );


-- 📥 Step 2: Insert sample data into the Activities table.
    INSERT INTO Activities (user_id, session_id, activity_date, activity_type) VALUES
    (1, 101, '2024-01-01', 'login'),
    (1, 101, '2024-01-01', 'add_to_cart'),
    (2, 102, '2024-01-02', 'login'),
    (3, 103, '2024-01-03', 'login'),
    (3, 103, '2024-01-03', 'view_product'),
    (4, 104, '2024-01-04', 'login'),
    (4, 104, '2024-01-04', 'add_to_cart'),
    (5, 105, '2024-01-05', 'login'),
    (6, 106, '2024-01-06', 'add_to_cart');

    SELECT * FROM `Activities`;

-- 🔎 Step 3: Write a query to list all users who performed the 'login' activity.
    SELECT *
    FROM Activities
    WHERE activity_type = 'login';


-- 🔎 Step 4: Write a query to list all users who performed the 'add_to_cart' activity.
    SELECT *
    FROM Activities
    WHERE activity_type = 'add_to_cart';

-- 🔎 Step 5: Write a query to count users who added products to the cart 
-- from the logged-in users list.
    SELECT COUNT(*) AS Logged_In_Customers_HAS_Added_Products
    FROM Activities WHERE activity_type = 'add_to_cart'


-- 🏁 Step 6: Write the final query to count the number of distinct users 
-- who logged in but never added products to the cart.
    SELECT COUNT(*) AS Logged_In_Customers_NOT_Added_Products
    FROM Activities WHERE activity_type != 'add_to_cart'