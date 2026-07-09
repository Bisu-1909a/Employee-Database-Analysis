-- ==========================================
-- 1. Total Employees
-- ==========================================

SELECT COUNT(*) AS Total_Employees
FROM employees;


-- ==========================================
-- 2. Average Age
-- ==========================================

SELECT ROUND(AVG(age),2) AS Average_Age
FROM employees;


-- ==========================================
-- 3. Youngest Employee
-- ==========================================

SELECT MIN(age) AS Youngest_Employee
FROM employees;


-- ==========================================
-- 4. Oldest Employee
-- ==========================================

SELECT MAX(age) AS Oldest_Employee
FROM employees;


-- ==========================================
-- 5. Employees per Department
-- ==========================================

SELECT department_id,
       COUNT(*) AS Total_Employees
FROM employees
GROUP BY department_id;

-- ==========================================
-- 6. Average Performance Score per Department
-- ==========================================

SELECT employee.department_id,
       ROUND(AVG(performance.performance_score),2) AS Average_Score
FROM employees employee
INNER JOIN performance
ON employee.employee_id = performance.employee_id
GROUP BY employee.department_id;

-- ==========================================
-- 7. Total Payroll
-- ==========================================
SELECT SUM(current_salary) AS Total_Payroll
FROM salary_history;


-- ==========================================
-- 8. Average Salary
-- ==========================================
SELECT ROUND(AVG(current_salary),2) AS Average_Salary
FROM salary_history;


--==========================================
-- 9. Highest Salary
--==========================================
SELECT MAX(current_salary) AS Highest_Salary
FROM salary_history;


-- ==========================================
-- 10. Lowest Salary
-- ==========================================
SELECT MIN(current_salary) AS Lowest_Salary
FROM salary_history;


-- ==========================================
-- 11. Departments with Average Performance Score Greater Than 4
-- ==========================================
SELECT employee.department_id,
       ROUND(AVG(performance.performance_score),2) AS Average_Score
FROM employees employee
INNER JOIN performance
ON employee.employee_id = performance.employee_id
GROUP BY employee.department_id
HAVING AVG(performance.performance_score) > 4;


-- ==========================================
-- 12. Average Attendance Percentage per Department
-- ==========================================
SELECT employee.department_id,
       ROUND(AVG(attendance.attendance_percentage),2) AS Average_Attendance
FROM employees employee
INNER JOIN attendance
ON employee.employee_id = attendance.employee_id
GROUP BY employee.department_id;
