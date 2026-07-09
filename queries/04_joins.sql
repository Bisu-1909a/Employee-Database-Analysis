-- ==========================================
-- 1. Employee and Department
-- ==========================================

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;



-- ==========================================
-- 2. Employee and Department Manager
-- ==========================================

SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    d.manager_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


-- ==========================================
-- 3. Employee and Performance Score
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    p.performance_score
FROM employees e
INNER JOIN performance p
ON e.employee_id = p.employee_id;


-- ==========================================
-- 4. Employee and Attendance Percentage
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    a.attendance_percentage
FROM employees e
INNER JOIN attendance a
ON e.employee_id = a.employee_id;


-- ==========================================
-- 5. Employee and Current Salary
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    s.current_salary
FROM employees e
INNER JOIN salary_history s
ON e.employee_id = s.employee_id;


-- ==========================================
-- 6. Comprehensive Employee Details
-- ==========================================
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    e.job_title,
    s.current_salary,
    p.performance_score,
    a.attendance_percentage
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN salary_history s
ON e.employee_id = s.employee_id
INNER JOIN performance p
ON e.employee_id = p.employee_id
INNER JOIN attendance a
ON e.employee_id = a.employee_id;


-- ==========================================
-- 7. Employees with Salary Above 60000
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    s.current_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN salary_history s
ON e.employee_id = s.employee_id
WHERE s.current_salary > 60000;


-- ==========================================
-- 8. Employees with Performance Score Above 4 
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    p.performance_score
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN performance p
ON e.employee_id = p.employee_id
WHERE p.performance_score > 4;


-- ==========================================
-- 9. Employees with Attendance Below 90%
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    a.attendance_percentage
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN attendance a
ON e.employee_id = a.employee_id
WHERE a.attendance_percentage < 90;


-- ==========================================
-- 10. Average Salary per Department    
-- ==========================================
SELECT
    d.department_name,
    ROUND(AVG(s.current_salary),2) AS Average_Salary
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
INNER JOIN salary_history s
ON e.employee_id = s.employee_id
GROUP BY d.department_name;


-- ==========================================
-- 11. Average Performance Score per Department
-- ==========================================
SELECT
    d.department_name,
    ROUND(AVG(p.performance_score),2) AS Average_Performance
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
INNER JOIN performance p
ON e.employee_id = p.employee_id
GROUP BY d.department_name;


-- ==========================================
-- 12. Average Attendance Percentage per Department
-- ==========================================
SELECT
    d.department_name,
    ROUND(AVG(a.attendance_percentage),2) AS Average_Attendance
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
INNER JOIN attendance a
ON e.employee_id = a.employee_id
GROUP BY d.department_name;


-- ==========================================
-- 13. Employees with Salary Above Average  
-- ==========================================
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS Employee_Name,
    d.department_name,
    e.job_title,
    s.current_salary,
    p.performance_score,
    a.attendance_percentage
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
JOIN salary_history s
ON e.employee_id = s.employee_id
JOIN performance p
ON e.employee_id = p.employee_id
JOIN attendance a
ON e.employee_id = a.employee_id
ORDER BY p.performance_score DESC,
         s.current_salary DESC;
