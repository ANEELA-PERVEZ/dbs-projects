CREATE DATABASE student_db;
USE student_db;
CREATE TABLE Students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 16)
);
CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL
);
CREATE TABLE Enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(id),
    FOREIGN KEY (course_id) REFERENCES Courses(id)
);
INSERT INTO Students (name, email, age)
VALUES 
('Ali', 'ali@gmail.com', 20),
('Sara', 'sara@gmail.com', 22),
('Ahmed', 'ahmed@gmail.com', 19);

INSERT INTO Courses (course_name)
VALUES 
('Database'),
('Artificial Intelligence'),
('Programming');

INSERT INTO Enrollments (student_id, course_id)
VALUES 
(1,1),
(1,2),
(2,1),
(3,3);
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT s.name, c.course_name
FROM Students s
JOIN Enrollments e ON s.id = e.student_id
JOIN Courses c ON c.id = e.course_id;
SELECT s.name, COUNT(e.course_id) AS total_courses
FROM Students s
JOIN Enrollments e ON s.id = e.student_id
GROUP BY s.name;
SELECT * FROM Students WHERE age > 20;
SELECT name 
FROM Students
WHERE id IN (
    SELECT student_id 
    FROM Enrollments 
    WHERE course_id = 1
);
CREATE INDEX idx_name ON Students(name);
UPDATE Students SET age = 21 WHERE id = 1;
DELETE FROM Students WHERE id = 3;