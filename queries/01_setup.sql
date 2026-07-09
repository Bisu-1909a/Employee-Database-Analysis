-- ==========================================
-- EmployeePulse Analytics
-- Database Verification Queries
-- ==========================================

-- Show all departments
SELECT * FROM departments;

-- Show all employees
SELECT * FROM employees;

-- Show all performance records
SELECT * FROM performance;

-- Show all attendance records
SELECT * FROM attendance;

-- Show all salary history
SELECT * FROM salary_history;


-- ==========================================
-- Record Count Verification
-- ==========================================

SELECT COUNT(*) AS Total_Departments
FROM departments;

SELECT COUNT(*) AS Total_Employees
FROM employees;

SELECT COUNT(*) AS Total_Performance
FROM performance;

SELECT COUNT(*) AS Total_Attendance
FROM attendance;

SELECT COUNT(*) AS Total_Salary_Records
FROM salary_history;
