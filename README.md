# My-SQL
Assignments
# SQL Assignment 1 – DDL Commands and Constraints

##  Overview
This assignment demonstrates the practical implementation of Data Definition Language (DDL) commands and constraints using MySQL. The assignment is divided into two major sections: DDL Commands and Constraints.

**Database Name:** Employee  
**Tool Used:** MySQL Workbench  
**Language:** SQL

---

# Part 1: DDL Commands

## Q1. Table Creation (CREATE)

### Step 1: Create the Employee Database
- Created a database named `Employee`.
- Selected the database using the `USE` command.

### Step 2: Create the Departments Table
Created a table named `Departments` with the following columns:
- `department_id` – INT
- `department_name` – VARCHAR(100)

### Step 3: Create the Location Table
Created a table named `Location` with:
- `location_id` – INT
- `location` – VARCHAR(30)

### Step 4: Create the Employees Table
Created the `Employees` table with the following columns:
- employee_id
- employee_name
- gender
- age
- hiredate
- designation
- department_id
- location_id
- salary

Used appropriate data types such as INT, VARCHAR, ENUM, DATE, and DECIMAL.

Executed SELECT statements to view the created tables.

## Q2. Table Alteration (ALTER)

Performed the following modifications to the Employees table:

1. **Add Email Column:** Added an `email` column with the VARCHAR(200) data type.
2. **Modify Designation:** Increased the designation column size from VARCHAR(100) to VARCHAR(255).
3. **Drop Age Column:** Removed the `age` column from the Employees table.
4. **Rename Hire Date:** Renamed the `hiredate` column to `date_of_joining`.

## Q3. Table Renaming (RENAME)

Performed table renaming operations:

1. Renamed `Departments` to `Departments_Info`.
2. Renamed `Location` to `Locations`.

Used the `SHOW TABLES` command to verify the renamed tables.

## Q4. Table Truncation (TRUNCATE)

- Used the `TRUNCATE TABLE` command to remove all records from the Employees table.
- Verified the result using the SELECT statement.
- The table structure remained unchanged after truncation.

## Q5. Database and Table Dropping (DROP)

Performed deletion operations:

1. Dropped the Employees table using `DROP TABLE`.
2. Dropped the entire Employee database using `DROP DATABASE`.

This completed the DDL operations section.

---

# Part 2: SQL Constraints

## Step 1: Database Recreation

- Recreated the Employee database after dropping it.
- Selected the database using the `USE` command.

## Step 2: Departments Table with Constraints

Created the Departments table with the following constraints:

- `PRIMARY KEY` on department_id to uniquely identify each department.
- `NOT NULL` on department_name to prevent missing department names.
- `UNIQUE` on department_name to prevent duplicate department names.

## Step 3: Location Table with Constraints

Created the Location table with:

- `PRIMARY KEY` on location_id.
- `AUTO_INCREMENT` to generate sequential location IDs automatically.
- `NOT NULL` on location to prevent missing location values.
- `UNIQUE` on location to prevent duplicate locations.

## Step 4: Employees Table with Constraints

Created the Employees table with the following constraints:

1. **PRIMARY KEY:** Ensures each employee has a unique employee_id.
2. **NOT NULL:** Ensures employee_name is always provided.
3. **ENUM:** Restricts gender values to only 'M' or 'F'.
4. **CHECK:** Ensures employee age is 18 or above.
5. **DEFAULT:** Automatically assigns the current date to hiredate when no date is specified.
6. **FOREIGN KEY:** Establishes a relationship between Employees and Departments through department_id.
7. **FOREIGN KEY:** Establishes a relationship between Employees and Location through location_id.

---

# SQL Concepts Learned

Through this assignment, I practised:

- Database creation and deletion.
- Table creation and modification.
- Adding, modifying, renaming, and dropping columns.
- Renaming tables.
- Truncating tables.
- Implementing PRIMARY KEY and FOREIGN KEY constraints.
- Using UNIQUE and NOT NULL constraints.
- Applying CHECK and DEFAULT constraints.
- Using ENUM and AUTO_INCREMENT.
- Understanding referential integrity.

# Conclusion

This assignment provided practical exposure to MySQL DDL commands and database constraints. By following the complete sequence of creating, modifying, renaming, truncating, dropping, and recreating database objects, I gained a better understanding of database structure management and data integrity.


# SQL Assignment 2 – Data Manipulation, Sorting, Grouping and Joins

## 1. Assignment Overview

This assignment focuses on practising SQL queries using MySQL Workbench. It continues from Assignment 1, where the database and tables were created with appropriate constraints.

The objective is to retrieve, filter, sort, group and analyse employee records using SQL commands. It also focuses on understanding relationships between tables through different types of JOIN operations.

## 2. Tools and Technologies Used

- Database: MySQL
- IDE: MySQL Workbench
- Query Language: SQL

## 3. Assignment Execution – Step by Step

### Step 1: Continue from Previous Assignment

- Continued using the database and tables created in Assignment 1.
- Used the existing Departments, Location and Employees tables.
- Retained the table structures and constraints created previously.

### Step 2: Insert Data into Tables (DML)

Used INSERT INTO statements to populate the three tables.

**Departments Table**
- Inserted 13 department records.
- Included departments such as Software Development, Marketing, Data Science, Finance, IT and Operations.

**Location Table**
- Inserted four location records:
  - Chennai
  - Bangalore
  - Hyderabad
  - Pune

**Employees Table**
- Inserted 30 employee records.
- Included employee ID, name, gender, age, hire date, designation, department ID, location ID and salary.
- Included a NULL value in the designation column to practise missing-value handling.

### Step 3: Retrieve Distinct Values

Used the DISTINCT keyword to retrieve unique salary values from the Employees table without displaying duplicates.

### Step 4: Apply Column Aliases

Used the AS keyword to provide alternative names for columns.

- AGE was renamed as Employee_Age.
- SALARY was renamed as Employee_Salary.

### Step 5: Apply WHERE Clause and Operators

- Retrieved employees earning more than ₹50,000 and hired before 1 January 2016.
- Identified records with missing designations using IS NULL.
- Prepared an UPDATE statement to replace the missing designation with 'Data Scientist'.

### Step 6: Sorting Using ORDER BY

Sorted employee records based on multiple conditions:

- Department ID in ascending order.
- Salary in descending order.

### Step 7: Apply LIMIT

Retrieved the first five employees hired during 2018 using date filtering, ORDER BY and LIMIT.

### Step 8: Perform Aggregate Functions

Practised aggregate functions to calculate employee statistics.

- SUM(): Calculated the total salary of employees in the Finance department.
- MIN(): Identified the minimum age among all employees.

### Step 9: Perform GROUP BY Operations

- Used MAX() to identify the maximum salary for each location.
- Used AVG() to calculate the average salary for each designation containing the word 'Analyst'.
- Grouped records based on location ID and designation.

### Step 10: Apply HAVING Clause

- Identified departments having fewer than three employees.
- Identified locations where female employees had an average age below 30.
- Used GROUP BY and HAVING to filter aggregated results.

### Step 11: Perform INNER JOIN

Combined the Employees and Departments tables.

Retrieved:
- Employee names.
- Employee designations.
- Corresponding department names.

Displayed employees with matching department records.

### Step 12: Perform LEFT JOIN

Combined the Departments and Employees tables.

- Retrieved all department names.
- Calculated the total number of employees in each department.
- Retained departments even when no employees were assigned.

### Step 13: Perform RIGHT JOIN

Combined the Employees and Location tables.

- Retrieved all location IDs and location names.
- Displayed employee names assigned to each location.
- Retained locations without employees, displaying NULL for employee names.

## 4. SQL Concepts Practised

| SQL Concept | Functions / Commands |
|---|---|
| Data Retrieval | SELECT |
| Unique Records | DISTINCT |
| Column Aliases | AS |
| Filtering | WHERE, AND, LIKE, IS NULL |
| Data Modification | UPDATE, SET |
| Sorting | ORDER BY, ASC, DESC |
| Limiting Records | LIMIT |
| Aggregate Functions | SUM(), MIN(), MAX(), AVG(), COUNT() |
| Grouping | GROUP BY, HAVING |
| Table Joins | INNER JOIN, LEFT JOIN, RIGHT JOIN |

## 5. Learning Outcomes

Through this assignment, I gained practical experience in:

- Inserting multiple records into relational database tables.
- Retrieving distinct values and applying column aliases.
- Filtering records using conditions and comparison operators.
- Identifying and updating missing values.
- Sorting records using multiple columns.
- Applying aggregate functions to calculate employee statistics.
- Grouping records and filtering grouped results.
- Understanding relationships between multiple tables.
- Retrieving matching and unmatched records using different JOIN operations.
- Understanding how NULL values are handled in SQL queries.

## 6. Conclusion

This assignment provided hands-on experience in SQL data manipulation, retrieval, sorting, grouping and joining operations using MySQL Workbench.

By working with the Departments, Location and Employees tables, I developed a better understanding of relational databases and learned how to retrieve meaningful information using SQL queries.

