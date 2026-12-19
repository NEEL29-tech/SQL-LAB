
SELECT * FROM EMPLOYEE

--1 Create a view Employee_All with all columns
CREATE VIEW EMP
AS
SELECT * FROM EMPLOYEE

SELECT * FROM EMP

--2 Create a view Employee_NameDeptSalary having columns FirstName, Department and Salary
CREATE VIEW Employee_NameDeptSalary
AS
SELECT FIRSTNAME,DEPARTMENT,SALARY FROM EMPLOYEE
SELECT * FROM Employee_NameDeptSalary


--3 Create a view Employee_Basic having columns EID, FirstName and City. 
CREATE VIEW Employee_Basic
AS 
SELECT EID,FIRSTNAME,CITY FROM EMPLOYEE
SELECT * FROM Employee_Basic

--4 Create a view IT_Employees that displays IT department data only. 
CREATE VIEW IT_EMPLOYEES
AS 
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='IT'
SELECT * FROM IT_EMPLOYEES

--5 Create a view HR_Employees that displays HR department data only
CREATE VIEW HR_EMPLOYEES
AS 
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='HR'
SELECT * FROM HR_EMPLOYEES

--6 Create a view Employee_2026 that displays employees joined in 2026 only
CREATE VIEW EMPLYOEE_2026
AS
SELECT * FROM EMPLOYEE
WHERE YEAR=2026
SELECT * FROM EMPLYOEE_2026

--7 Create a view Patel_Employees that displays employees whose last name is PATEL.
CREATE VIEW PATEL_EMPLOYEES
AS
SELECT * FROM EMPLOYEE
WHERE LASTNAME='PATEL'
SELECT * FROM PATEL_EMPLOYEES

--8 Create a view High_Salary_Emp having all columns but employees whose salary is more than 12000. 
CREATE VIEW HIGH_SALARY
AS
SELECT * FROM EMPLOYEE
WHERE SALARY>12000

SELECT * FROM HIGH_SALARY


--9 Create a view that displays information of all employees whose salary is above 14000.
CREATE VIEW INFO
AS
SELECT * FROM EMPLOYEE
WHERE SALARY>14000

SELECT * FROM INFO

--10 Create a view that displays employees having salary below 10000
CREATE VIEW [LOW INCOME]
AS
SELECT * FROM EMPLOYEE
WHERE SALARY<10000

SELECT * FROM [LOW INCOME]


--11  Create a view Server_Dept that displays Server department employees only
CREATE VIEW Server_Dept 
AS
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='SERVER'
SELECT * FROM Server_Dept

--12 Insert a new record into Employee_Basic view. (111, MEET, SURAT)
INSERT INTO Employee_Basic
VALUES
(111,'MEET','SURAT')
SELECT * FROM Employee_Basic

--13 Update the department of DEEP from ADMIN to IT in Employee_NameDeptSalary view
UPDATE Employee_NameDeptSalary
SET DEPARTMENT='ADMIN'
WHERE FIRSTNAME='DEEP'
SELECT * FROM Employee_NameDeptSalary

--14 Delete an employee whose EID is 107 from Employee_Basic view. 
DELETE Employee_Basic
WHERE EID=107

SELECT * FROM Employee_Basic

--15 Drop IT_Employees view from the database.
DROP VIEW IT_EMPLOYEES

----PART ---B ------------
--16 Create a view Admin_Employees that displays ADMIN department employees only 
CREATE VIEW ADMIN_EMPLOYEES
AS
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='ADMIN'
SELECT * FROM ADMIN_EMPLOYEES

--17 Create a view Female_Employees that displays female employee data only. 
CREATE VIEW FEMALE_EMPLOYEES 
AS
SELECT * FROM EMPLOYEE
WHERE GENDER='FEMALE'
SELECT * FROM FEMALE_EMPLOYEES

--18 Create a view Male_Employees that displays male employee data only. 
CREATE VIEW MALE_EMPLOYEES 
AS
SELECT * FROM EMPLOYEE
WHERE GENDER='MALE'
SELECT * FROM MALE_EMPLOYEES

--19 Create a view Rajkot_Employees that displays employees from Rajkot city only. 
CREATE VIEW RAJKOT_EMPLOYEES 
AS
SELECT * FROM EMPLOYEE
WHERE CITY='RAJKOT'
SELECT * FROM RAJKOT_EMPLOYEES

--20 Create a view Ahmedabad_Employees that displays employees from Ahmedabad city only. 
CREATE VIEW AHMEDABAD_EMPLOYEES 
AS
SELECT * FROM EMPLOYEE
WHERE CITY='AHMEDABAD'
SELECT * FROM AHMEDABAD_EMPLOYEES

--21 Create a view Salary_Between that displays employees whose salary is between 10000 and 14000
CREATE VIEW SALARY_BETWEEN
AS
SELECT * FROM EMPLOYEE
WHERE SALARY>=10000 AND SALARY<=14000
SELECT * FROM SALARY_BETWEEN

--22 Create a view Recent_Employees that displays employees joined after 2023. 
CREATE VIEW RECENT_EMPLOYEES
AS
SELECT * FROM EMPLOYEE
WHERE YEAR>2023
SELECT * FROM RECENT_EMPLOYEES

--23 Create a view Old_Employees that displays employees joined before 2023. 
CREATE VIEW OLD_EMPLOYEES
AS
SELECT * FROM EMPLOYEE
WHERE YEAR<2023
SELECT * FROM OLD_EMPLOYEES

--24 Create a view Employees_Start_R that displays employees whose first name starts with R
CREATE VIEW Employees_Start_R
AS
SELECT * FROM EMPLOYEE
WHERE  FIRSTNAME LIKE 'R%'
SELECT * FROM Employees_Start_R

--25 Create a view Employees_End_A that displays employees whose first name ends with A.
CREATE VIEW Employees_END_A
AS
SELECT * FROM EMPLOYEE
WHERE  FIRSTNAME LIKE '%A'
SELECT * FROM Employees_END_A

--26 Create a view Employees_NameContains_H that displays employees whose first name contains H
CREATE VIEW Employees_NameContains_H AS
SELECT *
FROM EMPLOYEE
WHERE FIRSTNAME LIKE '%H%';

--27 Create a view for the employees whose first name contains vowels. 
CREATE VIEW Employees_FirstName_Vowels AS
SELECT *
FROM EMPLOYEE
WHERE FIRSTNAME LIKE '%[AEIOU]%';

--28 Create a view FourLetter_Name having EID, FirstName and Department columns in which FirstName consists of four letters. 
CREATE VIEW FourLetter_Name AS
SELECT EID, FIRSTNAME, DEPARTMENT
FROM EMPLOYEE
WHERE FIRSTNAME LIKE '____';

--29 Create a view for the employees whose name starts with M and ends with N.
CREATE VIEW Employees_Start_M_End_N AS
SELECT *
FROM EMPLOYEE
WHERE FIRSTNAME LIKE 'M%N';

--30 Create a view Transport_Dept that displays Transport department employees only. 
CREATE VIEW Transport_Dept AS
SELECT *
FROM EMPLOYEE
WHERE DEPARTMENT = 'TRANSPORT';