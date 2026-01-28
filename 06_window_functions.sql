-- =========================================
-- WINDOW FUNCTIONS
-- Topics:
-- 1. ROW_NUMBER
-- 2. RANK
-- 3. DENSE_RANK
-- 4. PARTITION BY
-- 5. Running totals
-- =========================================

-- Assign unique row numbers based on salary (highest first)
SELECT
    name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;

-- Rank employees by salary (with gaps)
SELECT
    name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- Dense rank employees by salary (no gaps)
SELECT
    name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;

-- Rank employees within each department
SELECT
    name,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS dept_rank
FROM employees;

-- Running total of order amount by date
SELECT
    order_date,
    amount,
    SUM(amount) OVER (
        ORDER BY order_date
    ) AS running_total
FROM orders;

-- Running total of sales per employee
SELECT
    emp_id,
    order_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY emp_id
        ORDER BY order_date
    ) AS employee_running_total
FROM orders;
