DROP DATABASE IF EXISTS demo;

CREATE DATABASE demo;

USE demo;


-- =========================
-- 1. CLASS TABLE
-- =========================

CREATE TABLE class (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(20) NOT NULL,
    section VARCHAR(5)
);


-- =========================
-- 2. STUDENT TABLE
-- =========================

CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50) NOT NULL,
    roll_no INT,
    class_id INT,

    FOREIGN KEY (class_id)
        REFERENCES class(class_id)
);


-- =========================
-- 3. SUBJECT TABLE
-- =========================

CREATE TABLE subject (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(50) NOT NULL
);


-- =========================
-- 4. MARKS TABLE
-- =========================

CREATE TABLE marks (
    marks_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject_id INT,
    marks INT,

    FOREIGN KEY (student_id)
        REFERENCES student(student_id),

    FOREIGN KEY (subject_id)
        REFERENCES subject(subject_id)
);


-- =========================
-- SAMPLE DATA
-- =========================

INSERT INTO class (class_name, section)
VALUES
('XII', 'A'),
('XII', 'B');


INSERT INTO student (student_name, roll_no, class_id)
VALUES
('Amit Sharma', 1, 1),
('Riya Das', 2, 1),
('Rahul Singh', 1, 2),
('Sneha Roy', 2, 2);


INSERT INTO subject (subject_name)
VALUES
('Computer Science'),
('English'),
('Mathematics');


INSERT INTO marks (student_id, subject_id, marks)
VALUES
(1, 1, 92),
(1, 2, 81),
(1, 3, 88),

(2, 1, 96),
(2, 2, 89),
(2, 3, 91),

(3, 1, 78),
(3, 2, 84),
(3, 3, 80),

(4, 1, 94),
(4, 2, 90),
(4, 3, 93);


-- =========================
-- TEST
-- =========================

SELECT * FROM class;
SELECT * FROM student;
SELECT * FROM subject;
SELECT * FROM marks;
