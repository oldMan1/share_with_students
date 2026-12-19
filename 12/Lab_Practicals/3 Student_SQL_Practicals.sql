-- CLASS XII COMPUTER SCIENCE (083)
-- Database Management: SQL Practicals (MySQL)
-- Select your assigned database before executing these queries.
-- Execute the queries in sequence, preferably one at a time.




-- Q1. Create a STUDENT table with suitable attributes and a primary key.
CREATE TABLE STUDENT (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(30),
    Stream VARCHAR(15),
    Gender CHAR(1),
    Marks INT
);

-- Q2. Insert eight records into the STUDENT table.
INSERT INTO STUDENT VALUES
(1, 'Amit', 'Science', 'M', 85),
(2, 'Priya', 'Arts', 'F', 92),
(3, 'Rahul', 'Science', 'M', 76),
(4, 'Sneha', 'Arts', 'F', 88),
(5, 'Riya', 'Science', 'F', 95),
(6, 'Arjun', 'Arts', 'M', 65),
(7, 'Ananya', 'Science', 'F', 82),
(8, 'Rohit', 'Arts', 'M', 72);

-- Q3. Display all records of the STUDENT table.
SELECT * FROM STUDENT;

-- Q4. Add a new attribute named Age of integer data type.
ALTER TABLE STUDENT ADD Age INT;

-- Q5. Modify the data type of Marks to DECIMAL(5,2).
ALTER TABLE STUDENT MODIFY Marks DECIMAL(5,2);

-- Q6. Remove the attribute Age from the STUDENT table.
ALTER TABLE STUDENT DROP COLUMN Age;

-- Q7. Change Rahul's marks to 80 using his roll number.
UPDATE STUDENT SET Marks = 80 WHERE RollNo = 3;

-- Q8. Increase the marks of all Arts students by 2.
UPDATE STUDENT SET Marks = Marks + 2 WHERE Stream = 'Arts';

-- Q9. Display student records in ascending order of marks.
SELECT * FROM STUDENT ORDER BY Marks ASC;

-- Q10. Display student records in descending order of marks.
SELECT * FROM STUDENT ORDER BY Marks DESC;

-- Q11. Display student records in alphabetical order of names.
SELECT * FROM STUDENT ORDER BY Name ASC;

-- Q12. Delete the record of the student having roll number 8.
DELETE FROM STUDENT WHERE RollNo = 8;

-- Q13. Delete the records of students securing less than 70 marks.
DELETE FROM STUDENT WHERE Marks < 70;

-- Q14. Find the minimum marks in each stream.
SELECT Stream, MIN(Marks) FROM STUDENT GROUP BY Stream;

-- Q15. Find the maximum marks in each stream.
SELECT Stream, MAX(Marks) FROM STUDENT GROUP BY Stream;

-- Q16. Find the total marks in each stream.
SELECT Stream, SUM(Marks) FROM STUDENT GROUP BY Stream;

-- Q17. Find the number of students in each stream.
SELECT Stream, COUNT(*) FROM STUDENT GROUP BY Stream;

-- Q18. Find the average marks in each stream.
SELECT Stream, AVG(Marks) FROM STUDENT GROUP BY Stream;

-- Q19. Display minimum, maximum, total, count and average for each stream.
SELECT Stream, MIN(Marks), MAX(Marks), SUM(Marks), COUNT(*), AVG(Marks)
FROM STUDENT GROUP BY Stream;

-- Expected results after executing all preceding queries:
-- Arts:    90.00, 94.00, 184.00, 2, 92.00
-- Science: 80.00, 95.00, 342.00, 4, 85.50
