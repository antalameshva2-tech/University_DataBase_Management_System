<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0f172a,50:312e81,100:6d28d9&height=230&section=header&text=University%20Database%20Management%20System&fontSize=34&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=SQL%20Final%20Project&descAlignY=58" width="100%" alt="University Database Management System"/>

```mermaid
flowchart LR
    D[🏛️ Departments]:::d --- S[👩‍🎓 Students]:::s --- C[📘 Courses]:::c --- I[👨‍🏫 Instructors]:::i --- E[📝 Enrollments]:::e
    classDef d fill:#1e1b4b,stroke:#f472b6,stroke-width:3px,color:#fff
    classDef s fill:#1e1b4b,stroke:#38bdf8,stroke-width:3px,color:#fff
    classDef c fill:#1e1b4b,stroke:#a78bfa,stroke-width:3px,color:#fff
    classDef i fill:#1e1b4b,stroke:#34d399,stroke-width:3px,color:#fff
    classDef e fill:#1e1b4b,stroke:#fbbf24,stroke-width:3px,color:#fff
```

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Workbench](https://img.shields.io/badge/MySQL-Workbench-00758F?style=for-the-badge&logo=mysql&logoColor=white)
![Tables](https://img.shields.io/badge/Tables-5-success?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-16-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

</div>

## Overview

A relational database for managing departments, students, courses, instructors and enrollments, built with MySQL 8.0. It demonstrates database design, CRUD operations and SQL analysis through 16 tasks.

## Table of Contents

- [Project at a Glance](#project-at-a-glance)
- [Questions This Database Answers](#questions-this-database-answers)
- [Technologies Used](#technologies-used)
- [Database Design](#database-design)
- [Project Flow](#project-flow)
- [SQL Concepts Covered](#sql-concepts-covered)
- [Query Summary](#query-summary)
- [Key Findings](#key-findings)
- [Queries and Output](#queries-and-output)
- [Output File](#output-file)
- [Getting Started](#getting-started)
- [Repository Structure](#repository-structure)
- [Future Scope](#future-scope)
- [Assumptions](#assumptions)

## Project at a Glance

<table>
<tr>
<td align="center" width="25%"><h2>5</h2>Related tables</td>
<td align="center" width="25%"><h2>4</h2>Foreign key relationships</td>
<td align="center" width="25%"><h2>16</h2>SQL tasks</td>
<td align="center" width="25%"><h2>25</h2>Sample records</td>
</tr>
</table>

## Questions This Database Answers

| Question | Query |
|---|:---:|
| Which students joined after 2022? | Q2 |
| Who is taking both SQL and Data Structures? | Q5 |
| How many students does each department have? | Q9 |
| Which students have not enrolled in any course? | Q11 |
| How have total enrollments grown, record by record? | Q15 |
| Which students are seniors? | Q16 |

## Technologies Used

| Technology | Purpose |
|---|---|
| 🐬 **MySQL 8.0** | Database server |
| 🧰 **MySQL Workbench** | Writing and running queries |
| 📝 **SQL** | Tables, CRUD and analysis |
| 🧜 **Mermaid** | Diagrams in this README |
| 🐙 **GitHub** | Hosting and submission |

## Database Design

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : employs
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : has

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }
    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID FK
        decimal Salary
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

| Table | Stores | Records |
|---|---|:---:|
| 🏛️ Departments | Academic departments | 5 |
| 👩‍🎓 Students | Student details | 5 |
| 📘 Courses | Courses of each department | 5 |
| 👨‍🏫 Instructors | Instructor details and salary | 5 |
| 📝 Enrollments | Who is enrolled in which course | 5 |

### Relationships

| Parent | Child | Type | Foreign key |
|---|---|:---:|---|
| Departments | Courses | One to many | `Courses.DepartmentID` |
| Departments | Instructors | One to many | `Instructors.DepartmentID` |
| Students | Enrollments | One to many | `Enrollments.StudentID` |
| Courses | Enrollments | One to many | `Enrollments.CourseID` |

`Enrollments` links students and courses, which resolves their many-to-many relationship.

## Project Flow

```mermaid
flowchart LR
    A[🗄️ Create Database] --> B[📋 Create Tables]
    B --> C[✍️ Insert 5 Records]
    C --> D[🔁 CRUD]
    D --> E[🔍 Queries 2 to 16]
    E --> F[📊 Output]
```

## SQL Concepts Covered

| Area | Concepts |
|---|---|
| Design | Primary keys, foreign keys |
| Data manipulation | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| Combining data | `INNER JOIN`, `LEFT JOIN`, subquery |
| Aggregation | `COUNT`, `AVG`, `MAX`, `GROUP BY`, `HAVING` |
| Functions and logic | `YEAR`, `CONCAT`, `DATE_SUB`, window function, `CASE` |

> [!IMPORTANT]
> Parent rows are inserted first and deleted last to satisfy foreign key constraints.

```mermaid
mindmap
  root((SQL Project))
    Design
      Primary Key
      Foreign Key
    CRUD
      INSERT
      SELECT
      UPDATE
      DELETE
    Analysis
      Joins
      Subquery
      Aggregation
    Functions
      YEAR
      CONCAT
      Window
      CASE
```

## Query Summary

| # | Task | Concept | Result |
|:---:|---|---|---|
| 1 | CRUD on all tables | `INSERT` `SELECT` `UPDATE` `DELETE` | Temporary 6th row added, then removed |
| 2 | Students enrolled after 2022 | `WHERE` | Riya, Aarav |
| 3 | Mathematics courses | `JOIN` `LIMIT` | Data Structures, Linear Algebra |
| 4 | Courses with more than 5 students | `GROUP BY` `HAVING` | No rows |
| 5 | Students in both SQL and Data Structures | `HAVING COUNT(DISTINCT)` | John |
| 6 | Students in either course | `IN` `DISTINCT` | John, Jane, Riya |
| 7 | Average credits | `AVG` | 3.4 |
| 8 | Highest salary in Computer Science | `MAX` | 82000 |
| 9 | Students per department | `LEFT JOIN` `COUNT` | CS: 2, Mathematics: 3, others: 0 |
| 10 | Students and their courses | `INNER JOIN` | 5 rows |
| 11 | All students with courses, if any | `LEFT JOIN` | 6 rows (Neha has `NULL`) |
| 12 | Courses with more than 10 students | Subquery | No rows |
| 13 | Enrollment year | `YEAR()` | 2020 to 2024 |
| 14 | Instructor full name | `CONCAT()` | 5 names |
| 15 | Running total of enrollments | Window function | 1 to 5 |
| 16 | Senior or Junior | `CASE` `DATE_SUB()` | 3 Senior, 2 Junior (December 2026) |

## Key Findings

Based on the sample data:

- **Mathematics** has 3 enrolled students and **Computer Science** has 2. The other three departments have none.
- **John Doe** is the only student taking both Introduction to SQL and Data Structures.
- **Neha Mehta** is not enrolled in any course.
- The average course load is **3.4 credits**.

```mermaid
pie showData
    title Enrollments by Course
    "Introduction to SQL" : 2
    "Data Structures" : 2
    "Linear Algebra" : 1
```

## Queries and Output

Click a query to view its SQL and output.

<details>
<summary>📅 <b>Q2. Students who enrolled after 2022</b></summary>

```sql
SELECT *
FROM Students
WHERE EnrollmentDate >'2022-12-31';
```

**Output**

```text
+-----------+-----------+----------+----------------------+------------+----------------+
| StudentID | FirstName | LastName | Email                | BirthDate  | EnrollmentDate |
+-----------+-----------+----------+----------------------+------------+----------------+
|         3 | Riya      | Patel    | riya.patel@email.com | 2003-03-10 | 2023-08-01     |
|         4 | Aarav     | Shah     | aarav.shah@email.com | 2004-11-22 | 2024-08-01     |
+-----------+-----------+----------+----------------------+------------+----------------+
```

</details>

<details>
<summary>➗ <b>Q3. Mathematics department courses, limit 5</b></summary>

```sql
SELECT c.*
FROM Courses c
JOIN Departments d ON c.DepartmentID= d.DepartmentID
WHERE d.DepartmentName='Mathematics'
LIMIT 5;
```

**Output**

```text
+----------+-----------------+--------------+---------+
| CourseID | CourseName      | DepartmentID | Credits |
+----------+-----------------+--------------+---------+
|      102 | Data Structures |            2 |       4 |
|      103 | Linear Algebra  |            2 |       3 |
+----------+-----------------+--------------+---------+
```

</details>

<details>
<summary>👥 <b>Q4. Students per course, only courses with more than 5 students</b></summary>

```sql
SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;
```

**Output**

> 🟡 **Empty set**: no course has that many students in this sample data.

</details>

<details>
<summary>🤝 <b>Q5. Students enrolled in BOTH courses</b></summary>

```sql
SELECT s.StudentId,s.FirstName,s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
JOIN Courses c ON e.CourseID=c.CourseId
WHERE c.CourseName IN('Introduction to SQL','Data Structures')
GROUP BY s.StudentID,s.FirstName,s.LastName
HAVING COUNT(DISTINCT c.CourseID)=2;
```

**Output**

```text
+-----------+-----------+----------+
| StudentId | FirstName | LastName |
+-----------+-----------+----------+
|         1 | John      | Doe      |
+-----------+-----------+----------+
```

</details>

<details>
<summary>🔀 <b>Q6. Students enrolled in EITHER course</b></summary>

```sql
SELECT DISTINCT s.StudentID,s.FirstName,s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID =e.StudentID
JOIN Courses c ON e.CourseID=c.CourseID
WHERE c.CourseName IN ('Introduction to SQL','Data Structures');
```

**Output**

```text
+-----------+-----------+----------+
| StudentID | FirstName | LastName |
+-----------+-----------+----------+
|         1 | John      | Doe      |
|         2 | Jane      | Smith    |
|         3 | Riya      | Patel    |
+-----------+-----------+----------+
```

</details>

<details>
<summary>📊 <b>Q7. Average credits</b></summary>

```sql
SELECT AVG(Credits) AS AverageCredits
FROM Courses;
```

**Output**

```text
+----------------+
| AverageCredits |
+----------------+
|         3.4000 |
+----------------+
```

</details>

<details>
<summary>💰 <b>Q8. Maximum instructor salary in Computer Science</b></summary>

```sql
SELECT MAX(i.Salary ) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='Computer Science';
```

**Output**

```text
+-----------+
| MaxSalary |
+-----------+
|  82000.00 |
+-----------+
```

</details>

<details>
<summary>🏛️ <b>Q9. Number of students enrolled in each department</b></summary>

```sql
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d 
LEFT JOIN Courses c ON d.DepartmentID=c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID=e.CourseID
GROUP BY d.DepartmentID,d.DepartmentName;
```

**Output**

```text
+-------------------------+---------------+
| DepartmentName          | TotalStudents |
+-------------------------+---------------+
| Computer Science        |             2 |
| Mathematics             |             3 |
| Artificial Intelligence |             0 |
| Machine Learning        |             0 |
| Data Science            |             0 |
+-------------------------+---------------+
```

</details>

<details>
<summary>🔗 <b>Q10. INNER JOIN</b></summary>

```sql
SELECT s.FirstName,s.LastName,c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID=e.StudentID
INNER JOIN Courses c  ON e.CourseId=c.CourseID;
```

**Output**

```text
+-----------+----------+---------------------+
| FirstName | LastName | CourseName          |
+-----------+----------+---------------------+
| John      | Doe      | Introduction to SQL |
| Jane      | Smith    | Data Structures     |
| John      | Doe      | Data Structures     |
| Riya      | Patel    | Introduction to SQL |
| Aarav     | Shah     | Linear Algebra      |
+-----------+----------+---------------------+
```

</details>

<details>
<summary>⬅️ <b>Q11. LEFT JOIN</b></summary>

```sql
SELECT s.FirstName,s.LastName,c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID=e.StudentID
LEFT JOIN Courses c  ON e.CourseId=c.CourseID;
```

**Output**

```text
+-----------+----------+---------------------+
| FirstName | LastName | CourseName          |
+-----------+----------+---------------------+
| John      | Doe      | Introduction to SQL |
| Jane      | Smith    | Data Structures     |
| John      | Doe      | Data Structures     |
| Riya      | Patel    | Introduction to SQL |
| Aarav     | Shah     | Linear Algebra      |
| Neha      | Mehta    | NULL                |
+-----------+----------+---------------------+
```

</details>

<details>
<summary>🪆 <b>Q12. Subquery: students in courses with more than 10 students</b></summary>

```sql
SELECT DISTINCT s.*
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
WHERE e.CourseID IN(SELECT CourseID
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID)>10);
```

**Output**

> 🟡 **Empty set**: no course has that many students in this sample data.

</details>

<details>
<summary>🗓️ <b>Q13. Year from EnrollmentDate</b></summary>

```sql
SELECT FirstName,LastName ,YEAR(EnrollmentDate)AS EnrollmentYear
FROM Students;
```

**Output**

```text
+-----------+----------+----------------+
| FirstName | LastName | EnrollmentYear |
+-----------+----------+----------------+
| John      | Doe      |           2022 |
| Jane      | Smith    |           2021 |
| Riya      | Patel    |           2023 |
| Aarav     | Shah     |           2024 |
| Neha      | Mehta    |           2020 |
+-----------+----------+----------------+
```

</details>

<details>
<summary>🔤 <b>Q14. Instructor full name</b></summary>

```sql
SELECT CONCAT(FirstName,' ',LastName) AS FullName 
FROM Instructors;
```

**Output**

```text
+---------------+
| FullName      |
+---------------+
| Alice Johnson |
| Bob Lee       |
| Carol Brown   |
| David Wilson  |
| Priya Desai   |
+---------------+
```

</details>

<details>
<summary>📈 <b>Q15. Running total of enrollments (window function)</b></summary>

```sql
SELECT EnrollmentID,CourseID,EnrollmentDate, COUNT(*) OVER (ORDER BY EnrollmentID,EnrollmentDate)AS RunningTotal
FROM Enrollments;
```

**Output**

```text
+--------------+----------+----------------+--------------+
| EnrollmentID | CourseID | EnrollmentDate | RunningTotal |
+--------------+----------+----------------+--------------+
|            1 |      101 | 2022-08-01     |            1 |
|            2 |      102 | 2021-08-01     |            2 |
|            3 |      102 | 2022-08-02     |            3 |
|            4 |      101 | 2023-08-01     |            4 |
|            5 |      103 | 2024-08-01     |            5 |
+--------------+----------+----------------+--------------+
```

</details>

<details>
<summary>🎖️ <b>Q16. Senior / Junior</b></summary>

```sql
SELECT FirstName,LastName,EnrollmentDate,CASE WHEN EnrollmentDate < DATE_SUB(CURDATE(),INTERVAL 4 YEAR )THEN 'Senior' ELSE 'Junior' END AS StudentLevel
FROM Students;
```

**Output**

```text
+-----------+----------+----------------+--------------+
| FirstName | LastName | EnrollmentDate | StudentLevel |
+-----------+----------+----------------+--------------+
| John      | Doe      | 2022-08-01     | Senior       |
| Jane      | Smith    | 2021-08-01     | Senior       |
| Riya      | Patel    | 2023-08-01     | Junior       |
| Aarav     | Shah     | 2024-08-01     | Junior       |
| Neha      | Mehta    | 2020-08-01     | Senior       |
+-----------+----------+----------------+--------------+
```

</details>

## Output File

All results are also collected in [`output.txt`](output.txt).

<details>
<summary>📄 <b>View the full output.txt</b></summary>

```text
══════════════════════════════════════════════════════════════════════════════
★  UNIVERSITY DATABASE MANAGEMENT SYSTEM : SQL OUTPUT  ★
   Developed by Meshva Antala  |  MySQL 8.0
══════════════════════════════════════════════════════════════════════════════

▶ Q1. CRUD on all tables
──────────────────────────────────────────────────────────────────────────────
✔ Temporary 6th row added, then removed.

▶ Q2. Students who enrolled after 2022
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT *
FROM Students
WHERE EnrollmentDate >'2022-12-31';

◆ Output

+-----------+-----------+----------+----------------------+------------+----------------+
| StudentID | FirstName | LastName | Email                | BirthDate  | EnrollmentDate |
+-----------+-----------+----------+----------------------+------------+----------------+
|         3 | Riya      | Patel    | riya.patel@email.com | 2003-03-10 | 2023-08-01     |
|         4 | Aarav     | Shah     | aarav.shah@email.com | 2004-11-22 | 2024-08-01     |
+-----------+-----------+----------+----------------------+------------+----------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q3. Mathematics department courses, limit 5
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT c.*
FROM Courses c
JOIN Departments d ON c.DepartmentID= d.DepartmentID
WHERE d.DepartmentName='Mathematics'
LIMIT 5;

◆ Output

+----------+-----------------+--------------+---------+
| CourseID | CourseName      | DepartmentID | Credits |
+----------+-----------------+--------------+---------+
|      102 | Data Structures |            2 |       4 |
|      103 | Linear Algebra  |            2 |       3 |
+----------+-----------------+--------------+---------+

══════════════════════════════════════════════════════════════════════════════

▶ Q4. Students per course, only courses with more than 5 students
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

◆ Output

⚠ Empty set: no course has that many students in this sample data.

══════════════════════════════════════════════════════════════════════════════

▶ Q5. Students enrolled in BOTH courses
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT s.StudentId,s.FirstName,s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
JOIN Courses c ON e.CourseID=c.CourseId
WHERE c.CourseName IN('Introduction to SQL','Data Structures')
GROUP BY s.StudentID,s.FirstName,s.LastName
HAVING COUNT(DISTINCT c.CourseID)=2;

◆ Output

+-----------+-----------+----------+
| StudentId | FirstName | LastName |
+-----------+-----------+----------+
|         1 | John      | Doe      |
+-----------+-----------+----------+

══════════════════════════════════════════════════════════════════════════════

▶ Q6. Students enrolled in EITHER course
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT DISTINCT s.StudentID,s.FirstName,s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID =e.StudentID
JOIN Courses c ON e.CourseID=c.CourseID
WHERE c.CourseName IN ('Introduction to SQL','Data Structures');

◆ Output

+-----------+-----------+----------+
| StudentID | FirstName | LastName |
+-----------+-----------+----------+
|         1 | John      | Doe      |
|         2 | Jane      | Smith    |
|         3 | Riya      | Patel    |
+-----------+-----------+----------+

══════════════════════════════════════════════════════════════════════════════

▶ Q7. Average credits
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

◆ Output

+----------------+
| AverageCredits |
+----------------+
|         3.4000 |
+----------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q8. Maximum instructor salary in Computer Science
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT MAX(i.Salary ) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='Computer Science';

◆ Output

+-----------+
| MaxSalary |
+-----------+
|  82000.00 |
+-----------+

══════════════════════════════════════════════════════════════════════════════

▶ Q9. Number of students enrolled in each department
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d 
LEFT JOIN Courses c ON d.DepartmentID=c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID=e.CourseID
GROUP BY d.DepartmentID,d.DepartmentName;

◆ Output

+-------------------------+---------------+
| DepartmentName          | TotalStudents |
+-------------------------+---------------+
| Computer Science        |             2 |
| Mathematics             |             3 |
| Artificial Intelligence |             0 |
| Machine Learning        |             0 |
| Data Science            |             0 |
+-------------------------+---------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q10. INNER JOIN
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT s.FirstName,s.LastName,c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID=e.StudentID
INNER JOIN Courses c  ON e.CourseId=c.CourseID;

◆ Output

+-----------+----------+---------------------+
| FirstName | LastName | CourseName          |
+-----------+----------+---------------------+
| John      | Doe      | Introduction to SQL |
| Jane      | Smith    | Data Structures     |
| John      | Doe      | Data Structures     |
| Riya      | Patel    | Introduction to SQL |
| Aarav     | Shah     | Linear Algebra      |
+-----------+----------+---------------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q11. LEFT JOIN
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT s.FirstName,s.LastName,c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID=e.StudentID
LEFT JOIN Courses c  ON e.CourseId=c.CourseID;

◆ Output

+-----------+----------+---------------------+
| FirstName | LastName | CourseName          |
+-----------+----------+---------------------+
| John      | Doe      | Introduction to SQL |
| Jane      | Smith    | Data Structures     |
| John      | Doe      | Data Structures     |
| Riya      | Patel    | Introduction to SQL |
| Aarav     | Shah     | Linear Algebra      |
| Neha      | Mehta    | NULL                |
+-----------+----------+---------------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q12. Subquery: students in courses with more than 10 students
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT DISTINCT s.*
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
WHERE e.CourseID IN(SELECT CourseID
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID)>10);

◆ Output

⚠ Empty set: no course has that many students in this sample data.

══════════════════════════════════════════════════════════════════════════════

▶ Q13. Year from EnrollmentDate
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT FirstName,LastName ,YEAR(EnrollmentDate)AS EnrollmentYear
FROM Students;

◆ Output

+-----------+----------+----------------+
| FirstName | LastName | EnrollmentYear |
+-----------+----------+----------------+
| John      | Doe      |           2022 |
| Jane      | Smith    |           2021 |
| Riya      | Patel    |           2023 |
| Aarav     | Shah     |           2024 |
| Neha      | Mehta    |           2020 |
+-----------+----------+----------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q14. Instructor full name
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT CONCAT(FirstName,' ',LastName) AS FullName 
FROM Instructors;

◆ Output

+---------------+
| FullName      |
+---------------+
| Alice Johnson |
| Bob Lee       |
| Carol Brown   |
| David Wilson  |
| Priya Desai   |
+---------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q15. Running total of enrollments (window function)
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT EnrollmentID,CourseID,EnrollmentDate, COUNT(*) OVER (ORDER BY EnrollmentID,EnrollmentDate)AS RunningTotal
FROM Enrollments;

◆ Output

+--------------+----------+----------------+--------------+
| EnrollmentID | CourseID | EnrollmentDate | RunningTotal |
+--------------+----------+----------------+--------------+
|            1 |      101 | 2022-08-01     |            1 |
|            2 |      102 | 2021-08-01     |            2 |
|            3 |      102 | 2022-08-02     |            3 |
|            4 |      101 | 2023-08-01     |            4 |
|            5 |      103 | 2024-08-01     |            5 |
+--------------+----------+----------------+--------------+

══════════════════════════════════════════════════════════════════════════════

▶ Q16. Senior / Junior
──────────────────────────────────────────────────────────────────────────────
◆ Query

SELECT FirstName,LastName,EnrollmentDate,CASE WHEN EnrollmentDate < DATE_SUB(CURDATE(),INTERVAL 4 YEAR )THEN 'Senior' ELSE 'Junior' END AS StudentLevel
FROM Students;

◆ Output

+-----------+----------+----------------+--------------+
| FirstName | LastName | EnrollmentDate | StudentLevel |
+-----------+----------+----------------+--------------+
| John      | Doe      | 2022-08-01     | Senior       |
| Jane      | Smith    | 2021-08-01     | Senior       |
| Riya      | Patel    | 2023-08-01     | Junior       |
| Aarav     | Shah     | 2024-08-01     | Junior       |
| Neha      | Mehta    | 2020-08-01     | Senior       |
+-----------+----------+----------------+--------------+

══════════════════════════════════════════════════════════════════════════════

✔ END OF OUTPUT
```

</details>

## Getting Started

**Prerequisites:** MySQL 8.0 and, optionally, MySQL Workbench.

1. Clone or download this repository.
2. Open `UniversityDB.sql` in MySQL Workbench and execute it, or use the MySQL command line:

```sql
source path/to/UniversityDB.sql
```

> [!WARNING]
> The script drops and recreates `UniversityDB`.

## Repository Structure

```text
.
├── README.md          # Project documentation
├── UniversityDB.sql   # Schema, sample data and queries
└── output.txt         # Query results
```

## Future Scope

These features are planned and are not part of the current version.

### Development Checklist

- [x] **Version 1.0:** Database design, CRUD and 16 SQL tasks
- [ ] **Version 2.0:** Views, stored procedures, triggers and indexes
- [ ] **Version 3.0:** Web application, login system and dashboard
- [ ] **Version 4.0:** Cloud database and performance prediction

<details>
<summary>🧪 <b>Version 2.0 preview: planned SQL</b></summary>

These examples are drafts for the next version. They are not part of `UniversityDB.sql`.

```sql
-- View: students with their courses
CREATE VIEW StudentCourses AS
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;

-- Index: faster search by enrollment date
CREATE INDEX idx_students_enrollment ON Students (EnrollmentDate);

DELIMITER $$

-- Stored procedure: courses of one student
CREATE PROCEDURE GetStudentCourses(IN p_StudentID INT)
BEGIN
    SELECT * FROM StudentCourses WHERE StudentID = p_StudentID;
END$$

-- Trigger: block duplicate enrollment
CREATE TRIGGER prevent_duplicate_enrollment
BEFORE INSERT ON Enrollments
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Enrollments
               WHERE StudentID = NEW.StudentID AND CourseID = NEW.CourseID) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Student is already enrolled';
    END IF;
END$$

DELIMITER ;
```

</details>

### Roadmap

```mermaid
timeline
    title Project Roadmap
    Version 1.0 : Database design : CRUD : 16 queries
    Version 2.0 : Views : Stored procedures : Triggers : Indexes
    Version 3.0 : Web application : Login system : Dashboard
    Version 4.0 : Cloud database : Performance prediction with ML
```

### Planned Features

| Planned feature | Technology |
|---|---|
| 🌐 Web interface for students and teachers | React, Node.js |
| ⚙️ Backend API | Express.js or Python Flask |
| 🔐 Secure login with roles | JWT |
| 📊 Reports and dashboard | Power BI |
| 🤖 Predict student performance | Python, scikit-learn |
| ☁️ Online database | AWS RDS |
| 📋 Attendance, marks and fees modules | MySQL |
| 📧 Email notification on enrollment | Nodemailer |
| 📱 Mobile app for students | React Native |
| 💾 Automatic database backup | `mysqldump`, scheduled tasks |

## Assumptions

- A `Salary` column is added to `Instructors` for query 8.
- "After 2022" means from 1 January 2023.
- "Senior" means enrolled more than 4 years before the current date.
- Queries 4 and 12 return no rows because the sample data is small.

---

<div align="center">

### 👩‍💻 Developed by Meshva Antala

⭐ If you find this project useful, consider giving it a star.

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:667eea,100:764ba2&height=120&section=footer" width="100%" alt="footer"/>

</div>
