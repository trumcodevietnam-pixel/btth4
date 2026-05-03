-- 1
SELECT *
FROM students
WHERE age < (
    SELECT age
    FROM students
    WHERE student_id = 'SV001'
);

-- 2
SELECT s.student_name, s.student_id, e.score
FROM students s, enrollments e, courses c
WHERE s.student_id = e.student_id
AND e.course_id = c.course_id
AND c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2, courses c2
    WHERE e2.course_id = c2.course_id
    AND c2.course_name = 'Tiếng Anh Giao Tiếp'
);

-- 3
SELECT *
FROM students
WHERE student_id NOT IN (
    SELECT student_id
    FROM enrollments
);

-- 4
DELETE FROM enrollments
WHERE course_id = (
    SELECT course_id
    FROM courses
    WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';