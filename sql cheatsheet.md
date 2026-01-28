SQL Cheat Sheet – Complete Guide
1️⃣ SELECT & Basics

Purpose: Retrieve data from tables.
Syntax:

SELECT column1, column2
FROM table_name;


Example:

SELECT name, salary FROM employees;


Notes:

* selects all columns.

Use DISTINCT to remove duplicates.

2️⃣ Filtering Rows (WHERE, AND, OR, Comparison)

Purpose: Filter data based on conditions.
Syntax:

SELECT columns
FROM table
WHERE condition1 AND/OR condition2;


Example:

SELECT * FROM employees
WHERE department = 'IT' AND salary > 60000;


Notes:

AND requires all conditions true.

OR requires any condition true.

3️⃣ Sorting & Limiting (ORDER BY, LIMIT)

Purpose: Sort results and restrict number of rows.
Syntax:

SELECT columns
FROM table
ORDER BY column ASC|DESC
LIMIT n;


Example:

SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;


Notes:

ASC is default.

Useful for top-N queries.

4️⃣ Aggregation (COUNT, SUM, AVG, MIN, MAX)

Purpose: Summarize numeric or row data.
Syntax:

SELECT AGG_FUNCTION(column)
FROM table;


Example:

SELECT COUNT(*) AS total_employees FROM employees;
SELECT AVG(salary) AS avg_salary FROM employees;


Notes:

Always used with numeric data.

Alias (AS) improves readability.

5️⃣ GROUP BY & HAVING

Purpose: Aggregate data by categories and filter groups.
Syntax:

SELECT column, AGG_FUNCTION(column)
FROM table
GROUP BY column
HAVING condition_on_aggregate;


Example:

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 55000;


Notes:

HAVING filters groups after aggregation.

WHERE filters rows before aggregation.

6️⃣ Joins (INNER, LEFT, RIGHT)

Purpose: Combine data from multiple tables.
Syntax:

SELECT columns
FROM table1
JOIN_TYPE table2
ON table1.col = table2.col;


Example (INNER JOIN):

SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.department = d.dept_name;


Notes:

INNER JOIN: only matching rows.

LEFT JOIN: all rows from left table, NULL if no match.

7️⃣ Subqueries

Purpose: Nest queries to use results in outer queries.
Syntax:

SELECT columns
FROM table
WHERE column IN (SELECT ...);


Example:

SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);


Notes:

Can return single value or multiple rows.

Useful for dynamic filtering.

8️⃣ CASE WHEN

Purpose: Conditional logic in queries.
Syntax:

SELECT column,
CASE
  WHEN condition1 THEN result1
  WHEN condition2 THEN result2
  ELSE result3
END AS alias
FROM table;


Example:

SELECT name, salary,
CASE
    WHEN salary >= 70000 THEN 'High'
    WHEN salary >= 50000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM employees;


Notes:

Converts numeric/text data into business categories.

9️⃣ Window Functions (ROW_NUMBER, RANK, DENSE_RANK, SUM OVER)

Purpose: Analyze data without collapsing rows.
Syntax:

FUNCTION() OVER (PARTITION BY column ORDER BY column)


Example:

SELECT name, salary,
ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;


Notes:

PARTITION BY separates groups.

Running totals: SUM(amount) OVER (ORDER BY date).

🔟 NULL Handling

Purpose: Handle missing or undefined data.
Syntax:

IS NULL / IS NOT NULL
COALESCE(column, default)


Example:

SELECT name, COALESCE(salary,0) AS salary_fixed FROM employees;


Notes:

COALESCE replaces NULL with default.

Critical for clean reports.

1️⃣1️⃣ String Functions

Purpose: Manipulate text.
Syntax:

UPPER(), LOWER(), SUBSTR(), LENGTH()


Example:

SELECT UPPER(name) AS upper_name FROM employees;
SELECT SUBSTR(name,1,3) AS short_name FROM employees;

1️⃣2️⃣ Date Functions

Purpose: Extract or filter date parts.
Syntax:

STRFTIME('%Y', date_column)


Example:

SELECT * FROM orders WHERE STRFTIME('%Y', order_date) = '2023';

1️⃣3️⃣ CTEs (WITH)

Purpose: Temporary result sets for cleaner queries.
Syntax:

WITH cte_name AS (
  SELECT ...
)
SELECT * FROM cte_name;


Example:

WITH ranked_employees AS (
    SELECT name, salary,
           RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employees
)
SELECT * FROM ranked_employees WHERE rnk <= 3;

1️⃣4️⃣ Indexes

Purpose: Improve query performance.
Syntax:

CREATE INDEX idx_name ON table(column);


Example:

CREATE INDEX idx_employees_salary ON employees(salary);

1️⃣5️⃣ Set Operators

Purpose: Combine or compare results of multiple queries.
Operators: UNION, UNION ALL, INTERSECT, EXCEPT
Example:

SELECT department FROM employees
UNION
SELECT dept_name FROM departments;

SELECT department FROM employees
INTERSECT
SELECT dept_name FROM departments;

1️⃣6️⃣ Constraints

Purpose: Enforce rules on table data.
Types: PRIMARY KEY, NOT NULL, UNIQUE, FOREIGN KEY, CHECK
Example:

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL UNIQUE,
    lead_emp_id INTEGER,
    FOREIGN KEY (lead_emp_id) REFERENCES employees(emp_id)
);

1️⃣7️⃣ Transactions

Purpose: Ensure atomic operations in multiple queries.
Syntax:

BEGIN TRANSACTION;
-- SQL commands
COMMIT;
-- or ROLLBACK;


Example:

BEGIN TRANSACTION;
INSERT INTO projects VALUES (...);
INSERT INTO projects VALUES (...);
COMMIT;


Notes:

Either all succeed or all fail.

Prevents data inconsistency.

1️⃣8️⃣ Views

Purpose: Reusable virtual tables.
Syntax:

CREATE VIEW view_name AS
SELECT columns FROM table WHERE conditions;


Example:

CREATE VIEW high_salary_employees AS
SELECT name, department, salary
FROM employees
WHERE salary > 60000;

SELECT * FROM high_salary_employees;

 


## 1️⃣ SELECT & Basics
**Purpose:** Retrieve data from tables.  
**Syntax:**  
```sql
SELECT column1, column2
FROM table_name;


Example:

SELECT name, salary FROM employees;


Notes:

* selects all columns.

DISTINCT removes duplicates.

2️⃣ Filtering Rows (WHERE, AND, OR)

Purpose: Filter data based on conditions.
Syntax:

SELECT columns
FROM table
WHERE condition1 AND/OR condition2;


Example:

SELECT * FROM employees
WHERE department = 'IT' AND salary > 60000;

3️⃣ Sorting & Limiting (ORDER BY, LIMIT)

Purpose: Sort results and restrict number of rows.
Syntax:

SELECT columns
FROM table
ORDER BY column ASC|DESC
LIMIT n;


Example:

SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;

4️⃣ Aggregation (COUNT, SUM, AVG, MIN, MAX)

Purpose: Summarize numeric data.
Example:

SELECT COUNT(*) AS total_employees FROM employees;
SELECT AVG(salary) AS avg_salary FROM employees;

5️⃣ GROUP BY & HAVING

Purpose: Aggregate data by categories and filter groups.
Example:

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 55000;

6️⃣ Joins (INNER, LEFT, RIGHT)

Purpose: Combine data from multiple tables.
Example:

SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.department = d.dept_name;

7️⃣ Subqueries

Purpose: Nest queries to use results in outer queries.
Example:

SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

8️⃣ CASE WHEN

Purpose: Conditional logic in queries.
Example:

SELECT name, salary,
CASE
    WHEN salary >= 70000 THEN 'High'
    WHEN salary >= 50000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM employees;

9️⃣ Window Functions (ROW_NUMBER, RANK, DENSE_RANK, SUM OVER)

Purpose: Analyze data without collapsing rows.
Example:

SELECT name, salary,
ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;

🔟 NULL Handling

Purpose: Handle missing data.
Example:

SELECT name, COALESCE(salary,0) AS salary_fixed FROM employees;

1️⃣1️⃣ String Functions

Example:

SELECT UPPER(name) AS upper_name FROM employees;
SELECT SUBSTR(name,1,3) AS short_name FROM employees;

1️⃣2️⃣ Date Functions

Example:

SELECT * FROM orders WHERE STRFTIME('%Y', order_date) = '2023';

1️⃣3️⃣ CTEs (WITH)

Example:

WITH ranked_employees AS (
    SELECT name, salary,
           RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employees
)
SELECT * FROM ranked_employees WHERE rnk <= 3;

1️⃣4️⃣ Indexes

Example:

CREATE INDEX idx_employees_salary ON employees(salary);

1️⃣5️⃣ Set Operators

Example:

SELECT department FROM employees
UNION
SELECT dept_name FROM departments;

SELECT department FROM employees
INTERSECT
SELECT dept_name FROM departments;

1️⃣6️⃣ Constraints

Example:

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL UNIQUE,
    lead_emp_id INTEGER,
    FOREIGN KEY (lead_emp_id) REFERENCES employees(emp_id)
);

1️⃣7️⃣ Transactions

Example:

BEGIN TRANSACTION;
INSERT INTO projects VALUES (...);
INSERT INTO projects VALUES (...);
COMMIT;

1️⃣8️⃣ Views

Example:

CREATE VIEW high_salary_employees AS
SELECT name, department, salary
FROM employees
WHERE salary > 60000;

SELECT * FROM high_salary_employees;



# 📝 SQL Cheat Sheet – Table Format (Quick Revision)

| Topic | Purpose / Use | Syntax | Example | Notes |
|-------|---------------|--------|---------|-------|
| SELECT | Retrieve data | `SELECT column1, column2 FROM table;` | `SELECT name, salary FROM employees;` | `*` selects all columns; use `DISTINCT` to remove duplicates |
| WHERE / AND / OR | Filter rows | `SELECT columns FROM table WHERE condition1 AND/OR condition2;` | `SELECT * FROM employees WHERE department='IT' AND salary>60000;` | Filters rows before aggregation |
| ORDER BY / LIMIT | Sort & limit results | `SELECT columns FROM table ORDER BY column ASC|DESC LIMIT n;` | `SELECT * FROM employees ORDER BY salary DESC LIMIT 3;` | `ASC` default, `DESC` for descending |
| COUNT / SUM / AVG / MIN / MAX | Aggregate numeric data | `SELECT AGG_FUNCTION(column) FROM table;` | `SELECT AVG(salary) AS avg_salary FROM employees;` | Use with `GROUP BY` for grouped aggregation |
| GROUP BY / HAVING | Aggregate by categories & filter groups | `SELECT column, AGG_FUNCTION(column) FROM table GROUP BY column HAVING condition;` | `SELECT department, AVG(salary) AS avg_salary FROM employees GROUP BY department HAVING AVG(salary)>55000;` | `HAVING` filters **aggregated groups** |
| INNER / LEFT JOIN | Combine tables | `SELECT columns FROM table1 JOIN_TYPE table2 ON table1.col=table2.col;` | `SELECT e.name, d.dept_name FROM employees e INNER JOIN departments d ON e.department=d.dept_name;` | `INNER JOIN` = matches only, `LEFT JOIN` = all left rows |
| Subquery | Nest queries | `SELECT columns FROM table WHERE column IN (SELECT ...);` | `SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);` | Can return single value or multiple rows |
| CASE WHEN | Conditional logic | `CASE WHEN condition THEN result ELSE result END AS alias` | `SELECT name, CASE WHEN salary>=70000 THEN 'High' ELSE 'Low' END AS category FROM employees;` | Converts data into business categories |
| ROW_NUMBER / RANK / DENSE_RANK / SUM OVER | Window functions | `FUNCTION() OVER (PARTITION BY col ORDER BY col)` | `SELECT name, ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num FROM employees;` | `PARTITION BY` separates groups; cumulative totals possible |
| IS NULL / COALESCE | Handle missing values | `column IS NULL` / `COALESCE(column, default)` | `SELECT COALESCE(salary,0) AS salary_fixed FROM employees;` | `COALESCE` replaces NULL |
| String functions | Manipulate text | `UPPER(col) / LOWER(col) / SUBSTR(col,start,len) / LENGTH(col)` | `SELECT UPPER(name) FROM employees; SELECT SUBSTR(name,1,3);` | Useful for formatting and cleaning |
| Date functions | Extract/filter date | `STRFTIME('%Y', date_column)` | `SELECT * FROM orders WHERE STRFTIME('%Y', order_date)='2023';` | Filter or extract year, month, day |
| CTE (WITH) | Temporary result sets | `WITH cte AS (SELECT ...) SELECT * FROM cte;` | `WITH ranked_employees AS (SELECT name,RANK() OVER (ORDER BY salary DESC) AS rnk FROM employees) SELECT * FROM ranked_employees WHERE rnk<=3;` | Makes complex queries readable |
| Index | Improve query performance | `CREATE INDEX idx_name ON table(column);` | `CREATE INDEX idx_employees_salary ON employees(salary);` | Speeds up SELECT; slows INSERT/UPDATE |
| Set Operators | Combine query results | `UNION / UNION ALL / INTERSECT / EXCEPT` | `SELECT department FROM employees UNION SELECT dept_name FROM departments;` | `UNION` removes duplicates, `UNION ALL` keeps them |
| Constraints | Enforce table rules | `PRIMARY KEY / NOT NULL / UNIQUE / FOREIGN KEY / CHECK` | `CREATE TABLE projects (project_id INTEGER PRIMARY KEY, project_name TEXT NOT NULL UNIQUE, lead_emp_id INTEGER, FOREIGN KEY (lead_emp_id) REFERENCES employees(emp_id));` | Ensures data integrity |
| Transactions | Atomic operations | `BEGIN TRANSACTION; SQL; COMMIT; / ROLLBACK;` | `BEGIN TRANSACTION; INSERT INTO projects VALUES(...); COMMIT;` | Either all changes succeed or none |
| Views | Reusable virtual tables | `CREATE VIEW view_name AS SELECT ...` | `CREATE VIEW high_salary_employees AS SELECT name, department, salary FROM employees WHERE salary>60000; SELECT * FROM high_salary_employees;` | Simplifies frequently used queries |
