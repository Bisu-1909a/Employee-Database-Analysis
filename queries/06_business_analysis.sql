-- ==========================================
-- 1. Top 5 Highest Paid Employees
-- ==========================================

SELECT TOP 5
    e.first_name,
    e.last_name,
    d.department_name,
    s.current_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
JOIN salary_history s
ON e.employee_id = s.employee_id
ORDER BY s.current_salary DESC;


-- ==========================================
-- 2. Top 5 Best Performers
-- ==========================================

SELECT TOP 5
    e.first_name,
    e.last_name,
    d.department_name,
    p.performance_score
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
JOIN performance p
ON e.employee_id = p.employee_id
ORDER BY p.performance_score DESC;


-- ==========================================
-- 3. Promotion Candidates
-- ==========================================

SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    p.performance_score,
    a.attendance_percentage,
    s.current_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
JOIN performance p
ON e.employee_id = p.employee_id
JOIN attendance a
ON e.employee_id = a.employee_id
JOIN salary_history s
ON e.employee_id = s.employee_id
WHERE p.performance_score >= 4.5
AND a.attendance_percentage >= 95
ORDER BY p.performance_score DESC;


-- ==========================================
-- 4. Employees Needing Attention
-- ==========================================

SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    p.performance_score,
    a.attendance_percentage
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
JOIN performance p
ON e.employee_id = p.employee_id
JOIN attendance a
ON e.employee_id = a.employee_id
WHERE p.performance_score < 3
OR a.attendance_percentage < 90;


-- ==========================================
-- 5. Department Salary Ranking
-- ==========================================

SELECT
    d.department_name,
    ROUND(AVG(s.current_salary),2) AS Average_Salary
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
JOIN salary_history s
ON e.employee_id = s.employee_id
GROUP BY d.department_name
ORDER BY Average_Salary DESC;


-- ==========================================
-- 6. Department Performance Ranking
-- ==========================================

SELECT
    d.department_name,
    ROUND(AVG(p.performance_score),2) AS Average_Performance
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
JOIN performance p
ON e.employee_id = p.employee_id
GROUP BY d.department_name
ORDER BY Average_Performance DESC;



-- ==========================================
-- 7. Department Attendance Ranking
-- ==========================================

SELECT
    d.department_name,
    ROUND(AVG(a.attendance_percentage),2) AS Average_Attendance
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
JOIN attendance a
ON e.employee_id = a.employee_id
GROUP BY d.department_name
ORDER BY Average_Attendance DESC;


-- ==========================================
-- 8. Executive HR Dashboard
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
ORDER BY
    p.performance_score DESC,
    a.attendance_percentage DESC,
    s.current_salary DESC;