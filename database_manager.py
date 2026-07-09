import sqlite3


class DatabaseManager:
    """Handles SQLite database connection and schema creation."""

    def __init__(self):
        self.database_path = "database/employee.db"

    def create_database(self):
        """Create database and tables from schema.sql"""

        connection = sqlite3.connect(self.database_path)

        with open("database/schema.sql", "r") as file:
            schema = file.read()

        connection.executescript(schema)

        connection.commit()
        connection.close()

        print("Database created successfully.")
        
