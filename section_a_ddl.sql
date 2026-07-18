-- ===========================================================
-- SECTION A - Building the Database (DDL)
-- Oscar Mainje
-- 18/7/2026
-- ===========================================================

-- Q1. Creating a schema greenwood_academy and making sure SQL is using it.

CREATE SCHEMA greenwood_academy;
SET search_path TO greenwood_academy;

-- Q2. Creating the students table.

CREATE TABLE greenwood_academy.students (
    student_id    INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    gender        VARCHAR(1),
    date_of_birth DATE, 
    class         VARCHAR(10),
    city          VARCHAR(50)
);

-- Q3. Creating the subjects table.

CREATE TABLE greenwood_academy.subjects (
    subject_id   INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL UNIQUE,
    department   VARCHAR(50),
    teacher_name VARCHAR(100),
    credits      INT
);

-- Q4. Creating the exam_results table.

CREATE TABLE greenwood_academy.exam_results (
    result_id  INT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    marks      INT NOT NULL,
    exam_date  DATE,
    grade      VARCHAR(2)
);

-- Q5. Adding a column 'phone_number; with data type VARCHAR(20) to the students table.

ALTER TABLE greenwood_academy.students
ADD COLUMN  phone_number VARCHAR(20);

-- Q6. Renaming column 'credits' to 'credit_hours'

ALTER TABLE   greenwood_academy.subjects 
RENAME COLUMN credits TO credit_hours;

-- Q7. Removing the phone_number column in the students table.

ALTER TABLE greenwood_academy.students 
DROP COLUMN phone_number;
