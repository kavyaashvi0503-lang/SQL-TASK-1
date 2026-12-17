CREATE DATABASE Day2_Practice;
USE Day2_Practice;

CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);

SELECT * FROM Students;

SELECT DISTINCT Department FROM Students;
SELECT * FROM Students ORDER BY Age ASC;
SELECT Name,Marks FROM Students ORDER BY Marks DESC;
SELECT * FROM Students LIMIT 3;
SELECT Name FROM Students WHERE Age>18;
SELECT Department , COUNT(*) AS Total FROM Students
GROUP BY Department;
SELECT Department , COUNT(*) AS Total FROM Students
GROUP BY Department
HAVING COUNT(*)>1;
SELECT COUNT(*) AS Total FROM Students;
SELECT SUM(Marks) AS Sum FROM Students;
SELECT AVG(Marks) AS Avg FROM Students;
SELECT MAX(Marks) AS Max FROM Students;
SELECT MIN(Marks) AS Min FROM Students;
SELECT MAX(Marks) AS Max,MIN(Marks) AS Min FROM Students;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);
INSERT INTO Departments VALUES
(1,'CSE'),
(2,'ECE'),
(3,'IT');
SELECT * FROM Departments;

CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
INSERT INTO StudentDetails VALUES
(201,'Asha',1),(202,'Arun',2),(203,'varun',3);
SELECT * FROM StudentDetails;
INSERT INTO StudentDetails VALUES
(201,'kavya',4);
INSERT INTO StudentDetails VALUES
(204,'thanu',5);


CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);
SELECT * FROM Students;

SELECT Department, AVG(Marks) AS Avg FROM Students
GROUP BY Department
HAVING AVG(Marks) > 80;

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);
SELECT * FROM Students;
SELECT COUNT(DISTINCT Age) AS Age FROM Students;
SELECT Name,Department,Marks FROM Students ORDER BY Marks DESC 
LIMIT 2;
SELECT Department,Age,COUNT(*) AS Total FROM Students
GROUP BY Department,Age;
SELECT Department ,COUNT(*) AS Total ,
SUM(MARKS) AS Sum FROM Students
GROUP BY Department
HAVING COUNT(*)>=2 AND SUM(Marks)>170;
SELECT AVG(Marks) AS Avg FROM Students WHERE Department IN ('CSE','ECE'); 
SELECT Department ,SUM(Marks) AS Sum FROM Students 
WHERE Marks >= 85
GROUP BY Department;
SELECT Department ,AVG(Marks) AS Avg FROM Students 
GROUP BY Department
ORDER BY AVG(Marks) DESC
LIMIT 1;
CREATE TABLE Cources(
CourseID INT PRIMARY KEY,
CourseName VARCHAR(50)
);
INSERT INTO Cources VALUES
(201,'CSE'),
(202,'ECE');
SELECT * FROM Cources;

CREATE TABLE StudentCources(
EntryID INT PRIMARY KEY,
RollNo INT,
CourseID INT,
FOREIGN KEY(RollNo) REFERENCES Students(RollNo),
FOREIGN KEY(CourseID) REFERENCES Cources(CourseID)
);





