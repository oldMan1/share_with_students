CBSE CLASS XII COMPUTER SCIENCE (083) - DATABASE/SQL LAB (2026-27)
=================================================================
SOURCE PRIORITY: CBSE syllabus (Unit 3) -> NCERT Chapter 8 -> NCERT Chapter 9.

CONTENTS
- CBSE_XII_SQL_Handbook_2026-27.pdf : lesson notes + commands + solved examples
- CBSE_XII_SQL_Handbook_2026-27.md  : editable master notes
- 00_TEACHER_ONLY_database.sql      : create database if you have server privileges
- 01_SETUP_run_once.sql            : sample NCERT-inspired tables + records
- 02_ALL_COMMAND_EXAMPLES.sql      : syllabus commands and safe query examples
- 03_FIVE_PRACTICAL_SETS_ANSWERS.sql : answers to five sets
- P1..P4*.py + mysql_connection.py : four Python-MySQL connectivity practicals

HOW TO RUN ON YOUR AIVEN MYSQL STUDENT ACCOUNTS
1. Give each student the hostname, port, their own user/password and database.
2. In DbGate Community, open a connection and select that student's own database
   (e.g. student01_db). CREATE DATABASE is not necessary.
3. Execute 01_SETUP_run_once.sql ONE TIME in that EMPTY student database.
4. Execute examples from 02_ALL_COMMAND_EXAMPLES.sql individually. UPDATE, DELETE,
   and destructive DDL examples are commented out. Teacher can demonstrate them in
   the PRACTICE table only.
5. Follow the five SQL sets in the handbook. Answer file 03 contains solutions.
6. For Python practicals install mysql-connector-python (if not preinstalled).
   Required environment variables: MYSQL_HOST, MYSQL_PORT, MYSQL_USER,
   MYSQL_PASSWORD, MYSQL_DATABASE; optional MYSQL_SSL_CA for CA file path.
   Example Linux/macOS terminal (use *your own* student account):
      export MYSQL_HOST='your-aiven-host'
      export MYSQL_PORT='12345'
      export MYSQL_USER='student01'
      export MYSQL_PASSWORD='your-password'
      export MYSQL_DATABASE='student01_db'
      python P1_fetchall_students.py
   Example Windows PowerShell:
      $env:MYSQL_HOST='your-aiven-host'
      $env:MYSQL_PORT='12345'
      $env:MYSQL_USER='student01'
      $env:MYSQL_PASSWORD='your-password'
      $env:MYSQL_DATABASE='student01_db'
      python P1_fetchall_students.py
   Do not share passwords or upload completed scripts containing actual credentials.
   If your host supplies a CA certificate, set MYSQL_SSL_CA to its trusted path.

NOTES
- The textbook model has been adapted only where needed for executable MySQL 8 SQL;
  notably GUARDIAN.GAddress is VARCHAR(60) to fit the textbook's full sample address.
- Foreign keys shown in schema are there to illustrate the CBSE relational model.
  The formal SQL constraints students must know to write are NOT NULL, UNIQUE,
  PRIMARY KEY; they must also understand FOREIGN KEY conceptually.
- NCERT scalar functions (e.g. UCASE, ROUND, DAYNAME), set operations (UNION etc),
  and other topics not named in CBSE 2026-27 SQL syllabus are NOT examined here.
- Only run DROP/UPDATE/DELETE after selecting the intended database and rows.
