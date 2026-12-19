use work;
DELIMITER //
CREATE TRIGGER BeforeInsert
BEFORE INSERT ON Employee 
FOR EACH ROW
BEGIN 
SET NEW.First_Name= upper(NEW.First_Name);
END //
DELIMITER ;

INSERT INTO Employee
(Emp_ID, First_Name, Last_Name, Gender, Department, Salary, Hire_Date, City)
VALUES
(113, 'susmita', 'Saha', 'Female', 'HR', 50000.00, '2023-01-25', 'Delhi');

SELECT * FROM EMPLOYEE;

DELIMITER //
CREATE TRIGGER BeforeInsertCity
BEFORE INSERT ON Employee 
FOR EACH ROW
BEGIN 
IF NEW.City is null THEN
SET NEW.City = "Kolkata";
END IF;
END //
DELIMITER ;
drop trigger BeforeInsertCity;
INSERT INTO Employee
(Emp_ID, First_Name, Last_Name, Gender, Department, Salary, Hire_Date, City)
VALUES
(114, 'Mita', 'Saha', 'Female', 'IT', 52000.00, '2023-01-20', '');
SELECT * FROM EMPLOYEE;

DELIMITER //
CREATE TRIGGER CheckSalType
BEFORE INSERT ON Employee 
FOR EACH ROW
BEGIN 
IF NEW.Salary<0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Salary cannot be Negative!';
END IF;
END //
DELIMITER ;
INSERT INTO Employee
VALUES
(115, 'Mitu', 'Sarkar', 'Female', 'Finance', 56000.00, '2021-07-23', 'Pune');
SELECT * FROM EMPLOYEE;

CREATE TABLE NewEmp(
	Emp_ID int primary key,
    Emp_Name varchar(50),
    Department varchar(50),
    Hire_Date date);
    
DELIMITER //
CREATE TRIGGER NewEmpRecord
AFTER INSERT ON EMPLOYEE
FOR EACH ROW
BEGIN 
INSERT INTO NewEmp
VALUES(
new.Emp_ID, CONCAT(new.First_Name, " ", new.Last_Name), new.Department, new.Hire_Date);
END //
DELIMITER ;
drop trigger NewEmpRecord;
INSERT INTO Employee
VALUES
(116, 'Saheli', 'Goswami', 'Female', 'IT', 50000.00, '2020-08-24', null);
SELECT * FROM NewEmp;
