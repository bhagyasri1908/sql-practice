-- =========================================
-- FILTERING & SORTING
-- Topics:
-- 1. WHERE
-- 2. AND / OR
-- 3. ORDER BY
-- 4. LIMIT
-- =========================================

-- Employees earning more than 50,000
SELECT *
FROM employees
WHERE salary > 50000;

-- IT employees earning more than 60,000
SELECT *
FROM employees
WHERE department = 'IT'
  AND salary > 60000;

-- HR or Sales employees
SELECT *
FROM employees
WHERE department = 'HR'
   OR department = 'Sales';

-- Sort employees by salary (highest to lowest)
SELECT *
FROM employees
ORDER BY salary DESC;

-- Top 3 highest paid employees
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 3;

-- Orders placed after Feb 2023
SELECT *
FROM orders
WHERE order_date > '2023-02-01'
ORDER BY order_date;
