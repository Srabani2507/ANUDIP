DELIMITER //
CREATE FUNCTION Annual_Sal(sal double)
RETURNS DOUBLE
DETERMINISTIC
BEGIN 
RETURN sal * 12;
END //
DELIMITER ;
SELECT First_Name, Salary, Annual_Sal(Salary) as "Annual_Salary" from EMPLOYEE;

DELIMITER //
CREATE FUNCTION Actual_Sal(sal double)
RETURNS DOUBLE
DETERMINISTIC
BEGIN 
RETURN sal - 0.05;
END //
DELIMITER ;
SELECT Emp_ID, First_Name, Salary, Actual_Sal(Salary) as "Actual_Sal" from EMPLOYEE;

DELIMITER //

CREATE FUNCTION GetFullName(
    firstname VARCHAR(50),
    lastname VARCHAR(50)
) 
RETURNS VARCHAR(150)
DETERMINISTIC
BEGIN
    RETURN concat(firstname, " ", lastname);
END //
DELIMITER ;
SELECT Emp_ID, GetFullName(first_name, last_name) as "Full Name" from EMPLOYEE;

DELIMITER //
CREATE FUNCTION SalCategory(sal double)
RETURNS varchar(30)
DETERMINISTIC
BEGIN
DECLARE Category varchar(30);
IF sal>=70000 THEN
SET Category = "High Salary" ;
ELSEIF sal>=50000 THEN
SET Category = "Medium Salary" ;
ELSE 
SET Category = "Low Salary" ;
END IF;
RETURN Category;
END //
DELIMITER ;
SELECT Emp_ID, First_Name, Salary, SalCategory(salary) as "Category" FROM EMPLOYEE;

DELIMITER //
CREATE FUNCTION DeptCategory(dept varchar(30))
RETURNS varchar(30)
DETERMINISTIC
BEGIN
IF dept="IT" THEN
RETURN "IT Dept" ;
ELSE 
RETURN "Other Dept" ;
END IF;
END //
DELIMITER ;
SELECT Emp_ID, First_Name, Salary, Department, DeptCategory(department) as "DeptCategory" FROM EMPLOYEE;
