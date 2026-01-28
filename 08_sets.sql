-- =========================================
-- SET OPERATORS, CONSTRAINTS, TRANSACTIONS, VIEWS
-- =========================================

-- -----------------------------------------
-- SET OPERATORS
-- -----------------------------------------

-- UNION: Combine two SELECTs (unique results)
SELECT department FROM employees
UNION
SELECT dept_name FROM departments;

-- UNION ALL: Combine two SELECTs (duplicates allowed)
SELECT department FROM employees
UNION ALL
SELECT dept_name FROM departments;

-- INTERSECT: Common values between SELECTs
SELECT department FROM employees
INTERSECT
SELECT dept_name FROM departments;

-- EXCEPT: Values in first SELECT but not in second
SELECT department FROM employees
EXCEPT
SELECT dept_name FROM departments;

-- -----------------------------------------
  
