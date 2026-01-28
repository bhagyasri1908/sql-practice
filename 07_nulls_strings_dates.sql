-- =========================================
-- NULL HANDLING, STRING & DATE FUNCTIONS
-- =========================================

-- -----------------------------------------
-- NULL HANDLING
-- -----------------------------------------

-- Find employees with NULL salary (example scenario)
SELECT *
FROM employees
WHERE salary IS NULL;

-- Replace NULL salary with 0
SELECT
    name,
    COALESCE(salary, 0) AS salary_fixed
FROM employees;

-- -----------------------------------------
-- STRING FUNCTIONS
-- -----------------------------------------

-- Convert employee names to uppercase
SELECT UPPER(name) AS upper_name
FROM employees;

-- Convert employee names to lowercase
SELECT LOWER(name) AS lower_name
FROM employees;

-- Length of employee names
SELECT
    name,
    LENGTH(name) AS name_length
FROM employees;

-- Extract first 3 characters from name
SELECT
    name,
    SUBSTR(name, 1, 3) AS short_name
FROM employees;

-- -----------------------------------------
-- DATE FUNCTIONS
-- -----------------------------------------

-- Employees who joined after 2020
SELECT *
FROM employees
WHERE join_date > '2020-12-31';

-- Extract year from join_date
SELECT
    name,
    STRFTIME('%Y', join_date) AS join_year
FROM employees;

-- Orders placed in 2023
SELECT *
FROM orders
WHERE STRFTIME('%Y', order_date) = '2023';
