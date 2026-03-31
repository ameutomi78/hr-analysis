-- HR ANALYSIS FOR A MULTINATIONAL COMPANY
-- Case Study :Title


-- DATA PROCESSING
-- trim data (CATEGORICAL COLUMNS)ng
UPDATE countries
SET country_name = TRIM(country_name);

-- rename colun
ALTER TABLE countries
RENAME COLUMN country_name TO country;

-- ALTER TABLE
-- CHANGE DATA TYPE
ALTER TABLE jobs 
MODIFY COLUMN job_title TEXT;

-- DUPLICATES
WITH  duplicates AS (
SELECT *, ROW_NUMBER () OVER(PARTITION BY employee_id ORDER BY employee_id) AS ROW_NUM
FROM employees)
SELECT *
FROM  Duplicate
WHERE  ROW_NUM>=1;


-- FILL NULLS AND BLANKS
UPDATE employees
SET phone_number = 'NOT STATED'
WHERE phone_number IS NULL;

ALTER TABLE employees ADD COLUMN  `role_level` VARCHAR (30);

UPDATE employees 
SET role_level = 'Top Management'
WHERE manager_id IS NULL;

UPDATE employees 
SET role_level = 'staff'
WHERE manager_id IS NOT NULL;

UPDATE employees 
SET manager_id = '200'
WHERE manager_id IS NULL;

UPDATE locations
SET state_province = 'unknown'
WHERE state_province IS NULL;

UPDATE locations
SET postal_code = 'unknown'
WHERE postal_code IS NULL;

UPDATE countries
SET  country = 'Hong Kong'
WHERE country = 'HongKong';


-- STANDARDIZATION OF DATA 
UPDATE `call center data`
SET `Waiting Time (AVG)` = UPPER(`Waiting Time (AVG)`);

UPDATE `employees`
SET `salary` = ROUND((`salary`),0); 

-- HR_ANALYSIS
-- 1  LIST ALL EMPLOYEES WITH THEIR DEPARTMENTS AND JOB TITLE
SELECT e.first_name, e.last_name, d. department_name, j. job_title
FROM employees e
JOIN departments d ON d.department_id= e.department_id
JOIN jobs j ON j.job_id = e. job_id
ORDER BY e.first_name ASC;

-- 2   TOP 5 HIGHEST PAID  EMPLOYEES AND THEIR DEPARTMENT
SELECT e.first_name, e.last_name, e.salary, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY e.salary DESC
LIMIT 5;

-- 3  AVERAGE, MINIMUM, AND MAX SALARY PER DEPARTMENT
SELECT d.department_name,
AVG( e.salary) AS avg_salary,
MAX( e.salary) AS max_salary,
MIN( e.salary) AS min_salary
FROM employees e
JOIN departments d ON d. department_id= e.department_id
GROUP BY d.department_name;

-- 5   WHAT EMPLOYEES ARE EARNING BELOW THEIR JOBS  MINIMUM SALARY
SELECT e.first_name, 
    e.last_name,
    e.salary AS actual_salary,
	j.min_salary AS minimum_salary
FROM employees e
JOIN jobs j ON j.job_id = e.job_id
WHERE e.salary <= j.min_salary;

-- 6  WHAT EMPLOYEES WHERE HIRED BEFORE 1995, ORDER BY HIRE DATE
SELECT e.first_name, e.last_name, hire_date AS 'date of employment'
FROM employees e
WHERE hire_date < '1995-01-01'
ORDER BY hire_date DESC;


-- 7 HOW MANY EMPLOYEE ARE THERE PER REGION
SELECT r.region_name AS region, COUNT(e.employee_id)
FROM  employees e
JOIN departments d ON d. department_id = e.department_id
JOIN locations l ON l.location_id = d.location_id
JOIN countries c ON c.country_id = l.country_id
JOIN regions r ON r.region_id = c.region_id
GROUP BY 1;


-- 8 WHICH EMPLOYEES HAVE DEPENDANTS AND HOW MANY DOES EACH 
SELECT e. first_name, e.last_name, count(ddt.dependent_id) AS 'count_dependent'
FROM employees e
JOIN dependents ddt ON ddt.employee_id = e.employee_id
GROUP BY ddt.employee_id;


-- 9  RANK EMPLOYEE WITHIN EACH DEPARTMENT BY SALARY
SELECT e.first_name, e.last_name, d.department_name, e.salary,
RANK () OVER(
	PARTITION BY e.department_id
    ORDER BY e.salary DESC
    ) AS salary_rank
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY d. department_name, salary_rank;

-- 10   WHICH DEPARTMENT HAVE AN AVERAGE SALARY EXCEEDING $8000 (USE CTE)
WITH dept_avg AS (
SELECT salary, department_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY 1,2
)
SELECT department_name, salary
FROM dept_avg da
JOIN departments d ON da. department_id = d.department_id
WHERE avg_salary >10000
ORDER BY 1;


-- 11 EMPLOYEE AS ENTRY,MID OR SENIOR BY SALARY
SELECT first_name, last_name, salary,
CASE WHEN salary<5000 THEN 'Entry Level'
WHEN salary >= 17000 THEN 'Senior Level'
ELSE 'Mid Level' END AS salary_band
FROM employees;


-- 12  WHICH EMPLOYEE EARN ABOVE THE COMPANY WIDE AVERAGE SALARY
SELECT first_name, last_name, salary
FROM  employees
WHERE salary > (
SELECT ROUND(AVG(salary),2)
FROM employees);

