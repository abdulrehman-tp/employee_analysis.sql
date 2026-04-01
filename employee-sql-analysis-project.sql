use basic_project;

create table emp_data(
emp_id int primary key,
emp_name varchar(100),
department varchar(50),
salary int,
hire_date date,
city varchar(50)
);
insert into emp_data (emp_id, emp_name, department, salary, hire_date, city) values
(1,'Ali','IT',60000,'2022-01-10','New York'),
(2,'Sara','HR',45000,'2021-03-15','London'),
(3,'John','IT',70000,'2020-07-20','New York'),
(4,'Ayesha','Finance',65000,'2019-11-05','Toronto'),
(5,'David','IT',72000,'2023-02-01','London'),
(6,'Fatima','HR',48000,'2021-08-12','New York'),
(7,'Ahmed','Finance',55000,'2020-05-30','London'),
(8,'Zara','IT',68000,'2022-09-18','Toronto'),
(9,'Usman','Marketing',50000,'2021-12-25','New York'),
(10,'Noah','Marketing',52000,'2020-04-14','London');

select * from emp_data;

-- Continue Project Questions

-- Basic
-- 1. Show all employees
select * from emp_data;

-- 2. Count total employees
select count(*) as total_employees from emp_data;

-- 3. Show unique departments
select distinct(department) from emp_data;

-- Medium Questions
-- 1. Employees working in IT department
select * from emp_data
 where department = "IT";

-- 2. Employees with salary greater than 60000
select * from emp_data 
where salary > 60000;

-- 3. Employees from New york
select * from emp_data 
where city = "New York";

-- 4. Count employees in each department
select department, count(*) as total_emp_each_department from emp_data
group by department
order by  total_emp_each_department desc;

-- Analyst Level Questions -

-- 1. Average salary by department
select department, avg(salary) as avg_salary_for_each_department from emp_data
group by department
order by avg_salary_for_each_department desc;

-- 2. Department with highest average salary
select department, avg(salary) as highest_avg_salary from emp_data
group by department
order by highest_avg_salary desc limit 1;

-- 4. City with most employees
select city, count(emp_id) as total_emp_each_city from emp_data
group by city
order by total_emp_each_city desc limit 1;


