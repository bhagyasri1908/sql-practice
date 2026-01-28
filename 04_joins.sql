-- =========================================
-- JOINS
-- Topics:
-- 1. INNER JOIN
-- 2. LEFT JOIN
-- 3. Understanding relationships
-- =========================================

-- INNER JOIN: Get employee name with department name
SELECT 
    e.emp_id,
    e.name,
    d.dept_name
FROM employees e
INNER JOIN departments d
    ON e.department = d.dept_name;

-- LEFT JOIN: Get all employees even if department doesn't match
SELECT 
    e.emp_id,
    e.name,
    d.dept_name
FROM employees e
LEFT JOIN departments d
    ON e.department = d.dept_name;

-- Join employees with their orders
SELECT 
    e.name,
    o.order_id,
    o.amount,
    o.order_date
FROM employees e
INNER JOIN orders o
    ON e.emp_id = o.emp_id;

-- Total sales amount per employee
SELECT 
    e.name,
    SUM(o.amount) AS total_sales
FROM employees e
INNER JOIN orders o
    ON e.emp_id = o.emp_id
GROUP BY e.name;
