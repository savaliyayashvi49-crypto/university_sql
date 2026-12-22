# university_sql

University Course Management System
Project: Final Project
This project aims to synthesize and apply a broad range of SQL concepts through a comprehensive database design and query execution process. You will design a relational database for a university course management system, populate it with sample data, and perform various SQL operations to extract meaningful insights.

Table of Contents
Project Overview
Database Design
Tables and Fields
Sample Data
SQL Concepts Used
Queries to Perform
How to Run This Project
Project Files
Assumption
Conclusion
Project Overview
The University Course Management System is a relational database project designed to manage information related to students, courses, instructors, enrollments, and departments in a university.

This system helps to:

Store student information
Store course information
Store instructor information
Manage student enrollments in courses
Manage departments
Perform CRUD operations on all tables
Retrieve useful information using SQL queries
Analyze data using aggregate functions, joins, subqueries, and window functions
This project is developed using MySQL.

Database Design
Database Name:

UniversityDB
The database contains 5 tables:

Students
Courses
Instructors
Enrollments
Departments
Relationships
One department can have many courses.
One department can have many instructors.
One student can enroll in many courses.
One course can have many students.
The Enrollments table connects Students and Courses.
Tables and Fields
1. Students Table
Field	Description
StudentID	Unique ID of the student
FirstName	First name of the student
LastName	Last name of the student
Email	Email address of the student
BirthDate	Date of birth of the student
EnrollmentDate	Date when the student enrolled
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);
2. Courses Table
Field	Description
CourseID	Unique ID of the course
CourseName	Name of the course
DepartmentID	Department offering the course
Credits	Number of credits for the course
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
3. Instructors Table
Field	Description
InstructorID	Unique ID of the instructor
FirstName	First name of the instructor
LastName	Last name of the instructor
Email	Email address of the instructor
DepartmentID	Department of the instructor
Salary	Salary of the instructor
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
4. Enrollments Table
Field	Description
EnrollmentID	Unique ID of the enrollment
StudentID	ID of the enrolled student
CourseID	ID of the course
EnrollmentDate	Date of enrollment
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
5. Departments Table
Field	Description
DepartmentID	Unique ID of the department
DepartmentName	Name of the department
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);
Sample Data
Sample data is inserted into all tables for testing the queries.

Departments
Computer Science
Mathematics
Courses
Introduction to SQL
Data Structures
Database Management
Calculus
Algebra
Operating System
Example Students
John Doe
Jane Smith
Mike Brown
Sara Wilson
David Lee
Example Instructors
Alice Johnson
Bob Lee
Carol King
Dan Green
More sample records are available in the SQL file so that queries like HAVING COUNT > 5 and HAVING COUNT > 10 can return results.

SQL Concepts Used
This project uses the following SQL concepts:

CREATE DATABASE
CREATE TABLE
PRIMARY KEY
FOREIGN KEY
INSERT
SELECT
UPDATE
DELETE
WHERE
LIMIT
GROUP BY
HAVING
COUNT
AVG
MAX
INNER JOIN
LEFT JOIN
Subquery
YEAR()
CONCAT()
CASE WHEN
DATEDIFF()
CURDATE()
Window Function
SUM() OVER()
Queries to Perform
The following 16 queries are performed in this project:

Perform CRUD Operations on all tables.
Retrieve students who enrolled after 2022.
Retrieve courses offered by the Mathematics department with a limit of 5 courses.
Get the number of students enrolled in each course, filtering for courses with more than 5 students.
Find students who are enrolled in both Introduction to SQL and Data Structures.
Find students who are either enrolled in Introduction to SQL or Data Structures.
Calculate the average number of credits for all courses.
Find the maximum salary of instructors in the Computer Science department.
Count the number of students enrolled in each department.
INNER JOIN: Retrieve students and their corresponding courses.
LEFT JOIN: Retrieve all students and their corresponding courses, if any.
Subquery: Find students enrolled in courses that have more than 10 students.
Extract the year from the EnrollmentDate of students.
Concatenate the instructor's first and last name.
Calculate the running total of students enrolled in courses.
Label students as 'Senior' or 'Junior' based on their year of enrollment. If the enrollment date is more than 4 years from the current date, put the label 'Senior' otherwise 'Junior'.
All queries with their SQL code are available in the SQL file.

How to Run This Project
Option 1: Using MySQL Workbench
Open MySQL Workbench.
Connect to your MySQL server.
Open the file University_Course_Management_System.sql.
Select all code.
Click on the Execute button.
Check the output of each query.
Option 2: Using VS Code
Open VS Code.
Install the Database Client extension.
Connect MySQL using localhost and root user.
Open the file University_Course_Management_System.sql.
Run the SQL file.
Check the result of each query.
Option 3: Using MySQL Command Line
Open MySQL command line.
Login with your username and password.
Run the following command:
SOURCE University_Course_Management_System.sql;
Project Files
File Name	Description
University_Course_Management_System.sql	Complete SQL code with tables, sample data, and 16 queries
README.md	Project documentation
Assumption
In Query 8, the maximum salary of instructors is asked, but the Salary field was not given in the Instructors table fields.

Therefore, a Salary column is added to the Instructors table to complete Query 8.

Salary DECIMAL(10,2)
Conclusion
The University Course Management System project demonstrates how a relational database can be designed and managed using SQL. Through this project, important SQL concepts such as CRUD operations, joins, aggregate functions, subqueries, string functions, date functions, conditional statements, and window functions are applied in a practical way.

This project helps in understanding database design, table relationships, and data retrieval for real-world university management systems.
