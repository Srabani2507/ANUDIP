use work;

create table Customer_Details(
	c_id int primary key,
    c_name varchar(20), address varchar(20));

insert into Customer_Details values (101, "Srabani Kar", "Behala"), (102, "Bristi Sarkar", "Kasba"), (103, "Piu Saha", "Kolkata");
select * from Customer_Details;

create table Order_Details(
	order_id int primary key,
    order_name varchar(20) not null, customer_id int, foreign key(customer_id) references Customer_Details(c_id));
desc Order_Details;
insert into Order_Details values (1, "Laptop", 101), (2, "Cloth", 103), (3, "Smartwatch", 102);

select salary from employee where first_name = "Vikram";
select * from employee where salary > (select salary from employee where first_name = "Vikram");
select * from employee where salary > (select avg(salary) from employee);
select * from employee where salary > (select max(salary) from employee where department ="HR");
select * from employee where salary = (select salary from employee where Emp_ID = 102);
select * from employee where salary = (select max(salary) from employee);
select * from employee where department in (select department from employee group by Department having avg(Salary)> 60000);
select max(salary) as "Second Hightest Salary" from employee where salary != (select max(salary) from employee);
select * from employee where department not in (select department from employee where department = "IT" );

create table student1(sid int, sname varchar(20), address varchar(20));
create table student2(sid int, mob varchar(20), email varchar(40));

insert into student1 values (1, "Srabani", "Beahala"), 
							(2, "Misti", "Shyamnagar"),
                            (3, "Bristi", "Nandigram"),
                            (4, "Mitul", "Delhi"),
                            (5, "Sita", "Ramnagar");
 
 insert into student2 values (4, "9064285877", "srabanikar05@gmail.com"), 
							(5, "5426875647", "abc@gmail.com"),
                            (6, "3245345678", "hello@gmail.com"),
                            (7, "9433558306", "hunu@gmailcom"),
                            (8, "8765434567", "test@gmail.com");

select student1.sid, student1.sname, student2.mob from student1 inner join student2 on student1.sid = student2.sid;
select student1.sid, student1.sname, student2.mob from student1 left join student2 on student1.sid = student2.sid;
select student1.sid, student1.sname, student2.mob from student1 right join student2 on student1.sid = student2.sid;

                            
                            
                            
                            
                            
                            
                            
                            
                            
                            
                            



