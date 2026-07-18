-- ===========================================================
-- SECTION C - Querying the Data (Filtering with WHERE)
-- Oscar Mainje
-- 18/7/2026
-- ===========================================================

-- Q15. Finding all Form 4 students

SELECT student_id, first_name, last_name
FROM   greenwood_academy.students
WHERE  class = 'Form 4'
ORDER BY student_id;

-- Q16. Finding all subjects in the Science department

SELECT subject_name
FROM   greenwood_academy.subjects
WHERE  department = 'Sciences'
ORDER BY subject_name;

-- Q17. Finding marks greater than or equal to 70

SELECT result_id, student_id, subject_id
FROM   greenwood_academy.exam_results
WHERE  marks >= 70
ORDER BY marks;

-- Q18. Finding all female students 

SELECT student_id, first_name, last_name
FROM   greenwood_academy.students
WHERE  gender = 'F'
ORDER BY student_id;

-- Q19. Finding all students who are in Form 3 AND from Nairobi.

SELECT student_id, first_name, last_name
FROM   greenwood_academy.students
WHERE  class = 'Form 3' AND city = 'Nairobi'
ORDER BY student_id;

-- Q20. Finding all students who are in Form 2 OR Form 4

SELECT student_id, first_name, last_name
FROM   greenwood_academy.students
WHERE  class = 'Form 2' OR class = 'Form 4'
ORDER BY student_id;

