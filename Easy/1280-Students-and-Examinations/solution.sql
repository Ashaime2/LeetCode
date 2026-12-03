-- ═══════════════════════════════════════════════════════
--  Problem  : 1280. Students and Examinations
--  URL      : https://leetcode.com/problems/students-and-examinations/submissions/2208781621/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Easy
--  Language : MySQL
--  Runtime  : 998 ms
--  Memory   : 0B
--  Solved   : December 3, 2026
-- ═══════════════════════════════════════════════════════

SELECT
    s.student_id,
    s.student_name,
    sub.subject_name,
    COUNT(e.subject_name) attended_exams
FROM Students s
CROSS JOIN Subjects sub
LEFT JOIN Examinations e
    ON e.student_id = s.student_id
    AND e.subject_name = sub.subject_name
GROUP BY s.student_id, s.student_name, sub.subject_name
ORDER BY s.student_id, sub.subject_name;