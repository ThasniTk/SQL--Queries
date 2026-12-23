# Create a database

create database school;

#use 
use school;

#create

create table students (
id int ,
name varchar(50),
age int,
city varchar(50),
marks float
);



# to get the output of the table created
select * 
from students;

# insert values into school
 
 insert into students ( name, age, city, marks) values 
 ('Amit', 20, 'Mumbai', 85),
 ('Priya', 22, 'Delhi', 90),
 ('Rahul', 21, 'Mumbai', 72),
 ('Sneha', 23, 'Delhi', 60),
 ('karan', 20, 'Chennai', 95),
 ('Meena', 22, 'Mumbai', 55),
 ('Rohit', 24, "Delhi", 40),
 ('Anjali', 21, 'Chennai', 88);
 
 select * 
 from students;
 
 # insert the id using auto increment
 ##
 alter table students modify id int 
 auto_increment primary key;
 
 # Selecting specific columns
 select name, marks
 from students;
 
 # select with column alias
 
 select name as Student_name,
 marks as Total_marks
 from students;
 
 # use Filter keywords:
 
 # Where - Fetching students record stays in Mumbai
 
 select *
 from students
 where city = 'Mumbai';
 
 # numeric condition - fetch the students records 
 # who have scored > 80.
 
 select *
 from students
 where marks > 80;
 
 # And (Multiple Condition) - 
 # students stays in delhi and age > 20
 
 select *
 from students
 where city = 'Delhi' and age > 20;
 
 # OR
 select *
 from students
 where city = 'Delhi' or age > 20;
 
 # Not
  select *
  from students
  where not city = "Delhi";
  
  # Between - marks between 60-90 - RANGE
   select *
   from students
   where marks between 60 and 90 ;
   
   # Multiple values - students stays in mumbai, delhi
   
   select *
   from students
   where city in ('Mumbai' , 'Delhi');

-------------------------------------------------------------------------

# Create the database
CREATE DATABASE company_db;
USE company_db;

-- Create employees table
CREATE TABLE employees (
    emp_id      INT PRIMARY KEY AUTO_INCREMENT,
    first_name  VARCHAR(50),
    last_name   VARCHAR(50),
    department  VARCHAR(50),
    job_title   VARCHAR(50),
    salary      DECIMAL(10, 2),
    hire_date   DATE,
    city        VARCHAR(50),
    is_active   BOOLEAN DEFAULT TRUE
);

-- Insert sample data
INSERT INTO employees (first_name, last_name, department, job_title, salary, hire_date, city, is_active) VALUES
('Alice',   'sharma',   'Engineering',  'Senior Developer',   95000, '2019-03-15', 'Mumbai',     TRUE),
('Bob',     'Mehta',    'Marketing',    'Marketing Manager',  72000, '2020-07-01', 'Delhi',      TRUE),
('Carol',   'Singh',    'Engineering',  'Junior Developer',   55000, '2022-01-10', 'Bangalore',  TRUE),
('David',   'Patel',    'HR',           'HR Manager',         68000, '2018-11-20', 'Mumbai',     TRUE),
('Eva',     'Nair',     'Engineering',  'Senior Developer',   95000, '2020-05-05', 'Chennai',    TRUE),
('Frank',   'Gupta',    'Marketing',    'Marketing Analyst',  48000, '2023-03-22', 'Delhi',      FALSE),
('Grace',   'Verma',    'Finance',      'Accountant',         62000, '2021-08-14', 'Pune',       TRUE),
('Henry',   'Joshi',    'Finance',      'Finance Manager',    85000, '2017-06-30', 'Mumbai',     TRUE),
('Isla',    'Rao',      'HR',           'HR Executive',       45000, '2023-01-15', 'Bangalore',  TRUE),
('Jack',    'Kumar',    'Engineering',  'Tech Lead',         110000, '2016-09-10', 'Hyderabad',  TRUE),
('Karen',   'Das',      'Marketing',    'Marketing Manager',  72000, '2019-12-01', 'Chennai',    FALSE),
('Leo',     'Bose',     'Engineering',  'Junior Developer',   55000, '2022-07-18', 'Pune',       TRUE),
('Mia',     'Pillai',   'Finance',      'Accountant',         62000, '2020-04-25', 'Delhi',      TRUE),
('Nathan',  'Iyer',     'Engineering',  'Senior Developer',   92000, '2018-02-28', 'Mumbai',     TRUE),
('Olivia',  'Reddy',    'HR',           'HR Manager',         68000, '2021-10-05', 'Hyderabad',  TRUE);

# Like Operator ( pattern matching )
# employee names whose names starts with A

select *
from employees
where first_name like "A%";

# employee name ends with a

select last_name
from employees
where last_name like "%a";

# fetch the managers from the database

select *
from employees
where job_title like "%manager%";

# is null - null handling
# fetch the employees where city is not null

select * from
employees 
where city is not null; # --- is null

# Unique / distinct

select distinct
department 
from employees;

# unique city
 select distinct
 city from employees;
 
 # unique job titles
 select distinct job_title from employees;
 
 # fetch unique department and city
 select distinct department ,city
 from employees;

# Aggregations
# count of departments
select count(distinct department) as total_departments
from employees;

# fetch the total salary from employees;

select sum(salary) as total_salary
from employees;


# sorting by salary

select first_name, salary
from employees
order by salary desc;

# ascending
select first_name, salary
from employees
order by salary;

# sorting + patter matching
# last name starts with alphabetical order

select first_name, last_name, department
from employees
order by last_name asc;

# sort by department first, then salary desc

select first_name, department, salary
from employees
order by department asc, salary desc;

# sort - employees sort by old to new ( oldest first)
select first_name, last_name, hire_date
from employees
order by hire_date ;

# Fetch the employee name with salary desc
select first_name , salary
from employees
order by salary desc
limit 5;

# limit 

select * from employees limit 5;

# get top 3 highest paid employee

select first_name, last_name, salary
from employees
order by salary desc
limit 3;

# get the most recently hired emplyee

select first_name, hire_date
from employees
order by hire_date desc
limit 1;

select * from employees
order by hire_date;

# top 5 lowest paid employee

select first_name, last_name, salary
from employees
order by salary asc
limit 5;

# Aggregations - 
# count , sum(), avg (), max (), min()

# total number of employees
select count(*) as total_employees
from employees; # count of all the rows

# count active employees
select count(*) as active_employee
from employees
where is_active = true ;

# Total salary expense = sum
# How much salary does the company pay overall !!

select sum(salary) as total_salary
from employees;

# Pull the highest salary of an employee 

select max(salary) as highest_salary
from employees;

# lowest salary - Min ()
# average salary avg ()

# Group BY
# syntax

#select columns, agg ()
#from table
#group by column!!

# 1. number of employees per department

select department , count(*) as no_emp_dept_wise
from employees
group by department;

# average salary per department

select department , avg(salary) as avg_salary
from employees
group by department;

# Highest salary / lowest salary per department

select department, max(salary) as high_salary  # lowest - min ()
from employees
group by department;

# total salary in each department

select department, sum(salary) as total_sal_dept
from employees
group by department;

# multiple columns in group by - department, city

select department, city, count(*) as employee_count
from employees
group by department, city;  
# grouping is done first on department then city

# filter function in group by - having!!!

#  pull the departments with more than 4 employees

select department, count(*) as total_emp
from employees
group by department
having total_emp > 4;

select department, count(*) as total_emp4
from employees
group by department
having total_emp4 > 4;

# pull the data of departments earns more than 
# avg salary of 70000

select department, avg(salary) as avg_sal
from employees
group by department
having avg_sal > 70000;

# where + group by

# pull the active employees in each department

select department, count(*) as active_emp
from employees
where is_active = true
group by department;

# where + group by + having

# pull the active employees data in each department 
# and it should be > 2

select department, count(*) as active_emp
from employees
where is_active = true
group by department
having active_emp > 2;

------------------------------------------------------

# advance having

# department where total salary > 200000

select department, sum(salary) as total_salary
from employees
group by department
having sum(salary) > 200000;

# first - grouping happens department wise -> sum of salary -> applying filter on grouped result.

# multiple aggregation logic

# department where avg salary > 70000 and 
# employee count > 2

select department , count(*) as total_emp, 
avg(salary) as avg_salary
from employees
group by department
having count(*) >2
and
avg(salary) > 70000;  # having can apply multiple conditions on multiple aggregation

# cities where total expense > 150000

select city, sum(salary)
from employees
group by city
having sum(salary) > 150000;

# department having more than 1 job title

select department , count(distinct job_title) as unique_roles
from employees
group by department
having unique_roles >1;

# Business case study - HR data analyst, 
# management wants insights

# find active employees hired after 2020 department wise... 

select department , count(*) as active_emp
from employees
where
is_active = true
and
hire_date > '2020-01-01'
group by department;

# find active employees hired after 2020 -- 
# department wise with active_emp > 1

select department, count(*) as active_emp
from employees
where
is_active = true
and hire_date > '2020-01-01'
group by department
having active_emp > 1;

# which department has average salary between 60000 & 90000 

select department, avg(salary) as avg_salary
from employees
group by department
having avg(salary) 
between
60000 and 90000;

# Joins

create database Join_1;

use Join_1;

create table employees (
    emp_id int,
    emp_name varchar(50),
    dept_id int,
    salary int
);

create table departments (
    dept_id int,
    dept_name varchar(50)
);

insert into employees values
(1, 'Amit', 101, 50000),
(2, 'Priya', 102, 60000),
(3, 'Rahul', 101, 55000),
(4, 'Sneha', 103, 40000),
(5, 'Karan', NULL, 45000);

insert into departments values
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing');

# types of joins we have :

# inner join - ouput we will get is = matching records 

# pull emp_names and dept_name where both tables have 
# matching dept_id
#
select e.emp_name, d.dept_name
from employees e
inner join departments d
on e.dept_id = d.dept_id ;

# Left Join

# all employees data and matching department name

select e.emp_name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id;

# all dept_names and the employees working in those dept

select e.emp_name, d.dept_name
from employees e
right join departments d
on e.dept_id = d.dept_id;

# union

select e.emp_name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id

union

select e.emp_name, d.dept_name
from employees e
right join departments d
on e.dept_id = d.dept_id;






# join + where

# emp_name who are working in IT dept

# inner join + where

select e.emp_name, d.dept_name
from employees e
 join departments d
on e.dept_id = d.dept_id
where d.dept_name = "MARKETING";

# Join + group by

# department name with employee count

select d.dept_name, count(e.emp_id) as total_emp
from employees e 
right join departments d
on 
e.dept_id = d.dept_id
group by d.dept_name;

# join + aggregations + group by  

# find the average salary in each dept

select d.dept_name, avg(salary) as avg_salary
from employees e
join departments d 
on e.dept_id = e.dept_id
group by d.dept_name;

# join + aggregations + group by + having 

# department have > 1 employee . 

select d.dept_name, count(e.emp_id) as total_emp
from employees e 
join departments d 
on e.dept_id = d.dept_id
group by d.dept_name
having total_emp > 1;
self join
 
create database selfjoin;
 
use selfjoin;
 
create table employees (
    emp_id int,
    emp_name varchar(50),
    manager_id int,
    salary int
);
 
insert into employees values
(1, 'Amit', NULL, 90000),
(2, 'Priya', 1, 60000),
(3, 'Rahul', 1, 55000),
(4, 'Sneha', 2, 40000),
(5, 'Karan', 2, 45000),
(6, 'Arjun', 3, 50000);
 
select * from employees;
 
# join the table with itself - using left join
 
# employee name with manager name
 
# self join
 
create database selfjoin;
 
use selfjoin;
 
create table employees (

    emp_id int,

    emp_name varchar(50),

    manager_id int,

    salary int

);
 
insert into employees values

(1, 'Amit', NULL, 90000),

(2, 'Priya', 1, 60000),

(3, 'Rahul', 1, 55000),

(4, 'Sneha', 2, 40000),

(5, 'Karan', 2, 45000),

(6, 'Arjun', 3, 50000);
 
select * from employees;
 
# join the table with itself - using left join
 
# self join

create database selfjoin;

use selfjoin;

create table employees (
    emp_id int,
    emp_name varchar(50),
    manager_id int,
    salary int
);

insert into employees values
(1, 'Amit', NULL, 90000),
(2, 'Priya', 1, 60000),
(3, 'Rahul', 1, 55000),
(4, 'Sneha', 2, 40000),
(5, 'Karan', 2, 45000),
(6, 'Arjun', 3, 50000);

select * from employees;

# join the table with itself - using left join

# employee name with manager name

select e.emp_name as employee, m.emp_name as manager
from employees e 
left join employees m 
on
e.manager_id = m.emp_id;

# only employees who have manager
select e.emp_name as employee, m.emp_name as manager
from employees e 
inner join employees m 
on
e.manager_id = m.emp_id;

#Manager with highest team size - 
use selfjoin;

select m.emp_name as manager , count(e.emp_id) as team_size 
from employees e 
inner join employees m  on e.manager_id = m.emp_id 
group by m.emp_name
order by team_size desc limit 1;

# cross join 
create database crossjoin;

use crossjoin;

create table employees (
    emp_id int,
    emp_name varchar(50)
);

insert into employees values
(1, 'Amit'),
(2, 'Priya'),
(3, 'Rahul');

create table departments (
    dept_id int,
    dept_name varchar(50)
);

insert into departments values
(101, 'HR'),
(102, 'IT');

select e.emp_name , d.dept_name
from employees e 
cross join departments d;


# Sub query - slow downs the extraction process .
# write a query inside a query - we are using subquery - 1st query - outer query , inside query - inner query

create database company_subquery;
use company_subquery;

create table departments (
    dept_id int,
    dept_name varchar(50)
);

create table employees (
    emp_id int,
    emp_name varchar(50),
    dept_id int,
    salary int
);

insert into employees values
(1, 'Amit', 101, 50000),
(2, 'Priya', 102, 60000),
(3, 'Rahul', 101, 55000),
(4, 'Sneha', 103, 40000),
(5, 'Karan', 102, 45000),
(6, 'Arjun', 103, 70000),
(7, 'Neha', NULL, 48000);

select * from employees;
insert into departments values
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing');

# find employees earning more than avg salary 
select e.emp_name , e.salary 
from employees e 
join
( select avg(salary) as avg_sal
from employees
) a
on e.salary > a.avg_sal;



select emp_name , salary
from employees
where salary >
( select avg(salary) from employees);

# find the highest paid employee using sub query
select emp_name, salary 
from employees 
where salary = (select max(salary)
from employees);

# find the employee who is in it dept
select emp_name from employees
where dept_id in 
( select dept_id from departments 
where dept_name = "IT");

# find the employees who is not in HR dept
select emp_name 
from employees 
where dept_id not in 
(
select dept_id from departments 
where dept_name = 'HR'
);

# employees earning more than any HR employee
select emp_name, salary 
from employees 
where salary> any 
( select salary 
from employees 
where dept_id = 101);

# Windows function - 
use join_1;

# syntax - function_name() over (partition by column order by column)

# row number()
select emp_name , salary,
row_number() over (order by salary desc ) as row_num
from employees;

# rank()
select emp_name , salary,
rank() over ( order by salary desc) as rank_1
from employees;

# if 2 employees has same salary - 1 , 2 , 2 , 4

# dense rank () - no gaps - 1 , 2 , 2 , 3, 4
select emp_name, salary,
dense_rank() over(order by salary desc) as dense_r
from employees;

# partition by
# rank employees based on salary for each department

select emp_name , dept_id , salary , 
rank() over (partition by dept_id order by salary desc ) as dept_rank
from employees;

# total salary per department   - dept_id
select emp_name,dept_id,salary,sum(salary) over(partition by dept_id) as total_salary_per_dpt
from employees;

# running total
select emp_name , salary ,
sum(salary) over ( order by emp_id)  as run_total
from employees;

# lag - previous record
select emp_name, salary,
lag(salary) over (order by emp_id) as lg
from employees;

# lead - next record details
select emp_name,salary, 
lead(salary) over(order by emp_id) as next_record
from employees;

# advance window function
# find the highest salary employee using wf + subquery
select * 
from 
(select emp_name,salary,
rank() over (order by salary desc) as highest_salary
from employees ) m
where highest_salary  = 1;


# employees record with salary > 50k using wf
select *
from (
select emp_name,salary,
rank() over (order by salary desc) as salary_rank
from employees
) as ranked_emp
where salary>50000;

select emp_name,salary,
rank() over (order by salary desc) as salary_rank
from employees
where salary>50000;

# rank the dept wise based on the aavg salary
select dept_id , avg(salary) as avg_salary ,
rank() over (order by avg_salary desc) as dept_ranking
from employees
group by dept_id;

# using wf + sub query
select dept_id , avg_sal,
rank() over (order by avg_sal desc) as dept_rnk
from 
(select dept_id , avg(salary) as avg_sal
from employees
group by dept_id) t;

#department with avg_sal > 50K and rank them all
select dept_id, avg_sal,
rank() over (order by avg_sal desc) as dpt_rnk
from (
select dept_id,avg(salary) as avg_sal
from employees 
group by dept_id 
having avg_sal >50000) t;

# last wf - with multiple keywords
use join_1;

# rank employees in IT department based on salary - WF -??
# - logic - rank(), order by, where dept_name=it
select e.emp_id,e.emp_name,e.dept_id,e.salary,
rank() over(order by e.salary desc) as salary_rank
from employees e
inner join departments d 
on e.dept_id = d.dept_id
where d.dept_name ='IT';

# top departments based on total salary  - > 100000 - rank  - subquery - (dept_id - dept_name)
select dept_id,total_salary,
rank() over(order by total_salary desc)as department_rank
from 
(select dept_id,sum(salary) as total_salary
from employees 
group by dept_id
having total_salary >100000
) as department_summary ;

# top 2 employees per dept by salary
select * from
(select e.emp_name, d.dept_name , e.salary, 
rank() over(partition by e.dept_id order by e.salary desc)as rnk
from employees e
join departments d
on e.dept_id = d.dept_id ) as t
where rnk <= 2;

# view 
create database view1;

use view1;

create table employees (
emp_id int,
emp_name varchar(50),
department varchar(50),
job_role varchar(50),
salary int,
experience int,
city varchar(50),
joining_year int );
INSERT INTO employees VALUES
(1, 'Amit', 'IT', 'Developer', 60000, 3, 'Delhi', 2021),
(2, 'Riya', 'HR', 'Recruiter', 45000, 2, 'Mumbai', 2022),
(3, 'Karan', 'Finance', 'Analyst', 70000, 5, 'Bangalore', 2019),
(4, 'Neha', 'IT', 'Manager', 80000, 6, 'Delhi', 2018),
(5, 'Arjun', 'Sales', 'Executive', 40000, 1, 'Chennai', 2023),
(6, 'Sneha', 'Finance', 'Manager', 90000, 8, 'Mumbai', 2017),
(7, 'Rohit', 'HR', 'Manager', 50000, 4, 'Delhi', 2020),
(8, 'Pooja', 'Sales', 'Executive', 55000, 3, 'Bangalore', 2021),
(9, 'Vikas', 'IT', 'Developer', 75000, 5, 'Chennai', 2019),
(10, 'Anjali', 'Finance', 'Analyst', 65000, 4, 'Delhi', 2020),
(11, 'Manish', 'IT', 'Tester', 50000, 2, 'Mumbai', 2022),
(12, 'Kriti', 'Sales', 'Manager', 85000, 7, 'Bangalore', 2018),
(13, 'Sahil', 'HR', 'Executive', 42000, 1, 'Chennai', 2023),
(14, 'Meena', 'Finance', 'Analyst', 72000, 6, 'Delhi', 2019),
(15, 'Deepak', 'IT', 'Developer', 68000, 4, 'Mumbai', 2020);

# view - virtual table where it doesn't store data it just stores the query - reuse the view 

# create a view - i want to see all the employees working in it dept
create view it_employees
as 
select * 
from employees
where department = "IT";

select * from it_employees;

# bonus view for employees - 10%
create view employees_bonus1 
as select emp_name,salary,
salary + (salary * 0.10) as bonus
from employees ;
select * from employees_bonus1;

# dept avg salary view - 
create view avg_salary 
as select department, avg(salary) as average_salary
from employees 
group by department ;

# case statements - 

# if - else 
# salary > 70000 - high , if salary < 70000 then it should be low

select emp_name , salary,
case
when salary > 70000 then "High"
else "Low"
end as salary_level
from employees;

# multiple conditions - salary >= 70k - high , 60-69 - medium , below 60 - low
select emp_name, salary,
case 
when salary >= 70000 then 'High'
when salary between 60000 and 69000 then 'Medium'
else 'Low'
end as salary_level
from employees;

# emp and the dept - in a specific order - 1st - IT , 2nd - HR , 3rd - Finance , 4th - Sales
select emp_name , department
from employees
order by 
case
when department = "IT" then 1
when department = "HR" then 2
when department = 'Finance' then 3
else 4
end;

# count highest paid employee - >70k in each department
select department, 
sum(
case
when salary > 70000 then 1
else 0
end) as high_paid_emp_count
from employees
group by department;

# CTE - common table expression - 

# basic syntax - 
with emp_cte as
( select * from employees)
select * from emp_cte;

# filter - cte - emp earning > 70k - 
with emp_cte as
(select * from employees
where salary >70000
)
select *from emp_cte;

# dept wise avg salary - using cte
with dept_cte as 
( select department, avg(salary) as average_salary
from employees
group by department
)
select * from dept_cte;

# find each employees salary and compare it with their department's avg salary
with dept_avg as
( select department , avg(salary) as avg_sal
from employees
group by department)
select e.emp_name, e.salary , d.avg_sal
from employees e
join dept_avg d
on
e.department = d.department;

# Setup - 
set sql_safe_updates = 0;

drop database if exists sql_practice;
create database sql_practice;
use sql_practice;

CREATE TABLE employees (
    emp_id  INT,
    name    VARCHAR(50),
    dept    VARCHAR(20),
    salary  INT
);

INSERT INTO employees VALUES
(1, 'Meera', 'HR',    45000),
(2, 'Arjun', 'IT',    70000),
(3, 'Kavya', 'IT',    65000),
(4, 'Rahul', 'Sales', 40000),
(5, 'Divya', 'Sales', 42000);

-- Table 2: bank accounts (used for transactions)
CREATE TABLE accounts (
    acc_id   INT PRIMARY KEY,
    name     VARCHAR(50),
    balance  INT
);

INSERT INTO accounts VALUES
(101, 'Aarav', 10000),
(102, 'Meera',  5000);

SELECT * FROM employees;
SELECT * FROM accounts;

# change the structure of a table - add a new column , renaming an existing column , changing the d type of a column

describe accounts;
# add a column -
alter table employees add email varchar(100);

# change the column dtype -
alter table employees 
modify  name varchar(100);

# rename the column - 
alter table employees 
rename column dept to department;

# # delete a column
alter table employees 
drop column email;

# rename the table - 
alter table employees rename to staff;

# Constraints - rules on a column -
# not null - must have a values
# primary key - unique and never empty
# unique - no duplicates allowed
# check - value must pass a condition
# default - value is empty then by default a value will be used

# not null - 
alter table staff modify name varchar(100) not null ;

# check - salary > 0
alter table staff add constraint chk_salary check (salary > 0);

# delete vs truncate vs drop - 
# delete  - removes the rows you choose - where 
# truncate - removes all rows - keeps the empty table
# drop - removes the whole table  - with stucture - cannot be undone.

create table emp_copy as select * from staff;
select * from emp_copy;

truncate table emp_copy;

delete from emp_copy where department = "Sales";

drop table emp_copy;

# Stored Procedures - 
# SP - with no input :

DELIMITER $$
CREATE PROCEDURE show_emp()
begin 
select * from staff;
end $$
delimiter ;

call show_emp();

# SP - with an input
delimiter $$
create procedure employees_by_dept( in p_dept varchar(20))
begin
select name  , salary
from staff
where department = p_dept;
end $$
delimiter ;

call employees_by_dept("Sales");

-- create a github repo - what is a github ...why do we use github?? how we cna push our code to github?