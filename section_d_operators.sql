-- ===========================================================
-- SECTION D - Range, Membership & Search Operators
-- Oscar Mainje
-- 18/7/2026
-- ===========================================================

-- Q21. Finding all exam results where marks are between 50 and 80 (inclusive).

SELECT result_id, student_id, subject_id
FROM   greenwood_academy.exam_results
WHERE  marks >= 50 AND marks <= 70
ORDER BY marks;

-- Q22. Finding all exams that took place between 15th March 2024 and 18th March 2024.

SELECT result_id, student_id, subject_id, exam_date  
FROM   greenwood_academy.exam_results
WHERE  exam_date BETWEEN '2024-03-15' AND '2024-03-18'
ORDER BY exam_date;

-- Q23. Finding all students who live in Nairobi, Mombasa, or Kisumu using IN

SELECT first_name, last_name
FROM   greenwood_academy.students
WHERE  city IN ('Nairobi', 'Mombasa', 'Kisumu')
ORDER BY city;

-- Q24. Finding all students who are NOT in Form 2 or Form 3 using NOT IN.

SELECT student_id, first_name, last_name
FROM   greenwood_academy.students
WHERE  class NOT IN ('Form 2', 'Form 3')
ORDER BY student_id;

-- Q25. Finding all students whose first name starts with the letter 'A' or 'E' using LIKE.

SELECT student_id, first_name
FROM   greenwood_academy.students
WHERE  first_name LIKE 'A%' OR first_name LIKE 'E%'
ORDER BY student_id;

-- Q26. Finding all subjects whose subject name contains the word 'Studies'.

SELECT subject_name
FROM   greenwood_academy.subjects
WHERE  subject_name LIKE '%Studies%'
ORDER BY subject_name;
