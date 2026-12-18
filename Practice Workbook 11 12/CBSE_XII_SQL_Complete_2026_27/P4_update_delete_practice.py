"""Practical 4: update and delete from isolated PRACTICE table."""
from mysql_connection import connect_db

roll = int(input("Practice row number to UPDATE: "))
new_marks = float(input("New marks: "))

connection = connect_db()
cursor = connection.cursor()
try:
    cursor.execute(
        "UPDATE PRACTICE SET Marks=%s WHERE PNo=%s", (new_marks, roll)
    )
    connection.commit()
    print("Rows updated:", cursor.rowcount)

    delete_roll = int(input("Practice row number to DELETE (0 to skip): "))
    if delete_roll != 0:
        cursor.execute("DELETE FROM PRACTICE WHERE PNo=%s", (delete_roll,))
        connection.commit()
        print("Rows deleted:", cursor.rowcount)
finally:
    cursor.close()
    connection.close()
