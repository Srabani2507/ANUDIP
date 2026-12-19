use work;
select * from employee;
DELIMITER $$
CREATE PROCEDURE getAllEmployee()
BEGIN
SELECT * FROM EMPLOYEE;
END $$
DELIMITER ;
call getAllEmployee;

DELIMITER $$
CREATE PROCEDURE getEmployeeDetails()
BEGIN
SELECT Emp_ID, First_Name, Salary FROM EMPLOYEE;
END $$
DELIMITER ;
call getEmployeeDetails;

DELIMITER $$
CREATE PROCEDURE getEmpByDepy(in dept varchar(20))
BEGIN
SELECT * FROM EMPLOYEE WHERE DEPARTMENT = dept;
END $$
DELIMITER ;
call getEmpByDepy("IT");

DELIMITER $$
CREATE PROCEDURE getEmpBySalary(in sal int)
BEGIN
SELECT * FROM EMPLOYEE WHERE SALARY > sal;
END $$
DELIMITER ;
call getEmpBySalary(60000);

DELIMITER $$
CREATE PROCEDURE getEmpBySalBetween(in amount1 int, amount2 int)
BEGIN
SELECT * FROM EMPLOYEE WHERE SALARY BETWEEN amount1 AND amount2;
END $$
DELIMITER ;
call getEmpBySalBetween(60000, 80000);

DELIMITER $$
CREATE PROCEDURE getEmpByEmpID(in empID int)
BEGIN
SELECT * FROM EMPLOYEE WHERE EMP_ID = empID;
END $$
DELIMITER ;
call getEmpByEmpID(101);

DELIMITER $$
CREATE PROCEDURE getEmpCountByDept(in dept varchar(20))
BEGIN
SELECT COUNT(EMP_ID) as TOTAL_EMPLOYEES FROM EMPLOYEE WHERE DEPARTMENT = dept;
END $$
DELIMITER ;
call getEmpCountByDept("IT");

DELIMITER $$
CREATE PROCEDURE getEmpSalSummary()
BEGIN
SELECT DEPARTMENT, COUNT(EMP_ID) as TOTAL_EMP, SUM(SALARY) as TOTAL_SAL, MIN(SALARY) as MIN_SAL, MAX(SALARY) as MAX_SAL, AVG(SALARY) as AVG_SAL 
FROM EMPLOYEE GROUP BY DEPARTMENT;
END $$
DELIMITER ;
call getEmpSalSummary;

DELIMITER $$
CREATE PROCEDURE getTotalEmp(out total int)
BEGIN
SELECT COUNT(*) INTO total FROM EMPLOYEE;
END $$
DELIMITER ;
call getTotalEmp(@h);
select @h;

DELIMITER $$
CREATE PROCEDURE getTotalEmpByDepartment(in dept varchar(20), out total int)
BEGIN
SELECT COUNT(*) INTO total FROM EMPLOYEE WHERE DEPARTMENT = dept;
END $$
DELIMITER ;
call getTotalEmpByDepartment("IT", @TOTAL_EMP);
select @TOTAL_EMP;

DELIMITER $$
CREATE PROCEDURE IncreaseSal(inout sal double)
BEGIN
UPDATE EMPLOYEE SET SALARY = SALARY + 5000 WHERE SALARY = sal;
SET sal = sal + 5000;
END $$
DELIMITER ;
SET @sal = 45000;
call IncreaseSal(@sal);
select @sal;

call getAllEmployee;