-- ===========================================================
-- SECTION E - COUNT
-- Oscar Mainje
-- 18/7/2026
-- ===========================================================

-- Q27. Number of students currently in Form 3

SELECT count(*) AS form_3_students
FROM   greenwood_academy.students
WHERE  class = 'Form 3'; 

-- Q28. Number of scores either 70 or above

SELECT count(*) AS scores_70_and_above
FROM   greenwood_academy.exam_results
WHERE  marks >= 70;
