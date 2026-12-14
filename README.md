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
