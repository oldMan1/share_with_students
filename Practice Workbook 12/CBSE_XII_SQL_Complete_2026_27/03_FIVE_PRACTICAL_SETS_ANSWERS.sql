-- CBSE XII minimum FIVE SQL practical sets: model answers.
-- All are SELECT-only; no changes to the reference data.

-- SET 1. STUDENT: one table
-- Q1 Show all records.
SELECT * FROM STUDENT;
-- Q2 Show names and dates of birth.
SELECT SName, SDateofBirth FROM STUDENT;
-- Q3 Show students born before 2003-01-01.
SELECT SName FROM STUDENT WHERE SDateofBirth < '2003-01-01';
-- Q4 Show names beginning with A.
SELECT SName FROM STUDENT WHERE SName LIKE 'A%';
-- Q5 List names alphabetically.
SELECT RollNumber, SName FROM STUDENT ORDER BY SName;
-- Q6 Count students.
SELECT COUNT(*) AS TotalStudents FROM STUDENT;

-- SET 2. EMPLOYEE: one table
-- Q1 Show names and salaries of D01 employees.
SELECT EName, Salary FROM EMPLOYEE WHERE DeptId='D01';
-- Q2 Show distinct department IDs.
SELECT DISTINCT DeptId FROM EMPLOYEE;
-- Q3 Show annual pay with alias.
SELECT EName, Salary*12 AS AnnualSalary FROM EMPLOYEE;
-- Q4 Show salaries between 20000 and 50000 (inclusive).
SELECT EName, Salary FROM EMPLOYEE WHERE Salary BETWEEN 20000 AND 50000;
-- Q5 Show employees with missing bonus.
SELECT * FROM EMPLOYEE WHERE Bonus IS NULL;
-- Q6 Sort salaries from highest to lowest.
SELECT EName, Salary FROM EMPLOYEE ORDER BY Salary DESC;
-- Q7 Show employees with names ending in a.
SELECT EName FROM EMPLOYEE WHERE EName LIKE '%a';

-- SET 3. EMPLOYEE + DEPARTMENT: two tables
-- Q1 Show all 50 possible pairs (cartesian product).
SELECT * FROM EMPLOYEE, DEPARTMENT;
-- Q2 Show employee and department name using equi-join.
SELECT E.EName, D.DeptName FROM EMPLOYEE E, DEPARTMENT D
WHERE E.DeptId = D.DeptId;
-- Q3 Same result using JOIN ON.
SELECT E.EName, D.DeptName FROM EMPLOYEE E JOIN DEPARTMENT D
ON E.DeptId = D.DeptId;
-- Q4 Show department name and number of employees.
SELECT D.DeptName, COUNT(*) AS Staff
FROM EMPLOYEE E JOIN DEPARTMENT D ON E.DeptId=D.DeptId
GROUP BY D.DeptName;
-- Q5 Show departments with more than one employee.
SELECT D.DeptName, COUNT(*) AS Staff
FROM EMPLOYEE E JOIN DEPARTMENT D ON E.DeptId=D.DeptId
GROUP BY D.DeptName HAVING COUNT(*)>1;
-- Q6 Show employee name, department, and salary above 40000.
SELECT E.EName, D.DeptName, E.Salary
FROM EMPLOYEE E JOIN DEPARTMENT D ON E.DeptId=D.DeptId
WHERE E.Salary>40000;

-- SET 4. STUDENT + GUARDIAN: two tables
-- Q1 Show student and guardian name (linked rows only).
SELECT S.SName, G.GName FROM STUDENT S JOIN GUARDIAN G
ON S.GUID=G.GUID;
-- Q2 Show students whose guardian name begins with H.
SELECT S.SName FROM STUDENT S JOIN GUARDIAN G
ON S.GUID=G.GUID WHERE G.GName LIKE 'H%';
-- Q3 Find students for whom the guardian ID is missing (one table).
SELECT RollNumber, SName FROM STUDENT WHERE GUID IS NULL;
-- Q4 Show student name and guardian phone, ordered by student name.
SELECT S.SName, G.GPhone FROM STUDENT S JOIN GUARDIAN G
ON S.GUID=G.GUID ORDER BY S.SName;
-- Q5 Count students grouped by guardian ID (including missing ID).
SELECT GUID, COUNT(*) AS Students FROM STUDENT GROUP BY GUID;
-- Q6 Show guardian name and number of students linked to that guardian.
SELECT G.GName, COUNT(*) AS Students
FROM STUDENT S JOIN GUARDIAN G ON S.GUID=G.GUID
GROUP BY G.GName;

-- SET 5. UNIFORM + COST: two tables
-- Q1 Show all possible combinations (12 rows).
SELECT * FROM UNIFORM, COST;
-- Q2 Display name, size and price using equi-join.
SELECT U.UName, C.Size, C.Price
FROM UNIFORM U JOIN COST C ON U.UCode=C.UCode;
-- Q3 Show a natural join (4 linked rows and one UCode column).
SELECT * FROM UNIFORM NATURAL JOIN COST;
-- Q4 Show prices for shirts.
SELECT C.Size, C.Price FROM UNIFORM U JOIN COST C
ON U.UCode=C.UCode WHERE U.UName='Shirt';
-- Q5 Find lowest and highest price for each UCode.
SELECT UCode, MIN(Price) AS Lowest, MAX(Price) AS Highest
FROM COST GROUP BY UCode;
-- Q6 Show item name and average price for each item that has a size price.
SELECT U.UName, AVG(C.Price) AS AveragePrice
FROM UNIFORM U JOIN COST C ON U.UCode=C.UCode
GROUP BY U.UName;
