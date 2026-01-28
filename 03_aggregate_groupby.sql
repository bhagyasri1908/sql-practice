-- =========================================
-- AGGREGATE FUNCTIONS & GROUP BY
-- Topics:
-- 1. COUNT, SUM, AVG, MIN, MAX
-- 2. GROUP BY
-- 3. HAVING
-- =========================================

-- Total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Average salary of all employees
SELECT AVG(salary) AS avg_salary
FROM employees;

-- Highest and lowest salary
SELECT 
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- Department-wise employee count
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;

-- Department-wise average salary
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

-- Departments with average salary greater than 55,000
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 55000;

-- Total order amount per employee
SELECT emp_id, SUM(amount) AS total_sales
FROM orders
GROUP BY emp_id;
