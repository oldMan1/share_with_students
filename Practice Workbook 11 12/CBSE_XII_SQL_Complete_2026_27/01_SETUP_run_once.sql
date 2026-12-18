-- CBSE Class XII SQL lab: NCERT-based reference dataset.
-- In DbGate/Aiven: select your assigned database (e.g. student01_db)
-- BEFORE executing this script. This does not create or change databases.
-- Run once on an EMPTY student database: the following CREATE TABLE statements
-- fail if the tables already exist. Existing data is never automatically deleted.
-- Names of tables and columns intentionally use consistent UPPERCASE.

-- NCERT Ch. 8-9: STUDENTATTENDANCE. Create referenced table first.
CREATE TABLE GUARDIAN (
    GUID CHAR(12) PRIMARY KEY,
    GName VARCHAR(20) NOT NULL,
    GPhone CHAR(10) UNIQUE,
    GAddress VARCHAR(60) NOT NULL
);
-- Longer VARCHAR(60) is used because the full textbook sample addresses
-- exceed the 30/40-character size used in early schema illustrations.

CREATE TABLE STUDENT (
    RollNumber INT PRIMARY KEY,
    SName VARCHAR(20) NOT NULL,
    SDateofBirth DATE NOT NULL,
    GUID CHAR(12),
    FOREIGN KEY (GUID) REFERENCES GUARDIAN(GUID)
);

CREATE TABLE ATTENDANCE (
    AttendanceDate DATE,
    RollNumber INT,
    AttendanceStatus CHAR(1) NOT NULL,
    PRIMARY KEY (AttendanceDate, RollNumber),
    FOREIGN KEY (RollNumber) REFERENCES STUDENT(RollNumber)
);

INSERT INTO GUARDIAN VALUES
('444444444444', 'Amit Ahuja', '5711492685', 'G-35, Ashok Vihar, Delhi'),
('111111111111', 'Baichung Bhutia', '3612967082', 'Flat no. 5, Darjeeling Appt., Shimla'),
('101010101010', 'Himanshu Shah', '4726309212', '26/77, West Patel Nagar, Ahmedabad'),
('333333333333', 'Danny Dsouza', NULL, 'S-13, Ashok Village, Daman'),
('466444444666', 'Sujata P.', '3801923168', 'HNO-13, B-block, Preet Vihar, Madurai');

INSERT INTO STUDENT VALUES
(1, 'Atharv Ahuja', '2003-05-15', '444444444444'),
(2, 'Daizy Bhutia', '2002-02-28', '111111111111'),
(3, 'Taleem Shah', '2002-02-28', NULL),
(4, 'John Dsouza', '2003-08-18', '333333333333'),
(5, 'Ali Shah', '2003-07-05', '101010101010'),
(6, 'Manika P.', '2002-03-10', '466444444666');

INSERT INTO ATTENDANCE VALUES
('2018-09-01',1,'P'),('2018-09-01',2,'P'),
('2018-09-01',3,'A'),('2018-09-01',4,'P'),
('2018-09-01',5,'A'),('2018-09-01',6,'P'),
('2018-09-02',1,'P'),('2018-09-02',2,'P'),
('2018-09-02',3,'A'),('2018-09-02',4,'A'),
('2018-09-02',5,'P'),('2018-09-02',6,'P');

-- NCERT Chapter 9 OFFICE EMPLOYEE rows; DEPARTMENT descriptions added
-- only to make the syllabus-required two-table join demonstrable.
CREATE TABLE DEPARTMENT (
    DeptId CHAR(3) PRIMARY KEY,
    DeptName VARCHAR(25) NOT NULL
);
CREATE TABLE EMPLOYEE (
    EmpNo INT PRIMARY KEY,
    EName VARCHAR(20) NOT NULL,
    Salary INT,
    Bonus INT,
    DeptId CHAR(3),
    FOREIGN KEY (DeptId) REFERENCES DEPARTMENT(DeptId)
);
INSERT INTO DEPARTMENT VALUES
('D01','Accounts'),('D02','Administration'),('D03','Library'),
('D04','Teaching'),('D05','Sports');
INSERT INTO EMPLOYEE VALUES
(101,'Aaliya',10000,234,'D02'),
(102,'Kritika',60000,123,'D01'),
(103,'Shabbir',45000,566,'D01'),
(104,'Gurpreet',19000,565,'D04'),
(105,'Joseph',34000,875,'D03'),
(106,'Sanya',48000,695,'D02'),
(107,'Vergese',15000,NULL,'D01'),
(108,'Nachaobi',29000,NULL,'D05'),
(109,'Daribha',42000,NULL,'D04'),
(110,'Tanya',50000,467,'D05');

-- NCERT Ch. 9 SchoolUniform: natural/equi-join illustration.
CREATE TABLE UNIFORM (
    UCode INT PRIMARY KEY,
    UName VARCHAR(20) NOT NULL,
    UColor VARCHAR(15)
);
CREATE TABLE COST (
    UCode INT,
    Size CHAR(2),
    Price INT,
    PRIMARY KEY(UCode,Size),
    FOREIGN KEY(UCode) REFERENCES UNIFORM(UCode)
);
INSERT INTO UNIFORM VALUES
(1,'Shirt','White'),(2,'Pant','Grey'),(3,'Tie','Blue');
INSERT INTO COST VALUES
(1,'L',580),(1,'M',500),(2,'L',890),(2,'M',810);

-- Isolated practice table: safe UPDATE/DELETE experiments.
CREATE TABLE PRACTICE (
    PNo INT PRIMARY KEY,
    PName VARCHAR(20) NOT NULL,
    Marks FLOAT
);
INSERT INTO PRACTICE VALUES
(1,'Asha',85),(2,'Rohan',69),(3,'Meena',92),(4,'Imran',76);

-- Verification: expected row counts (on an untouched setup):
SELECT COUNT(*) AS Guardians FROM GUARDIAN;   -- 5
SELECT COUNT(*) AS Students FROM STUDENT;     -- 6
SELECT COUNT(*) AS AttendanceRows FROM ATTENDANCE; -- 12
SELECT COUNT(*) AS Employees FROM EMPLOYEE;   -- 10
SELECT COUNT(*) AS UniformItems FROM UNIFORM; -- 3
SELECT COUNT(*) AS CostRows FROM COST;        -- 4
