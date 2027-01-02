# Student Course Enrollment Database

A small relational database for a training institute. It manages students, instructors, courses and student enrollments. It is built using SQL only, with SQLite.

## Tables

| Table | What it stores | Main rules |
|---|---|---|
| Students | Name, email, age and city of each student | `student_id` is the primary key, email is unique, first name is required and cannot be blank, age is required and must be greater than 0 |
| Instructors | Name, email and specialization of each instructor | `Instructor_ID` is the primary key, email is unique |
| Courses | Name, duration, fee and instructor of each course | `Course_ID` is the primary key, course name, duration, fee and instructor are all required, duration must be greater than 0, fee cannot be negative (0 is allowed) |
| Enrollments | Which student is in which course, with the date and status | `Enrollment_ID` is the primary key, student, course and status are required, status must be Active, Completed or Dropped, a student can enroll in the same course only once |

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

## Corrections Made

**create_tables.sql**

- `first_name` now rejects empty and space-only names, using `CHECK` with `LENGTH` and `TRIM`.
- `age`, `Duration_Weeks` and `Fee` are now `NOT NULL`. Their range checks are unchanged.
- `Courses.Instructor_ID` is now `NOT NULL`, so every course must have an instructor.
- `UNIQUE(Student_ID, Course_ID)` was added to Enrollments to stop duplicate enrollments.

**queries.sql**

- Queries 20 and 21 now use `ORDER BY Fee` with `LIMIT 1`, which also works in PostgreSQL. If two courses tie, only one is shown and we cannot be sure which one.
- Query 17 now finds and deletes the temporary student by a unique email instead of ID 11.

**Other files**

- All emails are made up and use `example.com`.
- A `.gitignore` was added so that database files are not uploaded.

## Test Log

The tests were run on a newly created database with `PRAGMA foreign_keys = ON`. They were run between `BEGIN` and `ROLLBACK`, so the sample data did not change. Afterwards there were still 10 students, 6 courses and 20 enrollments.

| # | Input | Result | Rule |
|---|---|---|---|
| 1 | First name `NULL` | Rejected | `NOT NULL` |
| 2 | First name empty | Rejected | `CHECK` |
| 3 | First name only spaces | Rejected | `CHECK` |
| 4 | Age `NULL` | Rejected | `NOT NULL` |
| 5 | Age 0 | Rejected | `CHECK` |
| 6 | Course name `NULL` | Rejected | `NOT NULL` |
| 7 | Duration `NULL` | Rejected | `NOT NULL` |
| 8 | Duration 0 | Rejected | `CHECK` |
| 9 | Fee `NULL` | Rejected | `NOT NULL` |
| 10 | Fee -2 | Rejected | `CHECK` |
| 11 | Instructor `NULL` | Rejected | `NOT NULL` |
| 12 | Instructor 99 (does not exist) | Rejected | Foreign key |
| 13 | Fee 0 | Accepted | Valid |
| 14 | Student 1 in course 1 again | Rejected | `UNIQUE` |
| 15 | Student 10 in course 1 | Accepted | Valid |
| 16 | Student 10 in course 2 (same student, different course) | Accepted | Valid |
| 17 | Student with a valid name and age | Accepted | Valid |

### Query results

| Query | Result |
|---|---|
| 17 | The temporary student was added, shown and deleted. The 10 original students remained. |
| 20 | Discrete Mathematics, 11000 |
| 21 | Machine Learning Basics, 30000 |

Query 17 was also tested with another student added first. Only the temporary student was deleted.

## What I Learned

1. **Types of joins:** I only knew about INNER JOIN before this project. I learned about LEFT, RIGHT and FULL OUTER JOIN, and used LEFT JOIN to find students who are not enrolled in any course.
2. **Joining three tables:** Enrollments only stores IDs, so I joined it with Students and Courses to show the student and course names.
3. **Running SQL in VS Code:** I learned to write SQL in separate files and run them with SQLite in the VS Code terminal using `.read`.
4. **Finding the highest count:** `MAX(COUNT())` is not allowed, so I counted the students in each course, sorted the counts with `ORDER BY ... DESC` and kept the first row with `LIMIT 1`.
5. **SQL differs between databases:** I first used `IDENTITY(1,1)`, which is SQL Server syntax. In SQLite I used `INTEGER PRIMARY KEY` to number the IDs automatically.
6. **`NOT NULL` does not stop blank names:** An empty string is still a value, so `NOT NULL` accepts it. I added a `CHECK` that trims the spaces and makes sure the length is not 0.
7. **`UNIQUE` on two columns:** `UNIQUE(Student_ID, Course_ID)` only stops the same pair from repeating. A student can still take other courses, and a course can still have other students.
8. **`MIN` beside a normal column:** `SELECT Course_Name, MIN(Fee)` works in SQLite but fails in PostgreSQL, because `MIN` gives one value while there are many course names. Sorting by fee and using `LIMIT 1` works in both.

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
