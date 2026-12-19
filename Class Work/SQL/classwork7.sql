use work;

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Gender VARCHAR(15),
    Department VARCHAR(50),
    Salary DOUBLE,
    Manager_ID INT,
    Hire_Date DATE,
    City VARCHAR(50)
);

INSERT INTO Employees VALUES
(101, 'Rahul', 'Sharma', 'Male', 'IT', 60000, NULL, '2020-01-15', 'Kolkata'),
(102, 'Priya', 'Das', 'Female', 'HR', 45000, 101, '2021-03-10', 'Delhi'),
(103, 'Amit', 'Roy', 'Male', 'IT', 75000, 101, '2019-06-20', 'Kolkata'),
(104, 'Sneha', 'Sen', 'Female', 'Finance', 55000, 103, '2022-02-12', 'Mumbai'),
(105, 'Arjun', 'Paul', 'Male', 'HR', 40000, 102, '2023-05-18', 'Delhi'),
(106, 'Neha', 'Dey', 'Female', 'IT', 65000, 103, '2021-08-25', 'Kolkata'),
(107, 'Rohan', 'Ghosh', 'Male', 'Finance', 50000, 104, '2022-11-30', 'Mumbai');

select e.emp_id, e.first_name as "Employee Name", m.first_name as "Manager Name"
  from employees e
    inner join employees m
    on e.manager_id=m.emp_id;
        
select e.emp_id, e.first_name as "Employee Name", m.first_name as "Manager Name"
  from employees e
    inner join employees m
    on e.manager_id=m.emp_id;
    
    
create table Colors(Color varchar(20));
create table Size(Size varchar(5));
insert into Colors (color) values ("Red"), ("Blue");
insert into Size (size) values ("S"), ("M");
select c.color, s.size 
	from Colors c
	cross join Size s;

create table Department(Dept_ID int primary key, Dept_Name varchar(20));
insert into Department values (1, "IT"),
								(2, "HR"),
                                (3, "Finance"),
                                (4, "Marketing");
                                
select E.First_Name, D.Dept_Name 
	from Employees E
	cross join Department D;
    
create table Student_Course(sid int, cid int, sname varchar(20), cname varchar(20), primary key(sid, cid));
insert into Student_Course values (1, 101, "Srabani", "C"),
								(2, 102, "Srabani", "Java");
select * from Student_Course;

create view VW_Emp as select Emp_ID, First_Name, Department, Salary	from Employee;
select * from VW_Emp;

create view Emp_Details as select * from Employee where Department = "IT";
select * from Emp_Details;

create view Emp_Sal as select * from employee where Salary >60000;
select * from Emp_Sal;

create view Emp_Loc as select * from employee where City = "Kolkata";
select * from Emp_Loc;

CREATE VIEW emp_salary_view AS SELECT CONCAT(first_name, ' ', last_name) AS full_name, salary FROM employee;
select * from emp_salary_view;

create view Emp_Hired as select * from employee where Hire_Date < "2022-01-01";
select * from Emp_Hired;

create view dept_emp_count as select department, count(emp_id) as Total_Employees from employee group by department;
select * from dept_emp_count;

create view dept_wise_sal as select department,  max(salary) as Highest_Salary, min(salary) as Lowest_Salary from employee group by department;
select * from dept_wise_sal;

create view vw_emp_salorder as select * from employee where salary > 50000 order by salary desc;
select * from vw_emp_salorder;

create view vw_details as select emp_id, first_name as "Name", salary from employee;
update vw_details set salary = 85000 where Name = "Rahul";
select * from employee;