"""Practical 3: insert a new practice row, then commit and read rowcount."""
from mysql_connection import connect_db

roll = int(input("New practice number (e.g., 10): "))
name = input("Name: ").strip()
marks = float(input("Marks: "))

connection = connect_db()
cursor = connection.cursor()
try:
    sql = "INSERT INTO PRACTICE (PNo, PName, Marks) VALUES (%s, %s, %s)"
    cursor.execute(sql, (roll, name, marks))
    connection.commit()
    print("Rows inserted:", cursor.rowcount)
finally:
    cursor.close()
    connection.close()
