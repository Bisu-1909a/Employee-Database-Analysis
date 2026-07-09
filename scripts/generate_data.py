import csv
import random
from datetime import datetime, timedelta

FIRST_NAMES = [
    "Aarav", "Vivaan", "Aditya", "Arjun", "Vihaan",
    "Ishaan", "Krishna", "Rohan", "Rahul", "Karan",
    "Priya", "Ananya", "Sneha", "Pooja", "Neha",
    "Diya", "Riya", "Aisha", "Kavya", "Meera"
]

LAST_NAMES = [
    "Sharma", "Patel", "Singh", "Das", "Roy",
    "Mishra", "Nayak", "Verma", "Gupta", "Kumar",
    "Reddy", "Joshi", "Sahu", "Mohanty", "Pradhan"
]

CITIES = [
    "Bhubaneswar",
    "Cuttack",
    "Bangalore",
    "Hyderabad",
    "Mumbai",
    "Delhi",
    "Pune",
    "Chennai",
    "Kolkata",
    "Jaipur"
]

JOB_TITLES = [
    "Business Analyst",
    "Data Analyst",
    "Software Engineer",
    "HR Executive",
    "Marketing Executive",
    "Finance Analyst",
    "Project Coordinator",
    "QA Engineer",
    "UI Designer",
    "System Administrator"
]

DEPARTMENTS = [1,2,3,4,5]

def generate_employees():

    with open(
        "data/employees.csv",
        "w",
        newline="",
        encoding="utf-8"
    ) as file:

        writer = csv.writer(file)

        writer.writerow([
            "employee_id",
            "first_name",
            "last_name",
            "gender",
            "age",
            "city",
            "department_id",
            "job_title",
            "hire_date"
        ])

        for employee_id in range(101,201):

            first = random.choice(FIRST_NAMES)
            last = random.choice(LAST_NAMES)

            gender = random.choice(["Male","Female"])

            age = random.randint(22,55)

            city = random.choice(CITIES)

            department = random.choice(DEPARTMENTS)

            job = random.choice(JOB_TITLES)

            hire = (
                datetime(2018,1,1)
                + timedelta(days=random.randint(0,2500))
            )

            writer.writerow([
                employee_id,
                first,
                last,
                gender,
                age,
                city,
                department,
                job,
                hire.strftime("%Y-%m-%d")
            ])

    print("100 Employees Generated.")
    
def main():

    print("="*50)
    print("EmployeePulse Analytics")
    print("="*50)

    generate_employees()

    print("\nDataset Generation Completed.")


if __name__ == "__main__":
    main()
    
