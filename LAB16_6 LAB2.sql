--1
SELECT*FROM STUDENT
--2
SELECT SNAME , CITY FROM Student 
--3
SELECT *FROM Student
WHERE BRANCH = 'COMPUTER'
--4
SELECT * FROM Student
WHERE STDID>105

--5
SELECT SNAME, CITY,SPI FROM Student
WHERE SPI>6.50

--6
SELECT * FROM Student
WHERE BRANCH=' COMPUTER' AND SPI>8

--7
SELECT * FROM Student
WHERE STDID>103 AND CITY='RAJKOT'

--8 
SELECT * FROM Student
WHERE CITY ='RAJKOT' OR CITY ='SURAT'

--9
SELECT SNAME , BRANCH FROM Student
WHERE STDID<105 AND SPI>8

--10
SELECT *
FROM STUDENT
WHERE SPI >= 7.0
  AND SPI <= 9.0; 
  --USE bETWEEN

  SELECT *
FROM STUDENT
WHERE SPI BETWEEN 7.0 AND 9.0;

--11
SELECT * FROM Student
WHERE NOT BRANCH = 'COMPUTER'

--12
SELECT STDID ,SNAME ,SPI FROM Student
WHERE BRANCH='COMPUTER' OR BRANCH ='CIVIL' OR BRANCH='CHEMICAL' AND STDID<104

--13 Display all student IDs and names who do not belong to ‘COMPUTER’ or ‘CIVIL’ branch (USE NOT IN).
SELECT STDID ,SNAME FROM Student
WHERE BRANCH !='COMPUTER' OR BRANCH!='CIVIL'

--14 Display all student names other than ‘DEEP’ from STUDENT table (USE NOT, <>, !=).

SELECT SNAME FROM Student
WHERE SNAME !='DEEP'

--<>
SELECT SNAME FROM Student
WHERE SNAME <>'DEEP'

--!=
SELECT SNAME FROM Student
WHERE  NOT SNAME ='DEEP'

--15 Display student names whose branch is not available (NULL) in STUDENT table.
SELECT SNAME FROM Student
WHERE BRANCH IS NULL

--16 Retrieve all unique branches name from STUDENT table.
SELECT DISTINCT BRANCH
FROM STUDENT;

--17 Retrieve first 50% records from STUDENT table.
SELECT TOP 50 PERCENT * 
FROM STUDENT


--18 Retrieve first five student IDs from STUDENT table.
SELECT TOP 5 STDID FROM Student


--PART B 

--1	Display all the details of first five students from STUDENT table.
SELECT TOP 5 * FROM Student

--2 Display all the details of first three students whose SPI is greater than 8.0.
SELECT TOP 3 * FROM Student
WHERE SPI>8

--3 Display Student ID, Name of first five students whose branch does not belong to ‘COMPUTER’ branch.
SELECT  TOP 5 STDID , SNAME FROM STUDENT 
WHERE BRANCH !='COMPUTER'

--4	Select all details with student IDs not in the range 105 to 109
SELECT * FROM Student
WHERE NOT STDID  BETWEEN 105 AND 109

--5 Select all records from STUDENT where SPI is greater than 7.0 and less than or equal to 9.0, and student
--ID is between 102 and 108.

SELECT * FROM STUDENT 
WHERE SPI>7.0 AND SPI<=9 AND STDID BETWEEN 102 AND 109

--PART C 
--1 Display all details of students who have SPI more than 8.5 without using * from STUDENT table.
SELECT STDID , SNAME , CITY , SPI , BRANCH FROM Student
WHERE SPI>8

--2 Retrieve names of students whose city is ‘RAJKOT’ and SPI is less than 8.00.
SELECT SNAME FROM Student
WHERE CITY='RAJKOT' AND SPI<8

--3 Retrieve records from STUDENT table where SPI is greater than 8.0 and student ID is less than 105.
SELECT * FROM Student
WHERE SPI >8 AND STDID <105 

--4 Retrieve records from STUDENT table where SPI is greater than 7.5 and student ID is between 100 and
--110 and city is ‘RAJKOT’ or ‘SURAT’.

SELECT * FROM Student
WHERE SPI>7.5 AND STDID BETWEEN 100 AND 110 AND CITY ='RAJKOT'

--5 Display details of students who belong to ‘CIVIL’ or ‘MECHANICAL’ branch and SPI is greater than 8.0.
SELECT * FROM STUDENT 
WHERE BRANCH =' CIVIL' OR BRANCH=' MECHANICAL'
AND SPI>8