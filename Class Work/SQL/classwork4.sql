use work;
select * from employee;
select * from employee limit 5;
select * from employee order by salary desc limit 1;
select * from employee limit 5 offset 3;
select * from employee order by salary desc limit 1 offset 1;

select upper(First_Name) as "Upper Name" from employee;
select lower(First_Name) as "Lower Name" from employee;
select First_Name, Last_name, concat(First_Name, ' ', Last_Name) as "Full Name" from employee;
select First_Name, left(First_Name, 3) as "Short Name" from employee;
select First_name, length(First_name) as "Name length" from employee;
select First_Name, replace(First_Name, "a", "e") as "Modified Name" from employee;
select First_Name, substr(First_Name, 2, 3) as "Sub-First Name" from employee;
select round(12.54);
select curdate() as "Current_Date";
select First_Name, year(Hire_date) from employee;
select count(*) as "Total Employees" from employee;
select sum(Salary) as "Total Salary" from employee;
select count(*) as "Total Employees in IT Dept" from employee where department="IT";

select avg(Salary) as "Avg Salary" from employee where Gender = "Female";
select max(salary) as "Max Salary", min(salary) as "Min Salary", max(Salary) - min(Salary) as "Difference of Salary" from employee;
select count(distinct(Department)) as "No of Dept" from employee;
