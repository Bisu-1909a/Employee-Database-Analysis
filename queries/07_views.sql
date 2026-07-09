-- ==========================================
-- Employee Dashboard View
-- ==========================================

CREATE VIEW employee_dashboard AS

SELECT

    e.employee_id,

    e.first_name || ' ' || e.last_name AS employee_name,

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
ON e.employee_id = a.employee_id;


