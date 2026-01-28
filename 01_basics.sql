-- =========================================
-- SQL BASICS
-- Topics:
-- 1. SELECT
-- 2. Column Selection
-- 3. DISTINCT
-- =========================================

-- View all data from employees table
SELECT * FROM employees;

-- View only employee names and salaries
SELECT name, salary FROM employees;

-- Get unique departments
SELECT DISTINCT department FROM employees;

-- View all data from departments table
SELECT * FROM departments;

-- View all data from orders table
SELECT * FROM orders;
