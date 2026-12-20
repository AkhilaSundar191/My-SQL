-- assignment 1

-- DDL commands

-- Q1: Table Creation (CREATE)
-- a: creation of 'Employee' table
   CREATE database Employee;
   use employee;
   CREATE table Departments(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
    );

-- b: creation of 'LOCATION' table

create table Location(
  location_id INT PRIMARY KEY,
  location VARCHAR(30) 
  );
 -- c: Creation of EMPLOYEE table
CREATE table Employees(
  employee_id INT primary key,
  employee_name VARCHAR(100),
  gender ENUM('Male','Female','other'),
  age INT,
  hiredate DATE,
  designation VARCHAR(100),
  department_id INT,
  location_id INT,
  salary DECIMAL(10,2)
  );
  
  select* from employees;
  select* from departments;
  select * from location;
  
  
  -- Q2: Table Alteration (ALTER)
  
  -- Add a new column named "email" to the Employees table to store employee email addresses. 
  alter table employees add column email VARCHAR(200);
  
  -- Modify the data type of the "designation" column in the Employees table to support a wider range of values. 
  alter TABLE employees modify designation varchar (255);
  
  --  Drop the “age” column from the Employees table. 
  alter table employees drop  age;
  
 --  Rename the “hire_date” column to “date_of_joining”.
 alter table employees RENAME column hiredate to date_of_joining;
 
 -- Q3: Table Renaming (RENAME)
 
 -- Rename the "Departments" table to "Departments_Info".
 RENAME table Departments to Departments_Info;
 show tables;
 
   -- Rename the "Location" table to "Locations". 
 RENAME table Location to Locations;
 
 -- Q4:  Table Truncation (TRUNCATE)
 
 -- Write an SQL statement to truncate the Employees table. 
 TRUNCATE table employees;
 select* from employees;
 
 -- Q5:   Database & Table Dropping (DROP)
 
  -- Write the SQL statements to drop the Employees table and then the “employee” database.  
      drop table employees;
      drop DATABASE employee;
  
-- Constraints :

--  Database Recreation:  Drop the 'employee' database if it exists and recreate it 
         CREATE database Employee;
	     use employee;

-- Departments Table: 
--   Ensure that the "department_id" uniquely identifies each department. 
--  Set up constraints on the "department_name" to avoid duplicate and null entries. 

	    CREATE table Departments(
          department_id INT PRIMARY KEY ,
          department_name VARCHAR(100) not null unique
          );
          
-- Location Table: 
--  Establish a mechanism to automatically generate unique identifiers for each location, ensuring that they are incremented sequentially
--  Implement constraints to prevent the insertion of null and duplicate locations.
        create table Location(
		  location_id INT PRIMARY KEY AUTO_INCREMENT,
          location VARCHAR(30) not null UNIQUE
          );

-- Employees Table: 
--   Guarantee that each employee has a distinct identifier. 
--   Create a restriction to ensure that the employee's name is always provided. 
--   Limit the acceptable values for the "gender" field to only 'M' or 'F'. 
--   Enforce a condition to ensure that the employee's age is 18 or above. 
--   Automatically assign the current date to the "hire_date" field if not specified. 
--   Establish links between the "department_id" and "location_id" fields in the "employees" table and their respective tables.

		CREATE table Employees(
           employee_id INT primary key,
		   employee_name VARCHAR(100) not NULL,
           gender ENUM('M','F'),
           age INT check (age >=18),
           hiredate DATE default (current_date),
           designation VARCHAR(100),
           department_id INT,
		   FOREIGN KEY(department_id) REFERENCES departments(department_id),
           location_id INT,
           foreign key (location_id) references location(location_id),
		   salary DECIMAL(10,2)
           );
drop table employees;

-- MySQL Assignment 2 – Querying Data 

--  DML insert 
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO location (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

INSERT INTO employees (employee_id, employee_name, gender, age, hiredate, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

-- 1. Distinct Values:  a query to retrieve distinct salaries from the Employees table

SELECT DISTINCT SALARY FROM EMPLOYEES;

-- 2. Alias (AS): Provide aliases for the "age" and "salary" columns as "Employee_Age" and "Employee_Salary", respectively.

 SELECT AGE AS Employee_Age, SALARY AS Employee_Salary FROM EMPLOYEES;
 
 -- 3. Where Clause & Operators: Retrieve employees with a salary greater than ₹50000 and hired before 2016-01-01. 
 -- Find the employee whose designation is missing and fill it with "Data Scientist". 
 
 SELECT * FROM EMPLOYEES WHERE SALARY >50000 AND HIREDATE < '2016-01-01';
 
# Sorting and Grouping Data: 
#1. ORDER BY:   Find employees sorted by department ID in ascending order and salary in descending order.

SELECT * FROM EMPLOYEES ORDER BY DEPARTMENT_ID ASC , SALARY DESC;

#2. LIMIT:   Display the first 5 employees hired in the year 2018. 

SELECT EMPLOYEE_NAME, HIREDATE FROM EMPLOYEES WHERE HIREDATE >= '2018-01-01' ORDER BY HIREDATE  LIMIT 5;

-- 3. Aggregate Functions:  Calculate the sum of all salaries in the Finance department. 
--  Find the minimum age among all employees. 

SELECT SUM(SALARY) AS SALARY_SUM_FINANCE FROM EMPLOYEES  WHERE DEPARTMENT_ID = 7;
SELECT min(AGE) AS MIN_AGE FROM EMPLOYEES;


-- 4. GROUP BY: 
--   List the maximum salary for each location. 

SELECT LOCATION_ID, MAX(SALARY) AS MAX_SALARY FROM EMPLOYEES GROUP BY LOCATION_ID;

--   Calculate the average salary for each designation containing the word 'Analyst'. 

SELECT DESIGNATION ,AVG(SALARY) AS AVG_SALARY 
FROM EMPLOYEES 
WHERE DESIGNATION
 LIKE '%Analyst'
 GROUP BY DESIGNATION;

-- 5. HAVING: 
--   Find departments with less than 3 employees. 

SELECT DEPARTMENT_ID,COUNT(EMPLOYEE_ID) AS EMP_COUNT 
FROM EMPLOYEES 
GROUP BY DEPARTMENT_ID 
HAVING EMP_COUNT<3;

 --  Find locations with female employees whose average age is below 30. 
 
 SELECT LOCATION_ID,AVG(AGE) AS AVG_AGE
 FROM EMPLOYEES 
 WHERE GENDER='F' 
 GROUP BY LOCATION_ID 
 HAVING AVG_AGE <30 ;
 
 -- Joins: 
-- 1. Inner Join: 
--   List employee names, their designations, and department names where employees are assigned to a department.
SELECT  E.EMPLOYEE_NAME,E.DESIGNATION,D.DEPARTMENT_NAME
FROM EMPLOYEES E
INNER JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID=D.DEPARTMENT_ID;

-- 2. Left Join: 
--  List all departments along with the total number of employees in each department, including departments with no employees.

SELECT  D.DEPARTMENT_ID,D.DEPARTMENT_NAME,COUNT(E.EMPLOYEE_ID)
FROM  DEPARTMENTS D 
LEFT JOIN EMPLOYEES E 
ON E.DEPARTMENT_ID=D.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_ID , D.DEPARTMENT_NAME;

-- 3. Right Join:   Display all locations along with the names of employees assigned to each location. 
-- If no employees are assigned to a location, display NULL for employee name.

SELECT  L.LOCATION_ID,L.LOCATION,E.EMPLOYEE_NAME
FROM EMPLOYEES E 
RIGHT JOIN LOCATION L 
ON E.LOCATION_ID=L.LOCATION_ID;
