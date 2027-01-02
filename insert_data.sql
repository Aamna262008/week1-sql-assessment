INSERT INTO Students(first_name,last_name,email,age,city) VALUES 
('Sarah','Syed','sara1@example.com',17,'Karachi'),
('Aamna','Faisal','aamna@example.com',19,'Karachi'),
('Eshal','Khurram','eshal@example.com',18,'Islamabad'),
('Muhammad','Mustafa','M.m@example.com',18,'Lahore'),
('Abdullah','Khurram','Abdullah@example.com',18,'Faisalabad'),
('Maria','Syed','maria1315@example.com',16,'Islamabad'),
('Ali','Khan','AK@example.com',21,'Lahore'),
('Marium','Sheikh','marium123564@example.com',18,'Islamabad'),
('Sarah','Khan','sarah1@example.com',18,'Lahore'),
('Maya','Linn','maya@example.com',20,'London');

INSERT INTO Instructors(first_name,last_name,email,specialization) VALUES
('Ubaidullah','Sheikh','ubaidullah@example.com','Computer Science'),
('Marium','Khan','marium@example.com','Mathematics'),
('Abdullah','Ali','A.a@example.com','AI');

INSERT INTO Courses(course_name, duration_weeks, fee, instructor_id) VALUES
('Python Programming',8,15000,1),
('Statistics for Data Science',10,18000,2),
('Web Development',12,22000,1),
('Machine Learning Basics',16,30000,3),
('Discrete Mathematics',3,8000,2),
('SQL Fundamentals',6,12000,1);

INSERT INTO Enrollments(student_id, course_id, enrollment_date, status) VALUES
(4,3,'2026-08-10','Completed'),
(7,1,'2026-09-10','Dropped'),
(2,4,'2026-10-05','Active'),
(1,1,'2026-09-07','Completed'),
(9,6,'2026-12-01','Active'),
(5,2,'2026-09-14','Completed'),
(3,1,'2026-09-10','Completed'),
(6,3,'2026-11-09','Active'),
(8,1,'2026-11-16','Active'),
(1,6,'2026-11-23','Active'),
(7,6,'2026-09-21','Completed'),
(2,1,'2026-09-07','Completed'),
(9,3,'2026-10-12','Dropped'),
(4,6,'2026-11-23','Active'),
(3,2,'2026-11-02','Active'),
(6,5,'2026-09-21','Completed'),
(5,1,'2026-11-16','Active'),
(2,3,'2026-11-09','Active'),
(7,4,'2026-10-05','Active'),
(1,2,'2026-11-02','Active');