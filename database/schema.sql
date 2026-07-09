-- ===========================================
-- EmployeePulse Analytics Database Schema
-- ===========================================

-- =========================
-- Departments Table
-- =========================
IF OBJECT_ID(N'departments', N'U') IS NULL
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    manager_name TEXT,
    location TEXT
);

-- =========================
-- Employees Table
-- =========================
IF OBJECT_ID(N'employees', N'U') IS NULL
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    gender TEXT,
    age INTEGER,
    city TEXT,
    hire_date TEXT,
    job_title TEXT,
    department_id INTEGER,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- =========================
-- Performance Table
-- =========================
IF OBJECT_ID(N'performance', N'U') IS NULL
CREATE TABLE performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    review_year INTEGER,
    performance_score REAL,
    promotion_status TEXT,
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

-- =========================
-- Attendance Table
-- =========================
IF OBJECT_ID(N'attendance', N'U') IS NULL
CREATE TABLE attendance (
    attendance_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    working_days INTEGER,
    present_days INTEGER,
    absent_days INTEGER,
    leave_days INTEGER,
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

-- =========================
-- Salary History Table
-- =========================
IF OBJECT_ID(N'salary_history', N'U') IS NULL
CREATE TABLE salary_history (
    salary_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    salary REAL,
    bonus REAL,
    effective_date TEXT,
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);
