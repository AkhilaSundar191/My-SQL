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
