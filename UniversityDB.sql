DROP DATABASE IF EXISTS UniversityDB;
CREATE DATABASE UniversityDB;
USE UniversityDB;


-- ========== 1. Departments ==========

DROP TABLE Departments;
CREATE TABLE Departments(DepartmentID INT PRIMARY KEY,
DepartmentName VARCHAR(50));

INSERT INTO Departments VALUES(1,'Computer Science'),
(2,'Mathematics'),
(3,'Artificial Intelligence'),
(4,'Machine Learning'),
(5,'Data Science');

SELECT * FROM Departments;

-- ========== 2. Students ==========

CREATE TABLE Students(StudentID INT PRIMARY KEY,
FirstName VARCHAR(50),
LastName VARCHAR(50),
Email VARCHAR(100),
BirthDate DATE,
EnrollmentDate DATE );

INSERT INTO Students VALUES(1,'John','Doe','john.doe@gmail.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane.smith@gmail.com','1999-05-25','2021-08-01'),
(3,'Riya','Patel','riya.patel@email.com','2003-03-10','2023-08-01'),
(4,'Aarav','Shah','aarav.shah@email.com','2004-11-22','2024-08-01'),
(5,'Neha','Mehta','neha.mehta@email.com','2001-07-08','2020-08-01');

SELECT * FROM Students;

-- ========== 3. Courses ==========

CREATE TABLE Courses (CourseID INT PRIMARY KEY,
CourseName VARCHAR(50),
DepartmentID  INT,
Credits INT,
FOREIGN KEY(DepartmentID)REFERENCES Departments(DepartmentID));

INSERT INTO Courses VALUES(101,'Introduction to SQL',1,3),
(102,'Data Structures',2,4),
(103,'Linear Algebra',2,3),
(104,'Artificial Intelligence',3,4),
(105,'Machine Learning',4,3);

SELECT * FROM Courses;

-- ========== 4. Instructors ==========

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors VALUES
(1,'Alice','Johnson','alice.johnson@univ.com',1,75000),
(2,'Bob','Lee','bob.lee@univ.com',2,68000),
(3,'Carol','Brown','carol.brown@univ.com',1,82000),
(4,'David','Wilson','david.wilson@univ.com',3,71000),
(5,'Priya','Desai','priya.desai@univ.com',4,65000);

SELECT * FROM Instructors;

-- ========== 5. Enrollments ==========

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01'),
(3,1,102,'2022-08-02'),
(4,3,101,'2023-08-01'),
(5,4,103,'2024-08-01');

SELECT * FROM Enrollments;



-- ========== Q1. CRUD on all tables ==========
-- Create

INSERT INTO Departments VALUES(6,'Data Analytics');
INSERT INTO Students VALUES(6,'Test','User','test.user@gmail.com','2002-02-02','2025-08-01');
INSERT INTO Courses VALUES(106,'Genetics',6,4);
INSERT INTO Instructors VALUES(6,'Temp','Teacher','temp@univ.com',6,50000);
INSERT INTO Enrollments VALUES(6,6,106,'2025-08-01');

-- Read

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;

-- Update

UPDATE Departments SET DepartmentName='Deep Learning' WHERE DepartmentID=6;
UPDATE Students SET Email='new.user@gmail.com' WHERE StudentID=6;
UPDATE Courses SET Credits=4  WHERE CourseID=106;
UPDATE Instructors SET Salary=55000 WHERE InstructorID=6;
UPDATE Enrollments SET EnrollmentDate='2025-08-05' WHERE EnrollmentID=6;

-- Delete 
DELETE FROM Enrollments WHERE EnrollmentID=6;
DELETE FROM Instructors WHERE InstructorID=6;
DELETE FROM Courses WHERE CourseID=106;
DELETE FROM Departments WHERE DepartmentID=6;
DELETE FROM Students WHERE StudentID=6;

 
-- Q2. Students who enrolled after 2022
SELECT * FROM Enrollments WHERE EnrollmentDate >'2022-12-31';

-- Q3. Mathematics department courses, limit 5
SELECT C.* FROM Courses c JOIN Departments d ON c.DepartmentID= d.DepartmentID WHERE d.DepartmentName='Mathematics' LIMIT 5;

-- Q4. Students per course, only courses with more than 5 students
SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- Q5. Students enrolled in BOTH courses
SELECT s.StudentId,s.FirstName,s.LastName FROM Students s JOIN Enrollments e ON s.StudentID=e.StudentID JOIN Courses c ON e.CourseID=c.CourseId WHERE c.CourseName IN('Introduction to SQL','Data Structure') GROUP BY s.StudentID,s.FirstName,s.LastName HAVING COUNT(DISTINCT c.CourseID)=2;

-- Q6. Students enrolled in EITHER course
SELECT DISTINCT s.StudentID,s.FirstName,s.LastName FROM Students s JOIN Enrollments e ON s.StudentID =e.StudentID JOIN Courses c ON e.CourseID=c.CourseID WHERE c.CourseName IN ('Introduction to SQL','Data Structures');

 
-- Q7. Average credits
SELECT AVG(Credits) AS AverageCredits FROM Courses;

-- Q8. Maximum instructor salary in Computer Science
SELECT MAX(i.Salary ) AS MaxSalary FROM Instructors i JOIN Departments d ON i.DepartmentID=d.DepartmentID WHERE d.DepartmentName='Computer Science';

-- Q9. Number of students enrolled in each department
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents FROM Departments d  LEFT JOIN Courses c ON d.DepartmentID=c.DepartmentID LEFT JOIN Enrollments e ON c.CourseID=e.CourseID GROUP BY d.DepartmentID,d.DepartmentName;

-- Q10. INNER JOIN
SELECT s.FirstName,s.LastName,c.CourseName FROM Students s INNER JOIN Enrollments e ON s.StudentID=e.StudentID INNER JOIN Courses c  ON e.CourseId=c.CourseID;

-- Q11. LEFT JOIN
SELECT s.FirstName,s.LastName,c.CourseName FROM Students s LEFT JOIN Enrollments e ON s.StudentID=e.StudentID LEFT JOIN Courses c  ON e.CourseId=c.CourseID;

-- Q12. Subquery: students in courses with more than 10 students
SELECT DISTINCT s.* FROM Students s JOIN Enrollments e ON s.StudentID=e.StudentID WHERE e.CourseID IN(SELECT CourseID FROM Enrollments GROUP BY CourseID HAVING COUNT(StudentID)>10);

-- Q13. Year from EnrollmentDate
SELECT FirstName,LastName ,YEAR(EnrollmentDate)AS EnrollmentYear FROM Students;

-- Q14. Instructor full name
SELECT CONCAT(FirstName,' ',LastName) AS FullName  FROM Instructors;

-- Q15. Running total of enrollments (window function)
SELECT EnrollmentID,CourseID,EnrollmentDate, COUNT(*) OVER (ORDER BY EnrollmentID,EnrollmentDate)AS RunningTotal FROM Enrollments;


-- Q16. Senior / Junior
SELECT FirstName,LastName,EnrollmentDate,CASE WHEN EnrollmentDate < DATE_SUB(CURDATE(),INTERVAL 4 YEAR )THEN 'Senior' ELSE 'Junior' END AS StudentLevel FROM Students;


