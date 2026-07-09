import sqlite3

connection = sqlite3.connect("database/employee.db")
cursor = connection.cursor()

# ==========================================
# Database Verification
# ==========================================

queries = [
    ("Departments", "SELECT COUNT(*) FROM departments"),
    ("Employees", "SELECT COUNT(*) FROM employees"),
    ("Performance", "SELECT COUNT(*) FROM performance"),
    ("Attendance", "SELECT COUNT(*) FROM attendance"),
    ("Salary History", "SELECT COUNT(*) FROM salary_history")
]

print("=" * 60)
print(" EmployeePulse Analytics - Database Verification")
print("=" * 60)

for title, query in queries:
    cursor.execute(query)
    count = cursor.fetchone()[0]
    print(f"{title:<20}: {count}")

# ==========================================
# Department with Maximum Employees
# ==========================================

cursor.execute("""
SELECT department_id
FROM employees
GROUP BY department_id
ORDER BY COUNT(*) DESC
LIMIT 1;
""")

print("\nDepartment with Maximum Employees:")
print(cursor.fetchall())

# ==========================================
# Create Employee Dashboard View
# ==========================================

cursor.executescript("""
DROP VIEW IF EXISTS employee_dashboard;

CREATE VIEW employee_dashboard AS

SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    d.department_name,
    e.job_title,
    s.salary,
    p.performance_score,
    ROUND((a.present_days * 100.0) / a.working_days, 2) AS attendance_percentage,
    
    CASE
        WHEN p.performance_score < 3
            AND (a.present_days * 100.0 / a.working_days) < 90
        THEN 'High'

        WHEN p.performance_score < 3
             OR (a.present_days * 100.0 / a.working_days) < 90
        THEN 'Medium'

        ELSE 'Low'
    END AS risk_level
    

FROM employees e

JOIN departments d
ON e.department_id = d.department_id

JOIN salary_history s
ON e.employee_id = s.employee_id

JOIN performance p
ON e.employee_id = p.employee_id

JOIN attendance a
ON e.employee_id = a.employee_id;
""")

connection.commit()

# ==========================================
# Preview Employee Dashboard
# ==========================================

cursor.execute("""
SELECT
    employee_name,
    department_name,
    performance_score,
    attendance_percentage,
    risk_level
FROM employee_dashboard
LIMIT 10;
""")

rows = cursor.fetchall()

print("\n" + "=" * 60)
print(" Employee Dashboard Preview")
print("=" * 60)

for row in rows:
    print(row)

connection.close()
