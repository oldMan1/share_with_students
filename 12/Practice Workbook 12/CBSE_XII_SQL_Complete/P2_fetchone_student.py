"""Practical 2: search by roll number using safe %s placeholder and fetchone."""
from mysql_connection import connect_db

roll = int(input("Enter roll number: "))
connection = connect_db()
cursor = connection.cursor()
try:
    cursor.execute(
        "SELECT RollNumber, SName, SDateofBirth FROM STUDENT WHERE RollNumber=%s",
        (roll,),
    )
    record = cursor.fetchone()
    if record is None:
        print("No student with that roll number")
    else:
        print("Roll, name, DOB:", record)
finally:
    cursor.close()
    connection.close()
