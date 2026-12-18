---
title: "SQL & Database Management"
subtitle: "CBSE Class XII Computer Science (083) | NCERT-aligned student handbook | 2026-27"
author: "Classroom & Lab Edition"
date: "October 2026"
lang: en
---

# How to use this handbook

**The boundary is the CBSE Computer Science (083) Class XII 2026-27 syllabus, Unit 3: Database Management (20 theory marks).** The teaching sequence and examples come from NCERT Class XII *Database Concepts* (Chapter 8, pp. 111-130) and *Structured Query Language* (Chapter 9, pp. 131-180). The small additions required by the current syllabus (particularly explicit two-table joins and Python-MySQL connectivity) are marked in this material.

**Practical assessment:** 4 SQL queries in the lab test (4 marks); at least 5 SQL-query sets using one or two tables in the report file; at least 4 Python-SQL connectivity programs. This handbook supplies five six-or-seven-question SQL sets and four companion Python programs. All SQL examples use **MySQL** syntax.

**What is intentionally NOT part of this syllabus-bound handbook:** NCERT's extra single-row functions (`POWER`, `ROUND`, `MOD`, `UCASE`, `MID`, date functions and so on), set-operation lessons (`UNION`, `INTERSECTION`, `SET DIFFERENCE`), subqueries, views, triggers, stored procedures, window functions, outer joins, server administration, and SQL permissions. They are not required to meet the specified SQL topics for 2026-27. Mathematical **operators** are included because the syllabus asks for them.

**Lab rule:** Run the reference setup once in your **own** assigned MySQL database. Never run commands that remove or modify records without checking the table and `WHERE` condition. Comments in runnable files begin with `--`.

# 1. Chapter 8: Why a database?

## 1.1 From files to databases

NCERT starts with a school maintaining separate files for student information and daily attendance. This creates problems when the same student name must be recorded in several places or corrected in multiple files. A *file* is a container of stored data; a **DBMS** is software that creates, stores, manages, retrieves, and modifies a database. An **RDBMS** organises related data into relations (tables).

| File-system limitation (NCERT §8.2.1) | Meaning in the school example |
|---|---|
| Difficulty in access | New application code may be needed for a new report. |
| Data redundancy | Same student/guardian information appears in different files. |
| Data inconsistency | One copy is updated but another copy is not. |
| Data isolation | Related information sits in separate files or formats. |
| Data dependence | Changing file format may force program changes. |
| Controlled data sharing | Hard to allow one user to read while another may edit. |

A related database stores the student name once and links attendance by roll number. The guardian's details are kept once and identified by a separate guardian ID. This is the exact idea behind NCERT's **STUDENT**, **GUARDIAN**, and **ATTENDANCE** relations.

## 1.2 Essential terminology

| Term | Correct Class XII meaning | Example |
|---|---|---|
| Relation | Table | `STUDENT` |
| Attribute | Column or field | `SName` |
| Tuple | Row or record | One student's details |
| Domain | Permitted kind/set of values | Integer values for roll number |
| Degree | Number of attributes (columns) | `STUDENT` has degree 4 |
| Cardinality | Number of tuples (rows) | `STUDENT` contains 6 rows in our sample |
| Database schema | Database design: tables, attributes, data types, relationships and constraints | Structure of StudentAttendance |
| Database instance | Data present at a particular moment | Current six student rows |
| Constraint | Restriction on permitted data | Roll number cannot repeat |
| Metadata | Data describing data; maintained in the data dictionary | Column names and types |
| Query | Request to retrieve or work with data | Names of absent students |

**Crucial distinction:** `CREATE TABLE` changes the *schema*. `INSERT`, `UPDATE` and `DELETE` change the *data/instance*. The order in which a DBMS displays rows is not guaranteed unless `ORDER BY` is used.

## 1.3 Keys (NCERT §8.5)

- **Candidate key:** Attribute (or minimal combination of attributes) able to uniquely identify a record. A table can have multiple candidates.
- **Primary key:** The selected candidate key used for uniquely identifying a row. It cannot be `NULL` or duplicated.
- **Alternate key:** Candidate key not chosen as the primary key.
- **Composite primary key:** Primary key formed from more than one column; NCERT attendance uses `(AttendanceDate, RollNumber)` because neither column alone is unique.
- **Foreign key:** Column in one relation that refers to a key in another relation, creating a link. Example: `STUDENT.GUID` refers to `GUARDIAN.GUID`. A foreign-key column may contain `NULL` if not forbidden by another constraint.

**Example of relational links** (NCERT Figure 8.5):

```text
GUARDIAN(GUID [PK], GName, GPhone, GAddress)
                  ^
                  | STUDENT.GUID [FK]
STUDENT(RollNumber [PK], SName, SDateofBirth, GUID)
                  ^
                  | ATTENDANCE.RollNumber [FK]
ATTENDANCE(AttendanceDate [part PK],
           RollNumber [part PK, FK], AttendanceStatus)
```

Why not choose the guardian's name or phone as a reliable primary key? Names can repeat and phone numbers may change; NCERT therefore uses a separate `GUID`. *We use invented textbook-style values only, not actual students' identity numbers.*

# 2. Introduction to SQL

SQL (**Structured Query Language**) is used to define data structures and to add, query, change, and remove data. It tells the DBMS **what** information is required, rather than requiring the user to program the low-level file-search process.

| Category | What it does | Syllabus commands |
|---|---|---|
| DDL - Data Definition Language | Creates/modifies/removes database and table structures | `CREATE`, `ALTER`, `DROP` |
| DML - Data Manipulation Language | Adds, changes or removes table data | `INSERT`, `UPDATE`, `DELETE` |
| Data retrieval | Reads requested table data | `SELECT` (NCERT includes it in broad data-manipulation teaching) |
| Inspection / choosing database | Shows/chooses existing objects | `SHOW`, `USE`, `DESCRIBE` / `DESC` |

**Writing conventions:**

- End every SQL statement with `;`. Keywords are not case-sensitive, so `SELECT` and `select` mean the same thing.
- Use **single quotes** around string values and dates: `'D01'`, `'2003-05-15'`. Numeric values are written without quotes: `5000`, `28`.
- Use the date format `'YYYY-MM-DD'`. `NULL` is a keyword, **not** the string `'NULL'`.
- In Linux-based MySQL, database and table names can be case-sensitive. Keep spellings consistent (`STUDENT` vs `student`). This matters with cloud MySQL.
- The `mysql>` or `->` shown in textbook screenshots is a shell prompt, **not part of an SQL command**. In DbGate paste only the SQL.

# 3. MySQL data types and constraints

## 3.1 The five prescribed data types

| Data type | Meaning | Typical use |
|---|---|---|
| `CHAR(n)` | Fixed-length string (with permitted maximum length `n`) | 10-character phone number, code |
| `VARCHAR(n)` | Variable-length string, up to `n` characters | Names, addresses |
| `INT` | Whole number | Roll number, marks expressed as integer |
| `FLOAT` | Floating-point number | Numerical values with fractional parts |
| `DATE` | Calendar date | Date of birth |

In MySQL, `CHAR(10)` and `VARCHAR(10)` both accept strings, but `CHAR` is fixed length whereas `VARCHAR` varies with the content. Phone numbers are best treated as **strings**, since they are identifiers, not amounts to be added. A date is stored in `YYYY-MM-DD` format.

## 3.2 Constraints assessed in SQL

| Constraint | Effect | Example |
|---|---|---|
| `NOT NULL` | A value must be supplied | `SName VARCHAR(20) NOT NULL` |
| `UNIQUE` | Repeated non-NULL values are disallowed | `GPhone CHAR(10) UNIQUE` |
| `PRIMARY KEY` | Uniquely identifies a record; neither duplicate nor NULL | `RollNumber INT PRIMARY KEY` |

**Difference:** In MySQL a `UNIQUE` column can permit `NULL` (unless also `NOT NULL`). A `PRIMARY KEY` can never be `NULL` and every table can have only one primary-key constraint (which can involve several columns). `FOREIGN KEY` is part of the **relational model concepts** and NCERT sample schema; the 2026-27 syllabus does not separately require its SQL declaration syntax as one of the three listed SQL constraints.

Example schema:

```sql
CREATE TABLE STUDENT (
    RollNumber INT PRIMARY KEY,
    SName VARCHAR(20) NOT NULL,
    SDateofBirth DATE,
    GUID CHAR(12)
);
```

# 4. Database-level commands (DDL and selection)

**These are separate commands, not all commands for a student's shared MySQL login.** `CREATE DATABASE` and `DROP DATABASE` can be denied on a managed cloud server. Students should use the database supplied by the teacher.

```sql
-- Create a NEW database: only if you have permission.
CREATE DATABASE StudentAttendance;

-- Display all databases you may see.
SHOW DATABASES;

-- Select the database to work with.
USE StudentAttendance;

-- Display tables in the selected database.
SHOW TABLES;

-- Remove database and ALL its tables. Dangerous!
DROP DATABASE StudentAttendance;
```

**What each changes:** `SHOW DATABASES` displays names; `USE` selects the working database; `CREATE DATABASE` adds one; `DROP DATABASE` permanently removes it (and its contents). In an existing `student01_db` cloud account, select it in the client and skip `CREATE DATABASE`.

# 5. Table-level commands (DDL)

## 5.1 CREATE TABLE

```sql
CREATE TABLE TEAM (
    TeamID INT PRIMARY KEY,
    TeamName VARCHAR(30) NOT NULL
);
```

Table name: `TEAM`; degree: **2**; cardinality immediately after creation: **0**. Notice commas between column definitions, but no comma after the last one. NCERT's attendance example uses a **composite** primary key:

```sql
CREATE TABLE ATTENDANCE (
    AttendanceDate DATE,
    RollNumber INT,
    AttendanceStatus CHAR(1) NOT NULL,
    PRIMARY KEY (AttendanceDate, RollNumber)
);
```

(The downloadable lab setup also links attendance to student through a foreign key, as shown in NCERT Chapter 8.)

## 5.2 DESCRIBE (or DESC) and SHOW TABLES

```sql
DESC TEAM;
DESCRIBE TEAM;
SHOW TABLES;
```

`DESC` in `DESC TEAM` abbreviates `DESCRIBE`; `DESC` in `ORDER BY Salary DESC` means **descending**. Context changes the meaning.

## 5.3 ALTER TABLE: structure changes

For the following examples, start with a small, separate table; never run them against the teaching dataset without a reason.

```sql
CREATE TABLE DEMO (
    ID INT,
    Name VARCHAR(25)
);

-- Add a new attribute:
ALTER TABLE DEMO ADD Marks FLOAT;

-- Change the datatype/length (included in CBSE suggested practical):
ALTER TABLE DEMO MODIFY Name VARCHAR(40);

-- Remove an attribute:
ALTER TABLE DEMO DROP COLUMN Marks;

-- Add a primary key (ID must have unique, non-NULL values):
ALTER TABLE DEMO ADD PRIMARY KEY (ID);

-- Remove that primary key:
ALTER TABLE DEMO DROP PRIMARY KEY;

DESC DEMO;
```

NCERT Chapter 9 §9.4.4 specifically demonstrates adding a primary key, a composite key, an attribute and modifying a data type. The above commands cover the CBSE-required operations; `MODIFY` is included because the **CBSE suggested practical explicitly asks for it**. A primary key cannot be removed if doing so violates another table's existing foreign-key dependency.

## 5.4 DROP TABLE

```sql
DROP TABLE DEMO;
```

This removes both table **structure and its data**. Compare this with `DELETE FROM DEMO ...`, which removes **rows but keeps the table**.

# 6. INSERT: add records to a table

Run `01_SETUP_run_once.sql` to construct the NCERT-style sample database. It has six students, five guardians, twelve attendance entries, ten employees, five departments and two uniform-related tables.

**Method 1 - all columns in their defined order:**

```sql
INSERT INTO TEAM VALUES (1, 'Team Titan');
INSERT INTO TEAM VALUES (2, 'Team Rockers');
```

**Method 2 - explicitly name columns (safer when only some values are supplied):**

```sql
INSERT INTO TEAM (TeamID, TeamName)
VALUES (3, 'Team Magnet');
```

**Insert unknown/missing information (`NULL`):**

```sql
-- Against the downloaded PRACTICE table:
INSERT INTO PRACTICE (PNo, PName) VALUES (5, 'Nita');
-- Marks will be NULL because no value was given.
```

Where foreign keys are defined, insert into the **parent** table first: `GUARDIAN` before `STUDENT`, then `ATTENDANCE` after `STUDENT`. Do not try to insert two records with the same primary key.

# 7. SELECT: basic queries and output columns

`SELECT` is the most frequently practised SQL statement in Class XII.

**Basic form:**

```sql
SELECT column1, column2
FROM table_name
WHERE condition;
```

The `WHERE` clause is optional. Using `*` requests every column:

```sql
SELECT * FROM STUDENT;
SELECT RollNumber, SName FROM STUDENT;
SELECT SName, SDateofBirth FROM STUDENT;
SELECT SName FROM STUDENT WHERE RollNumber = 1;
```

The last query returns `Atharv Ahuja` with the supplied NCERT data. Columns are selected by naming them, while rows are restricted by `WHERE`.

## 7.1 Aliasing with AS

Aliasing affects **only the output label**, not the table definition:

```sql
SELECT EName AS Name FROM EMPLOYEE;
SELECT EName AS Name, Salary * 12 AS AnnualSalary
FROM EMPLOYEE;
SELECT Salary + Bonus AS TotalPay
FROM EMPLOYEE;
```

For employees with `Bonus` equal to `NULL`, `Salary + Bonus` also gives `NULL` (unknown is not zero). Aliases do **not** create permanent columns.

## 7.2 DISTINCT: remove duplicate results

```sql
SELECT DeptId FROM EMPLOYEE;
SELECT DISTINCT DeptId FROM EMPLOYEE;
SELECT DISTINCT Salary FROM EMPLOYEE WHERE DeptId='D01';
```

The first statement returns **10 rows** and may repeat a department; the second returns **5 distinct department IDs**. `DISTINCT` applies to the *combination* of selected values, not merely the first column.

# 8. Operators and WHERE conditions

## 8.1 Mathematical operators

| Operator | Purpose | Illustration |
|---|---|---|
| `+` | Addition | `Salary + 2000` |
| `-` | Subtraction | `Salary - 1000` |
| `*` | Multiplication | `Salary * 12` |
| `/` | Division | `Salary / 2` |
| `%` | Remainder (modulo) | `21 % 5` is 1 |

```sql
SELECT EName, Salary, Salary*12 AS AnnualSalary
FROM EMPLOYEE;
SELECT EName, Salary + 1000 AS RevisedSalary
FROM EMPLOYEE;
SELECT 21 % 5 AS Remainder;
```

## 8.2 Relational operators

`=`, `<>` (not equal; MySQL also supports `!=`), `<`, `<=`, `>`, `>=` compare values. Text and date literals need single quotes.

```sql
SELECT * FROM EMPLOYEE WHERE Salary > 40000;
SELECT * FROM EMPLOYEE WHERE Salary <= 30000;
SELECT * FROM EMPLOYEE WHERE DeptId <> 'D01';
SELECT SName FROM STUDENT WHERE SDateofBirth < '2003-01-01';
```

## 8.3 Logical operators

Use `AND` for both conditions, `OR` for at least one, and `NOT` to negate a condition:

```sql
SELECT * FROM EMPLOYEE
WHERE Salary > 40000 AND DeptId = 'D01';

SELECT * FROM EMPLOYEE
WHERE DeptId = 'D01' OR DeptId = 'D02';

SELECT * FROM EMPLOYEE WHERE NOT EName = 'Aaliya';
```

Use parentheses when mixing `AND` and `OR` to make the intended logic obvious:

```sql
SELECT * FROM EMPLOYEE
WHERE (DeptId='D01' OR DeptId='D02') AND Salary >= 30000;
```

# 9. BETWEEN, IN, NULL, LIKE and ORDER BY

## 9.1 BETWEEN (both endpoints are included)

```sql
SELECT EName, Salary FROM EMPLOYEE
WHERE Salary BETWEEN 20000 AND 50000;

-- Equivalent expression:
SELECT EName, Salary FROM EMPLOYEE
WHERE Salary >= 20000 AND Salary <= 50000;
```

The employees matching this range are **Shabbir, Joseph, Sanya, Nachaobi, Daribha and Tanya** (six records). `BETWEEN 20000 AND 50000` does not mean *strictly* greater than 20000 and *strictly* less than 50000.

## 9.2 IN and NOT IN

```sql
SELECT * FROM EMPLOYEE
WHERE DeptId IN ('D01','D02','D04');

SELECT * FROM EMPLOYEE
WHERE DeptId NOT IN ('D01','D02');
```

`IN` tests membership in a given list. The first query matches **7 employees**. An equivalent condition is `DeptId='D01' OR DeptId='D02' OR DeptId='D04'`.

## 9.3 NULL: missing/unknown is not zero

```sql
SELECT * FROM EMPLOYEE WHERE Bonus IS NULL;
SELECT * FROM EMPLOYEE WHERE Bonus IS NOT NULL;
```

**Wrong:** `WHERE Bonus = NULL`. `NULL` is an unknown value, so the normal equality comparison does not test it. With the sample data, `Bonus IS NULL` finds **Vergese, Nachaobi and Daribha**. `COUNT(Bonus)` ignores those missing values, whereas `COUNT(*)` counts all rows.

## 9.4 LIKE for text patterns

`%` = zero or more characters; `_` = exactly one character.

| Condition | Meaning |
|---|---|
| `LIKE 'K%'` | Begins with K |
| `LIKE '%a'` | Ends with a |
| `LIKE '%an%'` | Contains the sequence `an` |
| `LIKE '_anya'` | Five characters: anything followed by `anya` |

```sql
SELECT * FROM EMPLOYEE WHERE EName LIKE 'K%';
SELECT * FROM EMPLOYEE WHERE EName LIKE '%a';
SELECT * FROM EMPLOYEE WHERE EName LIKE '_anya';
SELECT * FROM EMPLOYEE WHERE EName LIKE '%an%';
```

Compare `LIKE 'K%'` (a pattern search) and `EName='Kritika'` (an exact string comparison). Whether an alphabetic pattern is case-sensitive can depend on the column collation; do not confuse string comparison with case-insensitive **SQL keywords**.

## 9.5 ORDER BY ascending and descending

```sql
SELECT * FROM EMPLOYEE ORDER BY Salary;
SELECT * FROM EMPLOYEE ORDER BY Salary ASC;
SELECT * FROM EMPLOYEE ORDER BY Salary DESC;
SELECT * FROM EMPLOYEE ORDER BY DeptId ASC, Salary DESC;
```

Ascending (`ASC`) is the default. In the last query, rows are grouped for display by department ID ascending, and employees within the same department are sorted by salary descending. `ORDER BY` arranges the **output**; it does not change which values are stored.

# 10. UPDATE and DELETE: change table data

For safe practice use the downloaded `PRACTICE(PNo, PName, Marks)` table, **not** the class's canonical `STUDENT` or `EMPLOYEE` tables.

## 10.1 UPDATE

```sql
SELECT * FROM PRACTICE;
UPDATE PRACTICE SET Marks = 72 WHERE PNo = 2;
SELECT * FROM PRACTICE WHERE PNo = 2;
```

Change more than one column with commas:

```sql
UPDATE PRACTICE SET PName='Asha Sharma', Marks=90
WHERE PNo=1;
```

`UPDATE ... SET ...` modifies existing rows. The `WHERE` clause decides **which rows**. Without `WHERE`, *every row* gets the specified value.

## 10.2 DELETE

```sql
SELECT * FROM PRACTICE WHERE PNo=4;
DELETE FROM PRACTICE WHERE PNo=4;
SELECT * FROM PRACTICE;
```

`DELETE FROM PRACTICE;` without `WHERE` removes **all rows** but preserves the table definition. `DROP TABLE PRACTICE;` removes the **entire table**, including its schema. The word `DELETE` is **not** interchangeable with `DROP`.

## 10.3 Three commands students often confuse

| SQL statement | Changes structure? | Changes rows? |
|---|---:|---:|
| `ALTER TABLE` | Yes | Not its primary purpose |
| `UPDATE table SET ... WHERE ...` | No | Modifies existing rows |
| `DELETE FROM table WHERE ...` | No | Removes matching rows |
| `DROP TABLE` | Removes structure entirely | Removes all contained rows too |

# 11. Aggregate functions (NCERT §9.8.2)

These are the **five functions in CBSE's 2026-27 list**. They calculate a result from several rows.

| Function | Meaning | Example |
|---|---|---|
| `MAX(column)` | Highest value | `MAX(Salary)` |
| `MIN(column)` | Lowest value | `MIN(Salary)` |
| `AVG(column)` | Arithmetic average | `AVG(Salary)` |
| `SUM(column)` | Total | `SUM(Salary)` |
| `COUNT(*)` | Number of rows | `COUNT(*)` |
| `COUNT(column)` | Number of non-NULL values | `COUNT(Bonus)` |

```sql
SELECT MAX(Salary) AS HighestSalary FROM EMPLOYEE;
SELECT MIN(Salary) AS LowestSalary FROM EMPLOYEE;
SELECT AVG(Salary) AS AverageSalary FROM EMPLOYEE;
SELECT SUM(Salary) AS TotalSalary FROM EMPLOYEE;
SELECT COUNT(*) AS EmployeeCount FROM EMPLOYEE;
SELECT COUNT(Bonus) AS NonNullBonuses FROM EMPLOYEE;
SELECT COUNT(DISTINCT DeptId) AS DepartmentCount FROM EMPLOYEE;
```

**Verify from the ten NCERT OFFICE rows:**

| Expression | Expected result |
|---|---:|
| `MAX(Salary)` | 60000 |
| `MIN(Salary)` | 10000 |
| `SUM(Salary)` | 352000 |
| `AVG(Salary)` | 35200 |
| `COUNT(*)` | 10 |
| `COUNT(Bonus)` | 7 |
| `COUNT(DISTINCT DeptId)` | 5 |

`COUNT(*)` counts rows even when some columns contain `NULL`; `COUNT(Bonus)` counts only rows with a known bonus. For numerical aggregates such as `SUM` and `AVG`, `NULL` values are ignored. Some aggregate functions such as `MIN` and `MAX` also work on text/date values in MySQL; the assessed examples here use numeric columns, matching NCERT's core treatment.

# 12. GROUP BY and HAVING (NCERT §9.9)

`GROUP BY` collects together rows with the same value in one or more chosen columns. Aggregate functions then produce a result **per group**. `HAVING` filters **groups**, commonly using aggregate conditions; `WHERE` filters **individual rows before grouping**.

```sql
-- Number of employees in each department.
SELECT DeptId, COUNT(*) AS StaffCount
FROM EMPLOYEE
GROUP BY DeptId;
```

**Expected result (row order not guaranteed without ORDER BY):**

| DeptId | StaffCount | Sum of salary |
|---|---:|---:|
| D01 | 3 | 120000 |
| D02 | 2 | 58000 |
| D03 | 1 | 34000 |
| D04 | 2 | 61000 |
| D05 | 2 | 79000 |

```sql
-- Total salary department-wise.
SELECT DeptId, SUM(Salary) AS TotalSalary
FROM EMPLOYEE
GROUP BY DeptId;

-- Departments having more than one employee.
SELECT DeptId, COUNT(*) AS StaffCount
FROM EMPLOYEE
GROUP BY DeptId
HAVING COUNT(*) > 1;

-- Departments with average salary greater than 35000.
SELECT DeptId, AVG(Salary) AS AvgSalary
FROM EMPLOYEE
GROUP BY DeptId
HAVING AVG(Salary) > 35000;
```

The first `HAVING` query returns **D01, D02, D04 and D05**, not D03. The second selects groups on a calculated *average*, not individual employee salaries.

**Compare these two concepts clearly:**

```sql
-- WHERE filters individual rows BEFORE GROUP BY.
SELECT DeptId, COUNT(*)
FROM EMPLOYEE
WHERE Salary >= 30000
GROUP BY DeptId;

-- HAVING filters groups AFTER aggregation.
SELECT DeptId, COUNT(*)
FROM EMPLOYEE
GROUP BY DeptId
HAVING COUNT(*) >= 2;
```

You may use both:

```sql
SELECT DeptId, AVG(Salary) AS AvgPay
FROM EMPLOYEE
WHERE Salary >= 20000
GROUP BY DeptId
HAVING COUNT(*) >= 2
ORDER BY AvgPay DESC;
```

**Rule of thumb for examinations:** A selected column not inside an aggregate should also be part of the grouping, otherwise MySQL may reject the query when `ONLY_FULL_GROUP_BY` is enabled.

# 13. Operations involving TWO tables (NCERT §9.11)

CBSE explicitly requires **Cartesian product, equi-join, and natural join**. The NCERT uniform example is ideal for all three. In the lab setup:

```text
UNIFORM                           COST
UCode  UName  UColor               UCode  Size  Price
1      Shirt  White                1      L     580
2      Pant   Grey                 1      M     500
3      Tie    Blue                 2      L     890
                                   2      M     810
```

The `UCode` column links each price/size record to a uniform item. The sample intentionally has a uniform item (`Tie`) with no price record, to show why not every input row necessarily appears in an equi-join.

## 13.1 Cartesian product - every pair

```sql
SELECT * FROM UNIFORM, COST;
```

This forms all combinations: **3 uniform rows x 4 cost rows = 12 result rows**. A Cartesian product does **not** check that the two `UCode` values agree. It is useful for understanding what a missing join condition does.

## 13.2 Equi-join - matching values only

**Textbook form using `WHERE`:**

```sql
SELECT U.UCode, U.UName, C.Size, C.Price
FROM UNIFORM U, COST C
WHERE U.UCode = C.UCode;
```

**Equivalent `JOIN ... ON` form (also NCERT):**

```sql
SELECT U.UCode, U.UName, C.Size, C.Price
FROM UNIFORM U JOIN COST C
ON U.UCode = C.UCode;
```

Result:

| UCode | UName | Size | Price |
|---|---|---|---:|
| 1 | Shirt | L | 580 |
| 1 | Shirt | M | 500 |
| 2 | Pant | L | 890 |
| 2 | Pant | M | 810 |

`U` and `C` are **table aliases** used within this query. The condition `U.UCode = C.UCode` prevents unrelated rows from being combined. Use the table-qualified name `U.UCode` because both tables have an attribute named `UCode`.

## 13.3 NATURAL JOIN - common column appears once

```sql
SELECT * FROM UNIFORM NATURAL JOIN COST;
```

The four matching rows are returned, but the common `UCode` output column appears only **once**. Unlike equi-join with a specified condition, `NATURAL JOIN` automatically matches **all same-named columns** in the two tables. Use it only when those same-name columns are actually the intended matching keys.

| Difference | Cartesian | Equi-join | Natural join |
|---|---|---|---|
| Condition to match related rows | No | Yes (`WHERE` or `ON`) | Automatically on same-named columns |
| Sample row count | 12 | 4 | 4 |
| Repeated common columns in `SELECT *` | Both kept | Both kept | Only one copy |

## 13.4 Two more NCERT-style joins

**Student to guardian** (5 students have a known matching guardian):

```sql
SELECT S.SName, G.GName
FROM STUDENT S JOIN GUARDIAN G
ON S.GUID = G.GUID;
```

`Taleem Shah` has `GUID = NULL`; a normal equi-join does not include that student because there is no matching guardian ID.

**Employee to department** (ten employees match department names):

```sql
SELECT E.EName, D.DeptName
FROM EMPLOYEE E JOIN DEPARTMENT D
ON E.DeptId = D.DeptId;
```

Two-table aggregate query (still Class XII level):

```sql
SELECT D.DeptName, COUNT(*) AS Employees
FROM EMPLOYEE E JOIN DEPARTMENT D
ON E.DeptId = D.DeptId
GROUP BY D.DeptName;
```

# 14. Standard arrangement of SELECT clauses

The most useful full template for one/two-table board-style questions is:

```sql
SELECT [DISTINCT] columns_or_aggregate_expressions
FROM table_or_join
WHERE condition_on_individual_rows
GROUP BY grouping_column
HAVING condition_on_group
ORDER BY sort_column [ASC | DESC];
```

This shows **the written order**: `SELECT` -> `FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `ORDER BY`. You do **not** have to use every optional clause. `WHERE` cannot be used as a replacement for `HAVING COUNT(*) > 1`.

```sql
SELECT DeptId, COUNT(*) AS NumberOfEmployees
FROM EMPLOYEE
WHERE Salary > 20000
GROUP BY DeptId
HAVING COUNT(*) >= 2
ORDER BY DeptId;
```

**Read in plain English:** Count employees who earn more than 20,000, group them by department, keep departments where at least two employees meet the condition, and display them in department order.

# 15. Five solved practical sets (CBSE report-file requirement)

**Use only the data in `01_SETUP_run_once.sql`.** The questions below are at the level of the prescribed four-query lab test and five-set practical report. Work out the query yourself first; check the downloadable file `03_FIVE_PRACTICAL_SETS_ANSWERS.sql` afterward.

## Set 1 - STUDENT (one table)

1. Display every column of every student.
2. Display only `SName` and `SDateofBirth`.
3. Display students born before `2003-01-01`.
4. Find student names beginning with `A`.
5. Display roll number and student name in alphabetical order of name.
6. Count the number of students.

**Concepts:** `SELECT`, `*`, column projection, `WHERE`, date comparison, `LIKE`, `ORDER BY`, `COUNT`.

## Set 2 - EMPLOYEE (one table)

1. Show employee names and salaries for department `D01`.
2. List department IDs without repetition.
3. Show each employee's annual salary under the heading `AnnualSalary`.
4. Show employees whose salaries are between 20,000 and 50,000, inclusive.
5. Show details of employees whose bonus is missing.
6. Display employee names and salaries from highest salary to lowest.
7. Show names ending in `a`.

**Concepts:** `DISTINCT`, `AS`, arithmetic, `BETWEEN`, `IS NULL`, `ORDER BY DESC`, `LIKE`.

## Set 3 - EMPLOYEE and DEPARTMENT (two tables)

1. Display every possible employee-department pair (Cartesian product).
2. Using a `WHERE` equi-join, display each employee with the correct department name.
3. Rewrite the answer using `JOIN ... ON`.
4. Display department names and employee counts.
5. Display department names having more than one employee.
6. Display name, department and salary of employees earning above 40,000.

**Concepts:** two relations, Cartesian product, equi-join, aliases, `GROUP BY`, `HAVING`.

## Set 4 - STUDENT and GUARDIAN (two tables)

1. List students and their known guardians' names.
2. Find the students whose guardian's name begins with `H`.
3. Find students whose guardian ID is missing.
4. Show student name and guardian telephone, ordered by student name.
5. Count students under each `GUID`, including the missing group.
6. Show guardian name and number of students linked to each known guardian.

**Concepts:** primary/foreign-key relationship, joins, `LIKE`, `IS NULL`, sorting, grouping.

## Set 5 - UNIFORM and COST (two tables)

1. Display all possible row combinations.
2. Use an equi-join to display item name, size and price.
3. Use a natural join to retrieve related uniform/price records.
4. Show available sizes and prices of shirts.
5. Find minimum and maximum price for each `UCode`.
6. Show each priced item's name and average price across its sizes.

**Concepts:** the three required join forms, `MIN`, `MAX`, `AVG`, `GROUP BY`.

# 16. Four Python-MySQL connectivity practicals

CBSE 2026-27 additionally requires basic Python connection to an SQL database, `connect()`, `cursor()`, `execute()`, `commit()`, `fetchone()`, `fetchall()`, `rowcount`, and `%s`/`format()` used to perform queries. The package contains **four separate, runnable Python files** corresponding to this requirement. These are Python examples, not new SQL commands.

## 16.1 Connection and cursor

The Python module most commonly used for MySQL is `mysql.connector`. The teacher should arrange for `mysql-connector-python` to be available on the school computers. Use a student-specific host, port, login and database; **do not publish a real password in the practical file.**

```python
import mysql.connector
connection = mysql.connector.connect(
    host="HOST_FROM_TEACHER",
    port=3306,            # replace with actual port
    user="STUDENT_USER",
    password="PASSWORD",
    database="STUDENT_DATABASE"
)
cursor = connection.cursor()
```

The companion Python files instead read connection values from environment variables to avoid hard-coded shared credentials. `mysql.connector.connect()` establishes a connection; `.cursor()` creates a cursor through which SQL is executed.

## 16.2 Execute SELECT, fetch results

```python
cursor.execute("SELECT SName FROM STUDENT ORDER BY RollNumber")
rows = cursor.fetchall()
for row in rows:
    print(row)
```

For a search expected to return one record:

```python
cursor.execute(
    "SELECT SName FROM STUDENT WHERE RollNumber=%s", (1,)
)
record = cursor.fetchone()
print(record)   # one row, or None if not found
```

## 16.3 INSERT, UPDATE and DELETE, then COMMIT

```python
cursor.execute(
    "INSERT INTO PRACTICE (PNo, PName, Marks) VALUES (%s, %s, %s)",
    (10, "Kiran", 88)
)
connection.commit()
print(cursor.rowcount)
```

```python
cursor.execute(
    "UPDATE PRACTICE SET Marks=%s WHERE PNo=%s", (91, 10)
)
connection.commit()
print(cursor.rowcount)
```

```python
cursor.execute("DELETE FROM PRACTICE WHERE PNo=%s", (10,))
connection.commit()
print(cursor.rowcount)
```

**Meaning of methods:** `execute()` runs SQL; `fetchone()` gives the next row (or `None`); `fetchall()` gives the remaining rows; `commit()` saves the change; `rowcount` reports rows affected by DML. Close both cursor and connection after use.

## 16.4 `%s` and `format()` (syllabus wording)

The connector's `%s` placeholders supply **values separately** from the query. This is the correct approach for student input:

```python
roll = int(input("Roll number: "))
cursor.execute("SELECT SName FROM STUDENT WHERE RollNumber=%s", (roll,))
```

CBSE also mentions Python `format()`; a basic *fixed-name* example is:

```python
table_name = "STUDENT"     # teacher-written constant; NOT user input
query = "SELECT * FROM {}".format(table_name)
cursor.execute(query)
```

Never use `format()` to paste untrusted names or passwords or student-supplied text into SQL. It can create an SQL-injection vulnerability. For entered **data values**, use the parameterised `%s` form above.

**Lab files:** `P1_fetchall_students.py`, `P2_fetchone_student.py`, `P3_insert_practice.py`, `P4_update_delete_practice.py`. The fourth program affects the isolated `PRACTICE` table only.

# 17. Board-exam concepts: quick checks

**Q1. Why can `RollNumber` not be the primary key of ATTENDANCE?**  
A student appears on many dates. `AttendanceDate` alone also repeats, so the combination `(AttendanceDate, RollNumber)` is the composite primary key.

**Q2. Can two rows have the same primary-key value?**  
No. A primary key uniquely identifies a row and cannot be `NULL`.

**Q3. What is the difference between `WHERE` and `HAVING`?**  
`WHERE` filters rows before grouping; `HAVING` filters grouped/aggregated results.

**Q4. What will `COUNT(*)` and `COUNT(Bonus)` give for the sample EMPLOYEE table?**  
`10` and `7`, because three bonus values are `NULL`.

**Q5. What happens to employee rows when `SELECT DISTINCT DeptId` is used?**  
Only the five different department IDs appear, not all ten employee records.

**Q6. What happens if `UPDATE EMPLOYEE SET Bonus=0;` is run without `WHERE`?**  
The bonus of **every employee** is set to 0. `NULL` values would also be replaced; do not do this to the sample data unless deliberately resetting a private copy.

**Q7. Explain `LIKE 'A%'` versus `LIKE 'A_'`.**  
`A%` matches strings beginning with A of any length; `A_` matches strings with exactly two characters, beginning with A.

**Q8. What is the result cardinality of Cartesian product when the tables have 3 and 4 rows?**  
`3 x 4 = 12` rows.

**Q9. What is different about `NATURAL JOIN`?**  
It equates all same-named columns automatically and retains only one copy of each common column in the result.

**Q10. Explain the difference between `DROP TABLE`, `DELETE` and `ALTER TABLE`.**  
`DROP TABLE` removes the table entirely; `DELETE` removes records; `ALTER TABLE` changes the table's structure.

**Q11. Does an alias made with `AS` change the stored column name?**  
No. It changes the output heading in that particular query only.

**Q12. Why might `CREATE DATABASE` be denied to a student account on Aiven?**  
A managed MySQL student login may have privileges inside an assigned database but no right to create databases. Use the assigned database; SQL practice on tables is still possible.

# 18. Syllabus-completeness audit

Each item below comes from **CBSE CS 083, Class XII 2026-27, Unit 3**, plus the three SQL-related practical requirements.

| Official requirement | Location in this handbook |
|---|---|
| Need for databases, file-system limitations, DBMS | §1 |
| Relation, attribute, tuple, domain, degree, cardinality | §1.2 |
| Candidate, primary, alternate, foreign key | §1.3 |
| SQL, DDL, DML | §2 |
| `CHAR(n)`, `VARCHAR(n)`, `INT`, `FLOAT`, `DATE` | §3.1 |
| `NOT NULL`, `UNIQUE`, `PRIMARY KEY` | §3.2 |
| `CREATE/USE/SHOW/DROP DATABASE` | §4 |
| `SHOW TABLES`, `CREATE/DESCRIBE/ALTER/DROP TABLE` | §5 |
| ALTER add/remove column and add/remove primary key | §5.3 |
| ALTER modify data type (suggested practical) | §5.3 |
| `INSERT`, `SELECT`, `UPDATE`, `DELETE` | §§6, 7, 10 |
| Mathematical, relational, logical operators | §8 |
| Alias, `DISTINCT`, `WHERE`, `IN`, `BETWEEN`, `ORDER BY` | §§7-9 |
| `NULL`, `IS NULL`, `IS NOT NULL`, `LIKE` | §9 |
| `MAX`, `MIN`, `AVG`, `SUM`, `COUNT` | §11 |
| `GROUP BY`, `HAVING` | §12 |
| Cartesian product, equi-join, natural join | §13 |
| Four lab SQL queries / five SQL practical sets | §15 and downloadable solutions |
| Python connection, cursor, execute, commit, fetch, rowcount, `%s`/`format()` | §16 and four downloadable Python files |

## Reference and fidelity notes

1. **First priority:** uploaded *Computer_Science_SecP2_2026-27.pdf*, pp. 5-8 (Class XII; Unit 3 and practical); earlier pages in that file cover Class XI and are *not* the Class XII SQL curriculum.
2. **NCERT Chapter 8:** uploaded *12 8.pdf* / printed pp. 111-130 - provides the file-system motivations, school attendance schema, and key definitions.
3. **NCERT Chapter 9:** uploaded *12 9.pdf* / printed pp. 131-180 - provides MySQL DDL/DML/SELECT examples, aggregate functions, grouping, and two-table joins.
4. **Syllabus-versus-book reconciliation:** Chapter 9 discusses extra scalar functions and set operations, but they do not appear in the supplied current CBSE SQL topic list. They have deliberately been left out. Conversely, Python-MySQL connectivity is named in CBSE and is supplied as a short companion section because these two uploaded NCERT chapters do not teach it.
5. **Executable data adjustment:** the GUARDIAN address length is set to `VARCHAR(60)` so the long textbook sample address fits in MySQL 8. Names and teaching relationships otherwise follow the NCERT examples. The five DEPARTMENT names and PRACTICE table were created only to allow complete and safe syllabus practice.

**Study recommendation:** Follow Chapter 8 vocabulary -> SQL DDL -> `INSERT`/`SELECT` -> filtering -> grouping -> joins -> lab practicals -> Python connectivity. Every question should be answerable by working with one or two tables at the prescribed Class XII level.
