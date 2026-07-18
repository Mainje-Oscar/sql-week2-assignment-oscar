-- ===========================================================
-- SECTION F - CASE WHEN
-- Oscar Mainje
-- 18/7/2026
-- ===========================================================

-- Q29. Exam results with grade description

SELECT result_id, marks,
    CASE
    	WHEN marks >= 80 THEN 'Distinction'
    	WHEN marks >= 60 THEN 'Merit'
    	WHEN marks >= 40 THEN 'Pass'
    	ELSE 'Fail'
    END AS perfomance
FROM greenwood_academy.exam_results
ORDER BY marks;

-- Q30. Using CASE WHEN to label each student's level

SELECT student_id, first_name, last_name,
    CASE
    	WHEN class IN ('Form 3', 'Form 4') THEN 'Senior'
    	ELSE 'Junior'
    END AS student_level
FROM greenwood_academy.students
ORDER BY student_level;
    
