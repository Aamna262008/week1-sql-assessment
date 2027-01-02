-- Query 1: Display all students
SELECT * 
FROM Students;

-- Query 2: Display first name, last name and email of every student
SELECT first_name,last_name,email
FROM Students;

-- Query 3: Find students older than 17
SELECT * 
FROM Students
WHERE age>17;

-- Query 4: Find all students from Islamabad
SELECT *
FROM Students
WHERE city='Islamabad';

-- Query 5: Display students alphabetically by last name
SELECT *
FROM Students
ORDER BY last_name ASC;

-- Query 6: Display the five youngest students
SELECT *
FROM Students
ORDER BY age ASC
LIMIT 5;

-- Query 7: Find courses costing more than 15000
SELECT *
FROM Courses
WHERE Fee>15000;

-- Query 8: Display courses from highest to lowest fee
SELECT *
FROM Courses
ORDER BY Fee DESC;

-- Query 9: Find students aged between 16 and 20
SELECT * 
FROM Students
WHERE Age>=16 AND Age<=20;

-- Query 10: Find students who live in Karachi or Lahore
SELECT *
From Students
WHERE city IN ('Karachi', 'Lahore');

-- Query 11: Find students whose first name begins with A
SELECT *
FROM Students
WHERE first_name LIKE 'A%' OR first_name LIKE 'a%';

-- Query 12: Find courses that last between 4 and 12 weeks
SELECT *
FROM Courses
WHERE  Duration_Weeks BETWEEN 4 AND 12;

-- Query 13: Change one student's email address
UPDATE Students
SET email='eshal.new@example.com'
WHERE student_id=3;

-- Proof of the change
SELECT * 
FROM Students 
WHERE student_id=3;

-- Query 14: Change one student's city
UPDATE Students
SET city='Karachi'
WHERE student_id=5;

-- Proof of the change
SELECT * 
FROM Students 
WHERE student_id=5;

-- Query 15: Increase the fee of one course
UPDATE Courses
SET Fee=11000
WHERE Course_ID=5;

-- Proof of the change
SELECT * 
FROM Courses 
WHERE Course_ID=5;

-- Query 16: Change one enrollment from Active to Completed
UPDATE Enrollments
SET status='Completed'
WHERE Enrollment_ID=3;

-- Proof of the change
SELECT * 
FROM Enrollments 
WHERE Enrollment_ID=3;

-- Query 17 (Part 1): Add a temporary student
INSERT INTO Students(first_name,last_name,email,age,city) VALUES
('temp','student','ts@example.com',17,'Karachi');

-- Query 17 (Part 2): Show the temporary student
SELECT *
FROM Students
WHERE email='ts@example.com';

-- Query 17 (Part 3): Delete the temporary student
DELETE FROM Students
WHERE email='ts@example.com';

-- Query 17 (Part 4): Show that the student is removed
SELECT * 
FROM Students;

-- Query 18: Count the students in the database
SELECT COUNT(*) AS Total_Students
FROM Students;

-- Query 19: Find the average age of the students
SELECT AVG(age) AS Average_Age
FROM Students;

-- Query 20: Find the cheapest course
SELECT Course_Name,Fee
FROM Courses
ORDER BY Fee ASC
LIMIT 1;

-- Query 21: Find the most expensive course
SELECT Course_Name,Fee
FROM Courses
ORDER BY Fee DESC
LIMIT 1;
-- Ties (Queries 20 and 21): LIMIT 1 shows only one course, and we cannot be sure which one

-- Query 22: Find the total value of all course fees
SELECT SUM(Fee) AS Total_Fees
FROM Courses;

-- Query 23: Count students from each city
SELECT city,COUNT(*) AS Total_Students
FROM Students
GROUP BY city;

-- Query 24: Count enrollments for each status
SELECT Status,COUNT(*) AS Total
FROM Enrollments
GROUP BY Status;

-- Query 25: Count students enrolled in each course
SELECT Course_ID,COUNT(*) AS Total_Students
FROM Enrollments
GROUP BY Course_ID;

-- Query 26: Show courses with more than 3 students
SELECT Course_ID
FROM Enrollments
GROUP BY Course_ID
HAVING COUNT(*) > 3;

-- Query 27: Show each course with its instructor
SELECT c.Course_ID,c.Course_Name,CONCAT(i.First_Name, ' ',i.Last_Name) AS Instructor_Name
FROM Courses AS c
INNER JOIN Instructors AS i
ON c.Instructor_ID=i.Instructor_ID;

-- Query 28: Display student name and course name for every enrollment
SELECT CONCAT(s.First_Name,' ',s.Last_Name) AS Student_Name,c.Course_Name
FROM Students AS s
INNER JOIN Enrollments AS e
ON s.Student_ID=e.Student_ID
INNER JOIN Courses AS c
ON c.Course_ID=e.Course_ID;

-- Query 29: Display student name, course, enrollment date and status
SELECT CONCAT(s.First_Name,' ',s.Last_Name) AS Student_Name,c.Course_Name,e.Enrollment_Date,e.Status
FROM Students AS s
INNER JOIN Enrollments AS e
ON s.Student_ID=e.Student_ID
INNER JOIN Courses AS c
ON c.Course_ID=e.Course_ID;

-- Query 30: Show all students enrolled in Python Programming
SELECT *
FROM Students AS s
INNER JOIN Enrollments AS e
ON s.Student_ID=e.Student_ID
INNER JOIN Courses AS c
ON c.Course_ID=e.Course_ID
WHERE c.Course_Name='Python Programming';

-- Query 31: Show all courses taken by one student
SELECT *
FROM Enrollments AS e
INNER JOIN Courses AS c
ON e.Course_ID=c.Course_ID
WHERE e.Student_ID=1;

-- Query 32: Show course name, instructor name and number of students
SELECT c.Course_Name,CONCAT(i.First_Name,' ',i.Last_Name) AS Instructor_Name,COUNT(*) AS Enrolled_Student
FROM Enrollments as e
INNER JOIN Courses as c
ON e.Course_ID=c.Course_ID
INNER JOIN Instructors as i
ON c.Instructor_ID=i.Instructor_ID
GROUP BY e.Course_ID;

-- Challenge 1: Course with the highest number of students
SELECT c.Course_Name,COUNT(s.student_ID) AS Total_Students
FROM Enrollments AS e
INNER JOIN Courses AS c
ON e.Course_ID=c.Course_ID
INNER JOIN Students AS s
ON s.Student_ID=e.Student_ID
GROUP BY c.Course_Name
ORDER BY Total_Students DESC
LIMIT 1;

-- Challenge 2: Students enrolled in more than one course
SELECT CONCAT(s.First_Name,' ',s.Last_Name) AS Student_Name,COUNT(e.Course_ID) AS Total_Courses
FROM Enrollments AS e
INNER JOIN Students AS s
ON e.Student_ID=s.Student_ID
GROUP BY e.Student_ID
HAVING Total_Courses>1;

-- Challenge 3: Instructor who teaches the most students
SELECT CONCAT(i.First_Name,' ',i.Last_Name) AS Instructor_Name,COUNT(DISTINCT e.Student_ID) AS Students_Per_Instructor
FROM Courses AS c
INNER JOIN Instructors AS i
ON c.Instructor_ID=i.Instructor_ID
INNER JOIN Enrollments AS e
ON e.Course_ID=c.Course_ID
GROUP BY c.Instructor_ID
ORDER BY Students_Per_Instructor DESC
LIMIT 1;

-- Challenge 4: Students who have completed at least one course
SELECT s.*
FROM Students AS s
LEFT JOIN 
Enrollments AS e
ON e.Student_ID=s.Student_ID
WHERE e.Status='Completed'
GROUP BY s.Student_ID
HAVING Count(e.Course_ID)>=1;

-- Challenge 5: Students not enrolled in any course
SELECT s.*
FROM Students AS s
LEFT JOIN Enrollments AS e
ON s.student_id=e.Student_ID
WHERE e.Student_ID IS NULL;
