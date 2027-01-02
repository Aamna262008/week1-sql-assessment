CREATE TABLE IF NOT EXISTS Students(
    [student_id] INTEGER PRIMARY KEY,
    [first_name] VARCHAR(50) NOT NULL CHECK(LENGTH(TRIM([first_name]))!=0),
    [last_name] VARCHAR(50),
    [email] VARCHAR(100) UNIQUE,
    [age] INT CHECK (age > 0) NOT NULL,
    [city] VARCHAR(50)

);
CREATE TABLE IF NOT EXISTS Instructors(
    [Instructor_ID] INTEGER PRIMARY KEY,
    [First_Name] VARCHAR(50) NOT NULL,
    [Last_Name] VARCHAR(50) NOT NULL,
    [email] VARCHAR(100) UNIQUE,
    [Specialization] VARCHAR(100)
);
CREATE TABLE IF NOT EXISTS Courses(
    [Course_ID] INTEGER PRIMARY KEY,
    [Course_Name] VARCHAR(100) NOT NULL,
    [Duration_Weeks] INT CHECK (Duration_Weeks>0) NOT NULL,
    [Fee] INT CHECK (Fee>=0) NOT NULL,
    [Instructor_ID] INT REFERENCES Instructors(instructor_id) NOT NULL
);
CREATE TABLE IF NOT EXISTS Enrollments(
    [Enrollment_ID] INTEGER PRIMARY KEY,
    [Student_ID] INT REFERENCES Students(Student_ID) NOT NULL,
    [Course_ID] INT REFERENCES Courses(Course_ID) NOT NULL,
    [Enrollment_Date] DATE,
    [status] VARCHAR(20) CHECK ([status] IN ('Active', 'Completed', 'Dropped')) NOT NULL,
    UNIQUE([Student_ID],[Course_ID])
);
 