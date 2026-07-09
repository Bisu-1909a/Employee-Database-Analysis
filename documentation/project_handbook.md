# EmployeePulse Analytics - Project Handbook

---

# Project Purpose

EmployeePulse Analytics is an HR Workforce Intelligence System developed using SQL and Python.

The objective of the project is to analyze employee information and generate business insights that help HR managers and executives make better decisions.

---

# Technologies Used

- SQL (SQLite)
- Python
- CSV
- VS Code
- GitHub

---

# Folder Explanation

---

## database/

Purpose:

Stores the SQLite database and database schema.

Files:

schema.sql

Contains all CREATE TABLE statements used to build the database.

employee.db

Stores all employee data.

---

## data/

Purpose:

Stores the raw CSV datasets imported into SQLite.

Files:

employees.csv

Employee master information.

departments.csv

Department information.

performance.csv

Performance ratings.

attendance.csv

Attendance records.

salary_history.csv

Employee salary details.

---

## queries/

Purpose:

Contains all SQL queries used for analysis.

Each SQL file focuses on one concept.

---

01_setup.sql

Creates and prepares the database.

---

02_basic_queries.sql

Basic SQL operations.

Concepts:

- SELECT
- WHERE
- ORDER BY
- LIMIT

---

03_aggregate.sql

Aggregate analysis.

Concepts:

- COUNT
- AVG
- MIN
- MAX
- SUM
- GROUP BY
- HAVING

---

04_joins.sql

Combines multiple tables.

Concepts:

- INNER JOIN

Purpose:

Generate complete employee information.

---

05_subqueries.sql

Nested SQL queries.

Purpose:

Solve advanced business questions.

---

06_business_analysis.sql

Business-focused SQL analysis.

Examples:

- Salary Analysis
- Attendance Analysis
- Department Analysis

---

07_views.sql

Creates SQL Views.

Purpose:

Create reusable business dashboards.

---

08_executive_dashboard.sql

Executive reports.

Purpose:

Provide management with important HR insights.

---

## reports/

Purpose:

Contains business reports written after SQL analysis.

Files:

executive_summary.md

Overall project summary.

salary_insights.md

Salary analysis report.

promotion_analysis.md

Promotion recommendation report.

business_recommendations.md

Business recommendations for management.

---

## scripts/

Purpose:

Contains Python automation scripts.

generate_data.py

Automatically generates realistic employee datasets.

---

## analysis.py

Purpose:

Testing and verifying database functionality.

Also used to preview SQL Views.

---

## csv_loader.py

Purpose:

Imports CSV files into SQLite.

---

## database_manager.py

Purpose:

Creates database connections and manages database operations.

---

# SQL Concepts Used

SELECT

Retrieve data.

WHERE

Filter records.

ORDER BY

Sort records.

GROUP BY

Create department summaries.

HAVING

Filter grouped data.

Aggregate Functions

Calculate totals and averages.

INNER JOIN

Combine employee information from multiple tables.

Subqueries

Answer advanced business questions.

Views

Create reusable dashboards.

CASE

Categorize employees into risk levels.

---

# Business Analysis Performed

- Employee Analysis

- Department Analysis

- Salary Analysis

- Attendance Analysis

- Performance Analysis

- Risk Analysis

- Promotion Analysis

- Executive Dashboard

---

# Project Outcome

The project demonstrates how SQL and Python can be combined to transform employee data into meaningful business intelligence.

The project also shows practical Business Analyst skills such as reporting, workforce analysis, and executive decision support.
