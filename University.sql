CREATE DATABASE UniversityDB;
USE UniversityDB;


CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);



INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-05-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2001-03-20', '2021-08-01'),
(3, 'Mike', 'Brown', 'mike.brown@email.com', '2002-07-10', '2023-08-01'),
(4, 'Sara', 'Wilson', 'sara.wilson@email.com', '2001-11-25', '2023-08-01'),
(5, 'David', 'Lee', 'david.lee@email.com', '2000-01-30', '2020-08-01'),
(6, 'Emma', 'Davis', 'emma.davis@email.com', '2003-09-12', '2024-08-01'),
(7, 'Alex', 'Taylor', 'alex.taylor@email.com', '2002-04-18', '2023-08-01'),
(8, 'Lily', 'Moore', 'lily.moore@email.com', '2001-12-05', '2022-08-01'),
(9, 'Ryan', 'Clark', 'ryan.clark@email.com', '2003-06-22', '2024-08-01'),
(10, 'Anna', 'White', 'anna.white@email.com', '2002-08-14', '2023-08-01'),
(11, 'Tom', 'Harris', 'tom.harris@email.com', '2000-10-09', '2021-08-01'),
(12, 'Mia', 'Martin', 'mia.martin@email.com', '2003-02-27', '2024-08-01');

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Database Management', 1, 4),
(104, 'Calculus', 2, 3),
(105, 'Algebra', 2, 3),
(106, 'Operating System', 1, 4);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@email.com', 1, 80000),
(2, 'Bob', 'Lee', 'bob.lee@email.com', 2, 75000),
(3, 'Carol', 'King', 'carol.king@email.com', 1, 90000),
(4, 'Dan', 'Green', 'dan.green@email.com', 2, 70000);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 1, 102, '2022-08-01'),
(4, 3, 101, '2023-08-01'),
(5, 4, 101, '2023-08-01'),
(6, 5, 101, '2020-08-01'),
(7, 6, 101, '2024-08-01'),
(8, 7, 101, '2023-08-01'),
(9, 8, 101, '2022-08-01'),
(10, 9, 101, '2024-08-01'),
(11, 10, 101, '2023-08-01'),
(12, 11, 101, '2021-08-01'),
(13, 12, 101, '2024-08-01'),
(14, 2, 101, '2021-08-01'),
(15, 3, 102, '2023-08-01'),
(16, 4, 104, '2023-08-01');


INSERT INTO Students VALUES (13, 'Test', 'Student', 'test@email.com', '2002-01-01', '2024-08-01');
INSERT INTO Departments VALUES (3, 'Physics');
INSERT INTO Courses VALUES (107, 'Python Programming', 1, 3);
INSERT INTO Instructors VALUES (5, 'Eve', 'Adams', 'eve.adams@email.com', 1, 85000);
INSERT INTO Enrollments VALUES (17, 13, 107, '2024-08-01');


SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;


UPDATE Students SET Email = 'john.new@email.com' WHERE StudentID = 1;
UPDATE Courses SET Credits = 4 WHERE CourseID = 101;
UPDATE Instructors SET Salary = 82000 WHERE InstructorID = 1;
UPDATE Departments SET DepartmentName = 'Computer Science' WHERE DepartmentID = 1;
UPDATE Enrollments SET EnrollmentDate = '2022-08-15' WHERE EnrollmentID = 1;


DELETE FROM Enrollments WHERE EnrollmentID = 17;
DELETE FROM Students WHERE StudentID = 13;
DELETE FROM Instructors WHERE InstructorID = 5;
DELETE FROM Courses WHERE CourseID = 107;
DELETE FROM Departments WHERE DepartmentID = 3;


SELECT * FROM Students
WHERE YEAR(EnrollmentDate) > 2022;


SELECT c.*
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;


SELECT s.*
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID
HAVING COUNT(DISTINCT c.CourseName) = 2;


SELECT DISTINCT s.*
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

t.
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
JOIN Courses c ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentName;


SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;


SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;


SELECT DISTINCT s.*
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

SELECT StudentID, FirstName, LastName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;


SELECT CourseID,
       COUNT(StudentID) AS TotalStudents,
       SUM(COUNT(StudentID)) OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments
GROUP BY CourseID;


SELECT StudentID, FirstName, LastName, EnrollmentDate,
    CASE
        WHEN DATEDIFF(CURDATE(), EnrollmentDate) > 4 * 365 THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLabel
FROM Students;