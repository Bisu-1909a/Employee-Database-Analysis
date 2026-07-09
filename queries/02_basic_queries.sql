-- ==========================================
-- 1. Display all employees
-- ==========================================

SELECT * FROM employees;


-- ==========================================
-- 2. Employee Names
-- ==========================================

SELECT first_name,
       last_name
FROM employees;


-- ==========================================
-- 3. Employee Job Titles
-- ==========================================

SELECT employee_id,
       job_title
FROM employees;


-- ==========================================
-- 4. Employees Older Than 28
-- ==========================================

SELECT *
FROM employees
WHERE age > 28;


-- ==========================================
-- 5. Employees from Bhubaneswar
-- ==========================================

SELECT *
FROM employees
WHERE city = 'Bhubaneswar';


-- ==========================================
-- 6. Female Employees
-- ==========================================

SELECT *
FROM employees
WHERE gender = 'Female';


-- ==========================================
-- 7. IT Employees
-- ==========================================

SELECT *
FROM employees
WHERE department_id = 3;


-- ==========================================
-- 8. Employees Hired After 2022
-- ==========================================

SELECT *
FROM employees
WHERE hire_date > '2022-12-31';



-- ==========================================
-- 9. Sort by Age
-- ==========================================

SELECT *
FROM employees
ORDER BY age;


-- ==========================================
-- 10. Oldest Employees
-- ==========================================

SELECT *
FROM employees
ORDER BY age DESC;


-- ==========================================
-- 11. First Five Employees
-- ==========================================

SELECT *
FROM employees
ORDER BY employee_id
 LIMIT 5 ;


-- ==========================================
-- 12. Age Between 25 and 30
-- ==========================================

SELECT *
FROM employees 
WHERE age BETWEEN 25 AND 30;


-- ==========================================
-- 13. Name Starts With A
-- ==========================================

SELECT *
FROM employees
WHERE first_name LIKE 'A%';


-- ==========================================
-- 14. Recently Hired Employees
-- ==========================================

SELECT *
FROM employees
ORDER BY hire_date DESC;


-- ==========================================
-- 15. Distinct Cities
-- ==========================================

SELECT DISTINCT city
FROM employees;


