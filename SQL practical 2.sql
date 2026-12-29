CREATE database Company_DB;
USE Company_DB;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);
INSERT INTO Departments VALUES
(1, 'HR', 'Delhi'),
(2, 'IT', 'Mumbai'),
(3, 'Sales', 'Lucknow'),
(4, 'Finance', 'Kanpur'),
(5, 'Marketing', 'Prayagraj'),
(6, 'Testing', 'Varanasi'),
(7, 'Support', 'Jaipur'),
(8, 'Training', 'Bhopal');

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    ManagerID INT,
    Salary INT
);
INSERT INTO Employees VALUES
(101, 'Rahul', 1, NULL, 50000),
(102, 'Priya', 2, 101, 40000),
(103, 'Amit', 2, 101, 35000),
(104, 'Neha', 3, 102, 45000),
(105, 'Ravi', 3, 102, 30000),
(106, 'Pooja', 4, 103, 55000),
(107, 'Ankit', 5, 103, 25000),
(108, 'Sneha', 6, 104, 60000);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(50),
    DeptID INT
);

INSERT INTO Projects VALUES
(201, 'Website', 2),
(202, 'App Development', 2),
(203, 'Sales Report', 3),
(204, 'Payroll', 4),
(205, 'Recruitment', 1),
(206, 'Marketing Plan', 5),
(207, 'Software Testing', 6),
(208, 'Employee Training', 8);


CREATE TABLE Assignments (
    EmpID INT,
    ProjectID INT,
    HoursWorked INT
);

INSERT INTO Assignments VALUES
(101, 205, 20),
(102, 201, 30),
(103, 202, 40),
(104, 203, 25),
(105, 203, 15),
(106, 204, 35),
(107, 206, 20),
(101, 201, 10);

SELECT * FROM Departments;

SELECT * FROM Employees;

SELECT * FROM Projects;

SELECT * FROM Assignments;

SELECT
E.EmpName,
D.DeptName,
P.ProjectName,
A.HoursWorked
FROM Employees E
INNER JOIN Departments D
ON E.DeptID = D.DeptID
INNER JOIN Assignments A
ON E.EmpID = A.EmpID
INNER JOIN Projects P
ON A.ProjectID = P.ProjectID;

SELECT
E.EmpID,
E.EmpName,
A.ProjectID
FROM Employees E
LEFT JOIN Assignments A
ON E.EmpID = A.EmpID
WHERE A.ProjectID IS NULL;

SELECT
D.DeptID,
D.DeptName,
E.EmpName
FROM Employees E
RIGHT JOIN Departments D
ON E.DeptID = D.DeptID
WHERE E.EmpID IS NULL;


SELECT
E.EmpName AS Employee_Name,
M.EmpName AS Manager_Name
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmpID;


SELECT
D.DeptName,
L.Location
FROM Departments D
CROSS JOIN
(SELECT DISTINCT Location FROM Departments) L;


SELECT
EmpName,
DeptID,
Salary
FROM Employees E
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
    WHERE DeptID = E.DeptID
);


SELECT
P.ProjectID,
P.ProjectName,
SUM(A.HoursWorked) AS Total_Hours
FROM Projects P
INNER JOIN Assignments A
ON P.ProjectID = A.ProjectID
GROUP BY P.ProjectID, P.ProjectName
HAVING SUM(A.HoursWorked) =
(
    SELECT MAX(TotalHours)
    FROM
    (
        SELECT SUM(HoursWorked) AS TotalHours
        FROM Assignments
        GROUP BY ProjectID
    ) AS Temp
);
