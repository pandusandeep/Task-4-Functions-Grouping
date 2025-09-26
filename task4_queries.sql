-- Task 4: Aggregate Functions and Grouping

-- 1. Find total salary of employees by department
SELECT department_id, SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;

-- 2. Count employees in each department
SELECT department_id, COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;

-- 3. Find average salary by job role
SELECT job_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY job_id;

-- 4. Highest salary by department
SELECT department_id, MAX(salary) AS highest_salary
FROM employees
GROUP BY department_id;

-- 5. Departments with more than 5 employees
SELECT department_id, COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 5;

-- 6. Total salary rounded by department
SELECT department_id, ROUND(SUM(salary), 2) AS total_salary
FROM employees
GROUP BY department_id;

-- 7. Count distinct job roles in each department
SELECT department_id, COUNT(DISTINCT job_id) AS distinct_jobs
FROM employees
GROUP BY department_id;
