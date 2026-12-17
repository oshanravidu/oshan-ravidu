USE student_results;

-- 1. Show each student's mark and a simple letter grade.
SELECT s.full_name, sub.subject_name, r.exam_year, r.mark,
       CASE
           WHEN r.mark >= 75 THEN 'A'
           WHEN r.mark >= 65 THEN 'B'
           WHEN r.mark >= 50 THEN 'C'
           ELSE 'F'
       END AS grade
FROM exam_results AS r
JOIN students AS s ON s.student_id = r.student_id
JOIN subjects AS sub ON sub.subject_id = r.subject_id
ORDER BY s.full_name, sub.subject_name;

-- 2. Calculate each student's average and number of recorded subjects.
SELECT s.student_id, s.full_name, ROUND(AVG(r.mark), 2) AS average_mark,
       COUNT(r.result_id) AS subjects_recorded
FROM students AS s
JOIN exam_results AS r ON r.student_id = s.student_id
GROUP BY s.student_id, s.full_name
ORDER BY average_mark DESC;

-- 3. Compare the average mark and pass rate by subject.
SELECT sub.subject_name, ROUND(AVG(r.mark), 2) AS average_mark,
       ROUND(100 * SUM(r.mark >= 50) / COUNT(*), 1) AS pass_rate_percent
FROM subjects AS sub
JOIN exam_results AS r ON r.subject_id = sub.subject_id
GROUP BY sub.subject_id, sub.subject_name
ORDER BY average_mark DESC;

-- 4. List students whose average is at least 75 across three subjects.
SELECT s.full_name, ROUND(AVG(r.mark), 2) AS average_mark
FROM students AS s
JOIN exam_results AS r ON r.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(r.result_id) >= 3 AND AVG(r.mark) >= 75
ORDER BY average_mark DESC;
