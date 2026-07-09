from database_manager import DatabaseManager
from csv_loader import CSVLoader


def main():
    print("=" * 50)
    print(" EmployeePulse Analytics ")
    print("=" * 50)

    # Create database
    db = DatabaseManager()
    db.create_database()

    # Load CSV data
    loader = CSVLoader()

    loader.load_csv("data/departments.csv", "departments")
    loader.load_csv("data/employees.csv", "employees")
    loader.load_csv("data/performance.csv", "performance")
    loader.load_csv("data/attendance.csv", "attendance")
    loader.load_csv("data/salary_history.csv", "salary_history")

    loader.close()

    print("All CSV files imported successfully.")


if __name__ == "__main__":
    main()
