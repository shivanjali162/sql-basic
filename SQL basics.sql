##  Q. 1   Create a New Database and  Table for Employees
#	 Task: Create a new database named company_db and Create a table named with the following
#	columns:
#Ans.    
    
create database company_db;

use company_db;

create table employees(employee_id int primary key,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
salary int,
hire_date date)
;



## Q2. Insert Data into Employees Table
# 		Task: Insert the following sample records into the employees table 
# Ans. 
insert into employees values
(101,'Amit','Sharma','HR',50000, '2020-01-15'),
(102,'Riya','Kapoor','Sales',75000, '2019-03-22'),
(103,'Raj','Mehta','IT', 90000, '2018-07-11'),
(104,'Neha','Verma','IT',85000, '2021-09-01'),
(105,'Arjun','Singh','Finance',60000, '2022-02-10')
;



##	Q3. Display All Employee Records Sorted by Salary (Lowest to Highest)
# Ans.
select * from employees
order by salary asc;



##    Q4. Show Employees Sorted by Department (A–Z) and Salary (High → Low)
# Ans.
select *
from employees
order by department asc, salary desc;



##	 Q5. List All Employees in the IT Department, Ordered by Hire Date (Newest First)
# Ans.
 select * from employees
where department = "IT"
order by hire_date DESC ;



## Q6. Create and Populate a Sales Table
# Ans.
create table Sales(sale_id int primary key,customer_name varchar(50),
amount int , sale_date date);

insert into Sales(sale_id,customer_name,amount,sale_date) values
(1,"Aditi",1500,'2024-08-01'),
(2,"Rohan", 1500, '2024-08-03'),
(3, "Aditi" , 3500 , '2024-09-05'),
(4, "Meena", 2700, '2024-09-25'),
(5, "Rohan", 4500, '2024-09-25');

select * from Sales;



##  Q7. Display All Sales Records Sorted by Amount (Highest → Lowest)
# Ans.
select * from sales
order by amount desc;



## Q8. Show All Sales Made by Customer “Aditi”
# Ans.
select * from Sales 
where customer_name = "Aditi";



## Q9. What is the Difference Between a Primary Key and a Foreign Key?
# Ans. Primary Key:

	#	Uniquely identifies each row in a table.

	#	Cannot have duplicate values.

	#	Cannot contain NULL values.

	#	Only one primary key per table (can be composite).

	#	Ensures entity integrity.

#	Foreign Key:

	#	Connects one table to another table.

	#	Can have duplicate values.

	#	Can contain NULL (unless restricted).

	#	A table can have multiple foreign keys.

	#	Ensures referential integrity.
    
    
    
## Q10. What Are Constraints in SQL and Why Are They Used?    
# Ans..   Constraints are rules applied to table columns to control what type of data can be stored in them.
# used for - To maintain data accuracy

#		     -  To ensure data consistency
#
#			-  To prevent duplicate or invalid values
#
#			-  To maintain relationships between tables

#			-  To protect overall data integrity

#		Common types of Constraints - Primary key , Foreign Key , Not null, Unique, Check, Default
