# Student Course Enrollment Database

A small relational database for a training institute. It manages students, instructors, courses and student enrollments. It is built using SQL only, with SQLite.

## Tables

| Table | What it stores | Main rules |
|---|---|---|
| Students | Name, email, age and city of each student | `student_id` is the primary key, email is unique, first name is required, age must be greater than 0 |
| Instructors | Name, email and specialization of each instructor | `Instructor_ID` is the primary key, email is unique |
| Courses | Name, duration, fee and instructor of each course | `Course_ID` is the primary key, course name is required, duration must be greater than 0, fee cannot be negative |
| Enrollments | Which student is in which course, with the date and status | `Enrollment_ID` is the primary key, status must be Active, Completed or Dropped |

## Relationships

- **Instructors to Courses (one-to-many):** `Courses.Instructor_ID` references `Instructors`.
- **Students to Enrollments (one-to-many):** `Enrollments.Student_ID` references `Students`.
- **Courses to Enrollments (one-to-many):** `Enrollments.Course_ID` references `Courses`.
- **Students to Courses (many-to-many):** connected through the Enrollments table.

## How to Run

1. Open a terminal in this folder and create a new database:

   ```
   sqlite3 school.db
   ```

2. At the `sqlite>` prompt, run:

   ```
   PRAGMA foreign_keys = ON;
   .headers on
   .mode column
   .read create_tables.sql
   .read insert_data.sql
   .read queries.sql
   ```

Start with a new database and run each file once. To start over, delete `school.db` and repeat these steps.

## What I Learned

1. **Types of joins:** I only knew about INNER JOIN before this project. I learned about LEFT, RIGHT and FULL OUTER JOIN, and used LEFT JOIN to find students who are not enrolled in any course.
2. **Joining three tables:** Enrollments only stores IDs, so I joined it with Students and Courses to show the student and course names.
3. **Running SQL in VS Code:** I learned to write SQL in separate files and run them with SQLite in the VS Code terminal using `.read`.
4. **Finding the highest count:** `MAX(COUNT())` is not allowed, so I counted the students in each course, sorted the counts with `ORDER BY ... DESC` and kept the first row with `LIMIT 1`.
5. **SQL differs between databases:** I first used `IDENTITY(1,1)`, which is SQL Server syntax. In SQLite I used `INTEGER PRIMARY KEY` to number the IDs automatically.

## Database Questions

**1. What is a primary key?**

A primary key is a column that uniquely identifies each row in a table. It cannot be repeated or empty. For example, `student_id` tells apart two students who are both named Sarah.

**2. Why should student email be unique?**

An email belongs to one person and is used to contact them. If two students had the same email, their messages would get mixed up. The `UNIQUE` rule makes the database reject a repeated email.

**3. What is a foreign key?**

A foreign key is a column in one table that refers to the primary key of another table. For example, `Student_ID` in Enrollments refers to `student_id` in Students. It stops an enrollment from being added for a student who does not exist.

**4. What relationship exists between Instructor and Course?**

It is a one-to-many relationship. One instructor can teach many courses, but each course has only one instructor. This is done with `Instructor_ID` as a foreign key in Courses. For example, Ubaidullah teaches three courses.

**5. What relationship exists between Student and Course?**

It is a many-to-many relationship. One student can take many courses, and one course can have many students. They are linked through the Enrollments table, which has a foreign key to each. For example, Aamna takes three courses, and Python Programming has six students.

**6. Why do we need an enrollments table instead of putting course_id directly inside students?**

One student can take many courses, but a single `course_id` column can only hold one. Repeating the student's row for each course would duplicate their details, so the table would not be normalised. The Enrollments table solves this by storing one row for each student and course pair, along with its date and status.

**7. What is the difference between WHERE and HAVING?**

WHERE filters individual rows before they are grouped. HAVING filters groups after GROUP BY, so it can use aggregates like COUNT. In Query 26 I used `HAVING COUNT(*) > 3`, because the number of students is only known after the rows are grouped by course.

**8. What is the difference between INNER JOIN and LEFT JOIN?**

INNER JOIN shows only the rows that match in both tables. LEFT JOIN keeps every row from the left table and puts NULL where there is no match on the right. In Challenge 5 I used LEFT JOIN to find Maya, who is not enrolled in any course.
