import csv
import sqlite3


class CSVLoader:
    """Loads CSV data into the SQLite database."""

    def __init__(self):
        self.connection = sqlite3.connect("database/employee.db")
        self.cursor = self.connection.cursor()

    def load_csv(self, csv_file, table_name):
        """Load a CSV file into a database table."""

        with open(csv_file, "r", newline="", encoding="utf-8") as file:
            reader = csv.reader(file)

            # Skip header row
            next(reader)

            for row in reader:
                placeholders = ",".join(["?"] * len(row))
                query = f"INSERT INTO {table_name} VALUES ({placeholders})"
                self.cursor.execute(query, row)

        self.connection.commit()

    def close(self):
        self.connection.close()
