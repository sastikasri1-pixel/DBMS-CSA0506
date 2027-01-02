CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100)
);

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    Salary DECIMAL(10,2),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Chemistry'),
(5, 'English');

INSERT INTO Employee VALUES
(101, 'Arun', 25000, 1),
(102, 'Priya', 30000, 2),
(103, 'Kumar', 28000, 3),
(104, 'Divya', 35000, 4),
(105, 'Ravi', 32000, 5);

SELECT * FROM Department;

SELECT * FROM Employee;

SELECT
    Department.DeptID,
    Department.DeptName,
    Employee.EmpID,
    Employee.EmpName,
    Employee.Salary
FROM Department
LEFT JOIN Employee
ON Department.DeptID = Employee.DeptID;