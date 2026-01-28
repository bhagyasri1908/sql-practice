-- =========================================
-- SUBQUERIES & CASE WHEN
-- Topics:
-- 1. Subqueries
-- 2. Nested queries
-- 3. CASE WHEN
-- =========================================

-- Employees earning more than average salary
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- Employee(s) with the highest salary
SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

-- Employees who have placed at least one order
SELECT *
FROM employees
WHERE emp_id IN (
    SELECT DISTINCT emp_id
    FROM orders
);

-- Categorize employees based on salary
SELECT 
    name,
    salary,
    CASE
        WHEN salary >= 70000 THEN 'High'
        WHEN salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees;

-- Label employees as Senior or Junior based on join year
SELECT 
    name,
    join_date,
    CASE
        WHEN join_date <= '2020-01-01' THEN 'Senior'
        ELSE 'Junior'
    END AS experience_level
FROM employees;
