-- ==========================================
-- 1. Employees Above Average Salary
-- ==========================================

SELECT
    e.first_name,
    e.last_name,
    s.current_salary
FROM employees e
JOIN salary_history s
ON e.employee_id = s.employee_id
WHERE s.current_salary >
(
    SELECT AVG(current_salary)
    FROM salary_history
);


-- ==========================================
-- 2. Employees Below Average Age
-- ==========================================
SELECT *
FROM employees
WHERE age >
(
    SELECT AVG(age)
    FROM employees
);


-- ==========================================
-- 3. Employees with Performance Score Above Average
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    s.current_salary
FROM employees e
JOIN salary_history s
ON e.employee_id = s.employee_id
WHERE s.current_salary =
(
    SELECT MAX(current_salary)
    FROM salary_history
);


-- ==========================================
-- 4. Employees with Minimum Salary
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    s.current_salary
FROM employees e
JOIN salary_history s
ON e.employee_id = s.employee_id
WHERE s.current_salary =
(
    SELECT MIN(current_salary)
    FROM salary_history
);


-- ==========================================
-- 5. Employees with Maximum Performance Score
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    p.performance_score
FROM employees e
JOIN performance p
ON e.employee_id = p.employee_id
WHERE p.performance_score =
(
    SELECT MAX(performance_score)
    FROM performance
);


-- ==========================================
-- 6. Employees with Minimum Attendance Percentage
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    a.attendance_percentage
FROM employees e
JOIN attendance a
ON e.employee_id = a.employee_id
WHERE a.attendance_percentage =
(
    SELECT MIN(attendance_percentage)
    FROM attendance
);


-- ==========================================
-- 7. Employees in Departments Managed by David Wilson
-- ==========================================
SELECT
    first_name,
    last_name
FROM employees
WHERE department_id IN
(
    SELECT department_id
    FROM departments
    WHERE manager_name = 'David Wilson'
);


-- ==========================================
-- 8. Employees in the Department with the Most Employees
-- ==========================================
SELECT
    first_name,
    last_name
FROM employees
WHERE department_id =
(
    SELECT TOP 1 department_id
    FROM employees
    GROUP BY department_id
    ORDER BY COUNT(*) DESC
);


-- ==========================================
-- 9. Employees with Performance Score Above Average
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    p.performance_score
FROM employees e
JOIN performance p
ON e.employee_id = p.employee_id
WHERE p.performance_score >
(
    SELECT AVG(performance_score)
    FROM performance
);


-- ==========================================
-- 10. Employees with Attendance Above Average
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    a.attendance_percentage
FROM employees e
JOIN attendance a
ON e.employee_id = a.employee_id
WHERE a.attendance_percentage >
(
    SELECT AVG(attendance_percentage)
    FROM attendance
);


-- ==========================================
-- 11. Employees with Performance Score Above 4.5, Attendance Above 95%, and Salary Below Average
-- ==========================================
SELECT
    e.first_name,
    e.last_name,
    d.department_name,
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
WHERE p.performance_score >= 4.5
AND a.attendance_percentage >= 95
AND s.current_salary <
(
    SELECT AVG(current_salary)
    FROM salary_history
)
ORDER BY p.performance_score DESC;
