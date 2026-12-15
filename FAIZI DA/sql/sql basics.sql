CREATE DATABASE company_db;
USE company_db;
#Step 2: Create the departments table
CREATE TABLE departments (
 department_id INT PRIMARY KEY,
 department_name VARCHAR(50) NOT NULL,
 location VARCHAR(50)
);
#Step 3: Create the employees table
CREATE TABLE employees (
 employee_id INT PRIMARY KEY,
 first_name VARCHAR(50),
 last_name VARCHAR(50),
 email VARCHAR(100),
 hire_date DATE,
 salary DECIMAL(10,2),
 department_id INT,
 manager_id INT,
 FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
#Step 4: Create the sales table
CREATE TABLE sales (
 sale_id INT PRIMARY KEY,
 employee_id INT,
 sale_date DATE,
 product_name VARCHAR(50),
 amount DECIMAL(10,2),
 FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
 );
 #Step 5: Insert sample data
 INSERT INTO departments VALUES
(1, 'Sales', 'Bengaluru'),
(2, 'Marketing', 'Mumbai'),
(3, 'IT', 'Hyderabad'),
(4, 'HR', 'Chennai');
INSERT INTO employees VALUES
(101, 'Anil', 'Kumar', 'anil.kumar@corp.com', '2019-03-14', 55000, 1, NULL),
(102, 'Divya', 'Rao', 'divya.rao@corp.com', '2020-07-01', 55000, 1, 101),
(103, 'Rahul', 'Shah', 'rahul.shah@corp.com', '2018-01-22', 62000, 2, NULL),
(104, 'Meera', 'Nair', 'meera.nair@corp.com', '2021-11-05', 45000, 2, 103),
(105, 'Sanjay', 'Verma', 'sanjay.verma@corp.com', '2022-05-19', 51000, 3, NULL),
(106, 'Priya', 'Iyer', NULL, '2023-02-10', 47000, 3, 105),
(107, 'Arun', 'Das', 'arun.das@corp.com', '2024-01-15', 40000, 1, NULL);
INSERT INTO sales VALUES
(1001, 101, '2024-01-05', 'Laptop', 75000.00),
(1002, 102, '2024-01-08', 'Mouse', 500.00),
(1003, 103, '2024-01-10', 'Tablet', 32000.00),
(1004, 104, '2024-01-12', 'Monitor', 12000.00),
(1005, 101, '2024-02-01', 'Laptop', 78000.00),
(1006, 105, '2024-02-03', 'Keyboard', 250000.00),
(1007, 106, '2024-02-14', 'Monitor', 11500.00),
(1008, 102, '2024-03-01', 'Laptop', 76000.00);
#2.1 SELECT - retrieving columns
-- All columns
SELECT * FROM employees;
-- Specific columns
SELECT first_name, last_name, salary
FROM employees;
#2.2 WHERE - filtering rows
-- Employees earning more than 50000
SELECT first_name, last_name, salary
FROM employees
WHERE salary > 50000;
-- Employees in department 1, hired after 2019
SELECT * FROM employees
WHERE department_id = 1
 AND hire_date > '2019-12-31';
 -- Pattern match: names starting with 'A'
SELECT first_name FROM employees
WHERE first_name LIKE 'A%';
-- Pattern match: names stopping with 'A'
SELECT first_name FROM employees
WHERE first_name LIKE '%A';
-- Pattern match: names containing 'A'
SELECT first_name FROM employees
WHERE first_name LIKE '%A%';
-- Multiple allowed values
SELECT * FROM sales
WHERE product_name IN ('Laptop', 'Tablet');
#2.3 ORDER BY - sorting results
-- Highest paid employees first
SELECT first_name, last_name, salary
FROM employees
ORDER BY salary DESC;
-- Sort by department, then salary within department
SELECT department_id, first_name, salary
FROM employees
ORDER BY department_id ASC, salary DESC;
#3.1 GROUP BY - aggregating rows
-- Total salary cost and headcount per department
SELECT department_id,
 COUNT(*) AS employee_count,
 SUM(salary) AS total_salary,
 AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;
-- Total sales amount per product
SELECT product_name, SUM(amount) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC;
#3.2 HAVING - filtering aggregated groups
-- Departments whose average salary exceeds 48000
SELECT department_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 48000;
-- Products with total revenue above 20000
SELECT product_name, SUM(amount) AS total_revenue
FROM sales
GROUP BY product_name
HAVING SUM(amount) > 20000;
#4.1 INNER JOIN
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
INNER JOIN departments d
 ON e.department_id = d.department_id;
 #4.2 LEFT JOIN
-- All employees, with their sale details if a sale exists.
SELECT e.first_name, e.last_name, s.sale_id
FROM employees e
LEFT JOIN sales s
 ON e.employee_id = s.employee_id;
 -- Find employees with no recorded sales at all
SELECT e.employee_id, e.first_name,e.last_name
FROM employees e
LEFT JOIN sales s
 ON e.employee_id = s.employee_id
WHERE s.sale_id IS NULL;

# all departments, even ones with no employee yet
select e.first_name,d.department_name
from employees e
right join departments d
   on e.department_id=d.department_id;
#full (outer) join
select e.first_name, e.last_name,e.hire_date, d.department_name,d.department_id,d.location
from employees e
left join departments d on e.department_id=d.department_id
union
select e.first_name,e.last_name,e.hire_date,d.department_name,d.department_id,d.location
from employees e
right join departments d on e. department_id = d.department_id;
#scalar subquery
#show each employees salary next to the company wide avg
select first_name,salary,
		(select avg(salary) from employees) as company_avg_salary
from employees;
#subquery in where
#employees who earn more than avg salary
select first_name,last_name,salary
from employees
where salary > (select avg(salary) from employees);
#employees who have made atleast one sale
select first_name,last_name
from employees
where employee_id in (select distinct employee_id from sales);
#correlated subquery 
#employees earning more than the average salary in their own department
select e1.first_name,e1.department_id,e1.salary
from employees e1
where e1.salary > (
	select avg(e2.salary)
	from employees e2
	where e2.department_id = e1.department_id
);
    select dept_totals.department_id,dept_totals.total_revenue
from(
    select e.department_id,sum(s.amount) as total_revenue
    from employees e
    join sales s on e.employee_id=s.employee_id
    group by e.department_id
) as dept_totals
order by dept_totals.total_revenue desc;
#module 6
# over() and partition by
select employee_id,sale_date,amount,
sum(amount) over (
partition by employee_id
order by sale_date
) as running_total
from sales;
#row number
select employee_id,sale_date,amount,
row_number() over(
partition by employee_id
order by sale_date
) as sale_sequences
from sales;
#rank and dense rank
select first_name,salary,
rank() over (order by salary desc) as salary_rank,
dense_rank() over (order by salary desc) as salary_dense_rank
from employees;
select employee_id,sale_date,amount,
lag(amount,1) over(
partition by employee_id order by sale_date
) as previous_sale_amount,
lead(amount,1)over(
partition by employee_id order by sale_date
) as next_sale_amount
from sales;
select employee_id,
concat(first_name,' ',last_name) as employee_name,
salary,
ntile(4) over (order by salary desc) as salary_group
from employees;
#case when,coalese,date functions
select first_name,salary,
case
when salary >=60000 then 'high'
when salary >=48000 then 'medium'
else 'entry'
end as salary_band
from employees;
#coalesce-handling null
select first_name,
coalesce(email,'no email') as contact_email
from employees;
select first_name,
coalesce(manager_id,0) as manager_or_zero
from employees;
#7.3 Date Functions: DATEDIFF and DATEADD
select first_name,hire_date,
datediff(curdate(),hire_date) as days_employed
from employees;
select first_name,hire_date,
date_add(hire_date,interval 90 day) as probation_end_date
from employees;

