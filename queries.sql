USE student_db;

-- View data
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;

-- JOIN
SELECT s.name, c.course_name
FROM Students s
JOIN Enrollments e ON s.id = e.student_id
JOIN Courses c ON c.id = e.course_id;

-- Aggregation
SELECT s.name, COUNT(e.course_id) AS total_courses
FROM Students s
JOIN Enrollments e ON s.id = e.student_id
GROUP BY s.name;

-- Filter
SELECT * FROM Students WHERE age > 20;

-- Subquery
SELECT name 
FROM Students
WHERE id IN (
    SELECT student_id 
    FROM Enrollments 
    WHERE course_id = 1
);

-- Update
UPDATE Students SET age = 21 WHERE id = 1;

-- Delete
DELETE FROM Students WHERE id = 3;