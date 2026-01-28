-- =========================================
-- SAMPLE DATA FOR SQL PRACTICE
-- Database: SQLite
-- =========================================

-- Drop tables if they already exist (safe reruns)
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS orders;

-- =========================================
-- EMPLOYEES TABLE
-- =========================================
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    name TEXT,
    department TEXT,
    salary INTEGER,
    join_date DATE
);

INSERT INTO employees VALUES
(1, 'Asha', 'IT', 60000, '2021-03-01'),
(2, 'Ravi', 'HR', 45000, '2020-07-15'),
(3, 'Neha', 'IT', 75000, '2019-06-10'),
(4, 'Aman', 'Sales', 50000, '2022-01-20'),
(5, 'Pooja', 'HR', 52000, '2021-11-05');

-- =========================================
-- DEPARTMENTS TABLE
-- =========================================
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT
);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Sales');

-- =========================================
-- ORDERS TABLE (For analytics & window functions)
-- =========================================
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    order_date DATE,
    amount INTEGER
);

INSERT INTO orders VALUES
(101, 1, '2023-01-10', 12000),
(102, 1, '2023-02-15', 15000),
(103, 3, '2023-01-12', 20000),
(104, 4, '2023-03-05', 18000),
(105, 3, '2023-04-01', 22000);
