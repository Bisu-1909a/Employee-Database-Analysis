-- ==========================================
-- 1. High Risk Employees
-- ==========================================

SELECT
    employee_name,
    department_name,
    job_title,
    performance_score,
    attendance_percentage,
    risk_level
FROM employee_dashboard
WHERE risk_level = 'High'
ORDER BY performance_score ASC;


-- ==========================================
-- 2. Top 10 Performers
-- ==========================================

SELECT TOP 10
    employee_name,
    department_name,
    performance_score
FROM employee_dashboard
ORDER BY performance_score DESC;


-- ===========================================
-- 3. Highest Salary by Department
-- ===========================================
SELECT
    department_name,
    MAX(salary) AS Highest_Salary
FROM employee_dashboard
GROUP BY department_name
ORDER BY Highest_Salary DESC;


-- ==========================================
-- 4. Average Salary by Department 
-- ==========================================
SELECT
    department_name,
    ROUND(AVG(salary), 2) AS Average_Salary
FROM employee_dashboard
GROUP BY department_name
ORDER BY Average_Salary DESC;


-- ==========================================
-- 5. Employee Count by Risk Level
-- ==========================================
SELECT
    risk_level,
    COUNT(*) AS Total_Employees
FROM employee_dashboard
GROUP BY risk_level;


-- ==========================================
-- 6. Employees with High Performance and Attendance
-- ==========================================
SELECT
    employee_name,
    department_name,
    salary,
    performance_score,
    attendance_percentage
FROM employee_dashboard
WHERE performance_score >= 4.5
AND attendance_percentage >= 95
ORDER BY performance_score DESC;



-- ==========================================
-- 7. Average Performance Score by Department
-- ==========================================
SELECT
    department_name,
    ROUND(AVG(performance_score),2) AS Average_Performance
FROM employee_dashboard
GROUP BY department_name
ORDER BY Average_Performance DESC;


-- ==========================================
-- 8. Average Attendance Percentage by Department   
-- ==========================================
SELECT
    department_name,
    ROUND(AVG(attendance_percentage),2) AS Average_Attendance
FROM employee_dashboard
GROUP BY department_name
ORDER BY Average_Attendance DESC;


-- ==========================================
-- 9. Employees with Salary Above Average
-- ==========================================
SELECT
    employee_name,
    salary,
    performance_score
FROM employee_dashboard
ORDER BY salary DESC, performance_score DESC;


-- ==========================================
-- 10. Executive Dashboard
-- ==========================================
SELECT
    employee_name,
    department_name,
    job_title,
    salary,
    performance_score,
    attendance_percentage,
    risk_level
FROM employee_dashboard
ORDER BY
    risk_level,
    performance_score DESC,
    salary DESC;