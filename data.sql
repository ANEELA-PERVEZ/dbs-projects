USE student_db;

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