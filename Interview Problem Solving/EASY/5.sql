-- 1. Count enrollments for each course
SELECT
    course_name,
    COUNT(*) AS student_count
FROM course_enrollments
GROUP BY course_name
ORDER BY student_count DESC;

-- 2. Display courses with more than one enrollment
SELECT
    course_name,
    COUNT(*) AS student_count
FROM course_enrollments
GROUP BY course_name
HAVING COUNT(*) > 1
ORDER BY student_count DESC;

