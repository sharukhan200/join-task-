

CREATE TABLE EmployeeDetails (
    EmpID INT PRIMARY KEY,
    EmpFirstName VARCHAR(50),
    EmpLastName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10, 2),
    Gender VARCHAR(10),
    Age INT
);


INSERT INTO EmployeeDetails (EmpID, EmpFirstName, EmpLastName, DepartmentID, Salary, Gender, Age)
VALUES
(101, 'John', 'Doe', 1, 55000.00, 'Male', 28),
(102, 'Alice', 'Smith', 2, 62000.00, 'Female', 32),
(103, 'Bob', 'Johnson', 3, 70000.00, 'Male', 35),
(104, 'Diana', 'Brown', 4, 58000.00, 'Female', 30),
(105, 'Charlie', 'Davis', 5, 52000.00, 'Male', 26),
(106, 'Eva', 'Miller', 6, 61000.00, 'Female', 31),
(107, 'Frank', 'Wilson', 7, 75000.00, 'Male', 40),
(108, 'Grace', 'Taylor', 8, 50000.00, 'Female', 27),
(109, 'Harry', 'Anderson', 9, 68000.00, 'Male', 33),
(110, 'Isla', 'Thomas', 10, 72000.00, 'Female', 29);




 CREATE TABLE Department1 (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    Location VARCHAR(50)
);


INSERT INTO Department1 (DepartmentID, DepartmentName, Location)
VALUES
(1, 'Human Resources', 'New York'),
(2, 'Finance', 'Chicago'),
(3, 'IT', 'San Francisco'),
(4, 'Marketing', 'Los Angeles'),
(5, 'Sales', 'Houston'),
(6, 'Logistics', 'Atlanta'),
(7, 'Legal', 'Washington'),
(8, 'Support', 'Boston'),
(9, 'Product', 'Seattle'),
(10, 'R&D', 'Austin');

select EmpFirstName,EmpLastName,DepartmentName
from Employeedetails,Department1
where Employeedetails.DepartmentID=Department1.DepartmentID;


select DepartmentName,EmpFirstName,EmpLastName
from Employeedetails, Department1
where Employeedetails.DepartmentID=Department1.DepartmentID;

select count(EmpID),DepartmentName
from Employeedetails, Department1
where Employeedetails.DepartmentID=Department1.DepartmentID
group by DepartmentName;


select *
from Employeedetails, Department1
where Employeedetails.DepartmentID=Department1.DepartmentID 
and DepartmentName = "Human resources";

select EmpFirstName,EmpLastName,DepartmentName
from Employeedetails,Department1
where Employeedetails.DepartmentID=Department1.DepartmentID
order by DepartmentName;

SELECT EmpFirstName, EmpLastName, EmployeeDetails.DepartmentID
FROM EmployeeDetails
INNER JOIN Department1 ON EmployeeDetails.DepartmentID = Department1.DepartmentID;
