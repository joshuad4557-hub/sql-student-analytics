-- 1. Average score by course
SELECT
    c.course_name,
    ROUND(AVG(a.score), 2) AS average_score
FROM courses c
JOIN enrollments e ON e.course_id = c.course_id
JOIN assessments a ON a.enrollment_id = e.enrollment_id
GROUP BY c.course_id, c.course_name
ORDER BY average_score DESC;

-- 2. Students whose average score is at least 90
SELECT
    s.name,
    ROUND(AVG(a.score), 2) AS average_score
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN assessments a ON a.enrollment_id = e.enrollment_id
GROUP BY s.student_id, s.name
HAVING AVG(a.score) >= 90
ORDER BY average_score DESC;

-- 3. Enrollment count by course
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name
ORDER BY enrollment_count DESC;

-- 4. Detailed assessment report
SELECT
    s.name AS student,
    c.course_name,
    a.assessment_name,
    a.score
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c ON c.course_id = e.course_id
JOIN assessments a ON a.enrollment_id = e.enrollment_id
ORDER BY s.name, c.course_name, a.score DESC;
