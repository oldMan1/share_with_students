"""Practical 1: display all students using connect/cursor/execute/fetchall."""
from mysql_connection import connect_db

connection = connect_db()
cursor = connection.cursor()
try:
    cursor.execute("SELECT RollNumber, SName FROM STUDENT ORDER BY RollNumber")
    for roll, name in cursor.fetchall():
        print(roll, name)
finally:
    cursor.close()
    connection.close()
