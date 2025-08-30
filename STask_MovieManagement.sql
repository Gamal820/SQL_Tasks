create database  MovieManagement
go
use  MovieManagement
go

 
CREATE TABLE actor (
    act_id INT PRIMARY KEY,
    act_fname CHAR(20),
    act_lname CHAR(20),
    act_gender CHAR(1)
)

 
CREATE TABLE director (
    dir_id INT PRIMARY KEY,
    dir_fname CHAR(20),
    dir_lname CHAR(20)
)

 
CREATE TABLE reviewer (
    rev_id INT PRIMARY KEY,
    rev_name CHAR(30)
)

 
CREATE TABLE genres (
    gen_id INT PRIMARY KEY,
    gen_title CHAR(20)
)

 
CREATE TABLE movie (
    mov_id INT PRIMARY KEY,
    mov_title CHAR(50),
    mov_year INT,
    mov_time INT,
    mov_lang CHAR(50),
    mov_dt_rel DATE,
    mov_rel_country CHAR(5)
)

 
CREATE TABLE movie_cast (
    act_id INT,
    mov_id INT,
    role CHAR(30),
    PRIMARY KEY (act_id, mov_id),
    FOREIGN KEY (act_id) REFERENCES actor(act_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id)
)

 CREATE TABLE movie_direction (
    dir_id INT,
    mov_id INT,
    PRIMARY KEY (dir_id, mov_id),
    FOREIGN KEY (dir_id) REFERENCES director(dir_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id)
)

 
CREATE TABLE movie_genres (
    mov_id INT,
    gen_id INT,
    PRIMARY KEY (mov_id, gen_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id),
    FOREIGN KEY (gen_id) REFERENCES genres(gen_id)
)

 CREATE TABLE rating (
    mov_id INT,
    rev_id INT,
    rev_stars INT,
    num_o_ratings INT,
    PRIMARY KEY (mov_id, rev_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id),
    FOREIGN KEY (rev_id) REFERENCES reviewer(rev_id)
)

--1. Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
create table  Employees(
id int not null,
Name varchar(30),
salary decimal (5,2)
)

--2. Add a new column named "Department" to the "Employees" table with data type varchar(50).

ALTER TABLE Employees 
ADD Department varchar(50)

--3. Remove the "Salary" column from the "Employees" table.
ALTER TABLE  Employees
DROP COLUMN salary 

-- 4. Rename the "Department" column in the "Employees" table to "DeptName".
EXEC sp_rename 'Employees.Department', 'DeptName', 'COLUMN'

--5. Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
create table Projects  (
 ProjectID int,
 ProjectName  varchar(50)
)
--6.Add a primary key constraint to the "Employees" table for the "ID" column.
 ALTER TABLE Employees
ALTER COLUMN id INT NOT NULL

ALTER TABLE Employees
ADD CONSTRAINT PK_Employees_ID PRIMARY KEY (id)

--7. Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE Employees
ADD CONSTRAINT UNIQUE_Name UNIQUE (Name)

/*8. Create a table named "Customers" with columns for CustomerID (integer), 
FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
*/
create table Customers(  
 CustomerID int ,
 FirstName  varchar(30),
  LastName varchar(30),
  Email varchar (50),
   Status varchar (20) 
 )

 --9. Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.

 ALTER TABLE Customers
ADD CONSTRAINT  UNIQUE_First_Last UNIQUE (FirstName, LastName)

/* 10. Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer),
OrderDate (datetime), and TotalAmount (decimal).*/

create table Orders  (
 OrderID int  ,
 CustomerID  int  ,
OrderDate datetime2,
 TotalAmount decimal (7,2)
)

--11. Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.

ALTER TABLE Orders
ADD CONSTRAINT  CHECK_TotalAmount 
CHECK (TotalAmount > 0)

--12. Create a schema named "Sales" and move the "Orders" table into this schema.
 Go
CREATE SCHEMA Sales
GO
ALTER SCHEMA Sales TRANSFER dbo.Orders
GO
--13. Rename the "Orders" table to "SalesOrders."
 EXEC sp_rename 'Sales.Orders', 'SalesOrders'





















