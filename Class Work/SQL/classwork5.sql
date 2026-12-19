use work;
INSERT INTO Employee
(Emp_ID, First_Name, Last_Name, Gender, Department, Salary, Hire_Date, City)
VALUES
(111, 'Amrita', 'Sharma', 'Femaleale', 'HR', 50000.00, '2022-01-20', 'Delhi'),
(112, 'Piyush', 'Singh', 'Male', 'Finance', 60000.00, '2021-06-23', 'Kolkata');
select * from employee;

select Department, count(*) as "Total Employees" from employee group by Department;
select Department, avg(Salary) as "Average Salary" from employee group by Department;
select Department, Gender, avg(Salary) as "Average Salary" from employee group by Department, Gender;
select Department, count(*) as "Total Employees" from employee group by Department having count(*) > 2;
select Department, avg(Salary) as "Average_Salary" from employee group by Department having Average_Salary > 50000;
select City, count(*) as "Total Employee" from employee group by City having count(*) >= 3;
select Department, count(*) as "Total_Employee", avg(Salary) as "Average_Salary" from employee group by Department having Total_Employee > 1 and Average_Salary >50000;
select year(Hire_Date) as Hire_Year, count(*) as "Total_Employee" from employee group by Hire_Year having Total_Employee > 2;
select distinct department from employee;
select count(distinct(Department)) as "Unique Departments" from employee;
select department, avg(salary) as Avg_Sal, count(*) as Total_Emp from employee where Salary >50000 group by department having Avg_Sal >55000;