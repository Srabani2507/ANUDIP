create table student (sid int, sname varchar(20), sage int);
desc student_info;
select * from student_info;

insert into student values (1, "Srabani", 20);
insert into student values (2, "Rup", 20), (3, "Bidu", 21);
insert into student values (4, "Misti", null );
insert into student (sid, sage) values (5, 25);
alter table student_info add (address varchar(20));
alter table student modify address varchar(50);
alter table student change address location varchar(50);
alter table student drop location;
rename table student to student_info;
update student_info set address= "Kolkata";
update student_info set address= "Behala" where sid=1;
update student_info set address= "Nandigram", sage=23 where sid=4;
delete from student_info where sid=5;
select * from student_info where address is null;
select * from student_info where address is not null;