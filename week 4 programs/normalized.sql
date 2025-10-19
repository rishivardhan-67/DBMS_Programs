-- Create Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Major VARCHAR(50)
);


-- Insert data into Students Table
INSERT INTO Students (StudentID, StudentName, Major)
VALUES
(1, 'Alice Smith', 'Computer Science'),
(2, 'Bob Jones', 'Mathematics'),
(3, 'Carol Lee', 'Physics');



-- Create Courses Table
CREATE TABLE Courses (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);


-- Insert data into Courses Table
INSERT INTO Courses (CourseID, CourseName, Credits)
VALUES
('C101', 'Intro to CS', 3),
('C102', 'Calculus I', 4),
('C103', 'Physics I', 4);


-- Create Instructors Table
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    InstructorName VARCHAR(50),
    Phone VARCHAR(15)
);


-- Insert data into Instructors Table
INSERT INTO Instructors (InstructorID, InstructorName, Phone)
VALUES
(10, 'Dr. Adams', '555-0100'),
(11, 'Dr. Baker', '555-0111'),
(12, 'Dr. Clark', '555-0122');


-- Create Enrollments Table
CREATE TABLE Enrollments (
    StudentID INT,
    CourseID VARCHAR(10),
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);


-- Insert data into Enrollments Table
INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES
(1, 'C101', '2025-09-01'),
(2, 'C101', '2025-09-03'),
(1, 'C102', '2025-09-02'),
(3, 'C103', '2025-09-04');


-- Create Courses_Instructors Table
CREATE TABLE Courses_Instructors (
    CourseID VARCHAR(10),
    InstructorID INT,
    PRIMARY KEY (CourseID, InstructorID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID)
);


-- Insert data into Courses_Instructors Table
INSERT INTO Courses_Instructors (CourseID, InstructorID)
VALUES
('C101', 10),
('C101', 11),
('C102', 12),
('C103', 10);


-- create database university;
CREATE TABLE univ_denorm ( 
  StudentID INTEGER, StudentName TEXT, Major TEXT, 
  CourseID TEXT, CourseName TEXT, Credits INTEGER, 
  EnrollmentDate TEXT, 
  InstructorID INTEGER, InstructorName TEXT, Phone TEXT 
);


-- Query to insert data values into univ_denorm table.
INSERT INTO univ_denorm 
(StudentID, StudentName, Major, CourseID, CourseName, Credits, EnrollmentDate, InstructorID, 
InstructorName, Phone) 
VALUES 
(1, 'Alice Smith', 'Computer Science', 'C101', 'Intro to CS', 3, '2025-09-01', 10, 'Dr. Adams', '555
0100'), 
(1, 'Alice Smith', 'Computer Science', 'C101', 'Intro to CS', 3, '2025-09-01', 11, 'Dr. Baker', '555
0111'), 
(2, 'Bob Jones', 'Mathematics', 'C101', 'Intro to CS', 3, '2025-09-03', 10, 'Dr. Adams', '555-0100'), 
(2, 'Bob Jones', 'Mathematics', 'C101', 'Intro to CS', 3, '2025-09-03', 11, 'Dr. Baker', '555-0111'), 
(1, 'Alice Smith', 'Computer Science', 'C102', 'Calculus I', 4, '2025-09-02', 11, 'Dr. Baker', '555
0111'), 
(3, 'Carol Lee', 'Physics', 'C103', 'Physics I', 4, '2025-09-04', 12, 'Dr. Clark', '555-0122');



-- Query to view data in the table: 
Select * from univ_denorm;


-- Queries to generate normalized tables: 
 
CREATE TABLE Students AS 
  SELECT DISTINCT StudentID, StudentName, Major FROM univ_denorm; 
 
CREATE TABLE Courses AS 
  SELECT DISTINCT CourseID, CourseName, Credits FROM univ_denorm; 
 
CREATE TABLE Instructors AS 
  SELECT DISTINCT InstructorID, InstructorName, Phone FROM univ_denorm; 
 
CREATE TABLE Enrollments AS 
  SELECT DISTINCT StudentID, CourseID, EnrollmentDate FROM univ_denorm; 
 
CREATE TABLE Course_Instructors AS 
  SELECT DISTINCT StudentID,CourseID, InstructorID FROM univ_denorm;



-- In order to verify 5NF performing JOIN dependency. 
 
SELECT e.StudentID, s.StudentName, s.Major, 
       e.CourseID, c.CourseName, c.Credits, e.EnrollmentDate, 
       ci.InstructorID, i.InstructorName, i.Phone 
FROM Enrollments e 
JOIN Students s ON e.StudentID = s.StudentID 
JOIN Courses c ON e.CourseID = c.CourseID 
JOIN Course_Instructors ci ON c.CourseID = ci.CourseID 
JOIN Instructors i ON ci.InstructorID = i.InstructorID 
ORDER BY e.StudentID, e.CourseID, ci.InstructorID;