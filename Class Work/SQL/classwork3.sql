create table Employee(
	Emp_ID int primary key,
    First_Name varchar(50),
    Last_Name varchar(50),
    Gender varchar(15),
    Department varchar(50),
    Salary double,
    Hire_Date date,
    City varchar(50));
    
desc employee;

INSERT INTO Employee
(Emp_ID, First_Name, Last_Name, Gender, Department, Salary, Hire_Date, City)
VALUES
(101, 'Amit', 'Sharma', 'Male', 'HR', 45000.00, '2022-01-15', 'Kolkata'),
(102, 'Priya', 'Singh', 'Female', 'Finance', 60000.00, '2021-06-20', 'Delhi'),
(103, 'Rahul', 'Verma', 'Male', 'IT', 75000.00, '2020-03-10', 'Bengaluru'),
(104, 'Sneha', 'Roy', 'Female', 'Marketing', 55000.00, '2023-02-18', 'Kolkata'),
(105, 'Arjun', 'Das', 'Male', 'IT', 80000.00, '2019-09-25', 'Hyderabad'),
(106, 'Neha', 'Gupta', 'Female', 'Sales', 48000.00, '2022-11-05', 'Mumbai'),
(107, 'Vikram', 'Patel', 'Male', 'Finance', 65000.00, '2021-08-12', 'Ahmedabad'),
(108, 'Ananya', 'Sen', 'Female', 'HR', 47000.00, '2024-01-08', 'Kolkata'),
(109, 'Rohan', 'Mehta', 'Male', 'Sales', 52000.00, '2023-05-17', 'Pune'),
(110, 'Kavita', 'Nair', 'Female', 'Marketing', 58000.00, '2020-12-01', 'Chennai');

use work;
select * from employee;
select emp_id, first_name from employee;
select * from employee where emp_id=101;
select first_name from employee where emp_id =101;
select Emp_ID as "Employee ID" from employee;
select First_Name, Salary * 12 as "Annual Salary" from employee;
select Salary, Salary + 100 as "Extra Sal" from employee;
select First_Name, Hire_Date, salary/2 as "Half Month Sal" from employee;
select Salary, Salary - 100 as "Deduct Sal" from employee;
select * from employee where emp_id!=101;
select * from employee where salary>60000;
select * from employee where salary<50000;
select * from employee where salary>=60000;
select * from employee where salary<=50000;
select * from employee where salary between 40000 and 70000;
select * from employee where emp_id in (101, 105, 108);
select * from employee where emp_id not in (101, 105, 108);
select * from employee where First_Name like "S%";
select * from employee where First_Name like "%a";
select * from employee where First_Name like "_a%";
select * from employee where First_Name like "%a%";
select * from employee where First_Name like "%a_";
select * from employee order by salary asc;
select * from employee order by salary desc;
select * from employee where gender= "Male" and salary > 60000;
select * from employee where gender= "Male" or salary > 60000;

select * from employee where department = "HR";
select * from employee where department != "HR";
select * from employee where hire_date > '2021-01-01';
select * from employee where gender= "Female" and salary > 50000;
select * from employee where Department in ("IT", "Finance") and Salary >50000;
select * from employee where Last_Name like "s%";
select * from employee where First_Name like "R%a";
select * from employee where Last_Name like "s%";
select * from employee where First_Name like "%a%" and First_Name like "%s%";
select * from employee order by First_Name asc;
select * from employee order by department asc, salary desc;
select *, Salary * 1.10 as "Increased Sal" from employee where department= "IT";
update employee set City = "Kolkata" where Department = "HR";
select * from employee;