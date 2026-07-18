-- ===========================================================
-- SECTION B: Filling the Database(DML: INSERT, UPDATE, DELETE)
-- Oscar Mainje
-- 18/7/2026
-- ===========================================================

-- Q8. Inserting data into the students table

INSERT INTO greenwood_academy.students(student_id, first_name, last_name, gender, date_of_birth, class, city)
VALUES 
    (1, 'Amina', 'Wanjiku', 'F', '2008-03-12', 'Form 3', 'Nairobi'),
    (2, 'Brian', 'Mutua', 'M', '2007-07-25', 'Form 4', 'Mombasa'),
    (3, 'Cynthia', 'Mutua', 'F', '2008-11-05', 'Form 3', 'Kisumu'),
    (4, 'David', 'Kamau', 'M', '2007-02-18', 'Form 4', 'Nairobi'),
    (5, 'Esther', 'Akinyi', 'F', '2009-06-30', 'Form 2', 'Nakuru'),
    (6, 'Felix', 'Otieno', 'M', '2009-09-14', 'Form 2', 'Eldoret'),
    (7, 'Grace', 'Mwangi', 'F', '2008-01-22', 'Form 3', 'Nairobi'),
    (8, 'Hassan', 'Abdi', 'M', '2007-04-09', 'Form 4', 'Mombasa'),
    (9, 'Ivy', 'Chebet', 'F', '2009-12-01', 'Form 2', 'Nakuru'),
    (10, 'James', 'Kariuki', 'M', '2008-08-17', 'Form 3', 'Nairobi');

-- Q9. Inserting data into the subjects table 

INSERT INTO greenwood_academy.subjects (subject_id, subject_name, department, teacher_name, credit_hours)
VALUES 
    (1, 'Mathematics', 'Sciences', 'Mr. Njoroge', 4),
    (2, 'English', 'Languages', 'Ms. Adhiambo', 3),
    (3, 'Biology', 'Sciences', 'Ms. Otieno', 4),
    (4, 'History', 'Humanities', 'Mr. Waweru', 3),
    (5, 'Kiswahili', 'Languages', 'Ms. Nduta', 3),
    (6, 'Physics', 'Sciences', 'Mr. Kamande', 4),
    (7, 'Geography', 'Humanities', 'Ms. Chebet', 3),
    (8, 'Chemistry', 'Sciences', 'Ms. Muthoni', 4),
    (9, 'Computer Studies', 'Sciences', 'Mr. Oduya', 3),
    (10, 'Business Studies', 'Humanities', 'Ms. Wangari', 3);

-- Q10. Inserting data into the exam_results table

INSERT INTO greenwood_academy.exam_results (result_id, student_id, subject_id, marks, exam_date, grade)
VALUES 
    (1, 1, 1, 78, '2024-03-15', 'B'),
    (2, 1, 2, 85, '2024-03-16', 'A'),
    (3, 2, 1, 92, '2024-03-15', 'A'),
    (4, 2, 3, 55, '2024-03-17', 'C'),
    (5, 3, 2, 49, '2024-03-16', 'D'),
    (6, 3, 4, 71, '2024-03-18', 'B'),
    (7, 4, 1, 88, '2024-03-15', 'A'),
    (8, 4, 6, 63, '2024-03-19', 'C'),
    (9, 5, 5, 39, '2024-03-20', 'F'),
    (10, 6, 9, 95, '2024-03-21', 'A');

-- Q11. SELECT queries to confirm all 10 rows exist in each of the three tables

SELECT * FROM greenwood_academy.students;
SELECT * FROM greenwood_academy.subjects;
SELECT * FROM greenwood_academy.exam_results;


-- Q12. UPDATE statement to change Esther Akinyi's city to Nairobi

UPDATE greenwood_academy.students 
SET    city = 'Nairobi' 
WHERE  student_id = 5;

-- Q13. UPDATE statement to change the marks for result_id 5 to 59

UPDATE greenwood_academy.exam_results
SET    marks = 59
WHERE  result_id = 5;

-- Q14.  DELETE statement to remove result_id 9 from the exam_results table

DELETE 
FROM  greenwood_academy.exam_results 
WHERE result_id = 9;

