--1 Display the Highest, Lowest Salary and Label the columns Maximum, Minimum respectively.
SELECT MAX(SALARY) AS Maximum,
       MIN(SALARY) AS Minimum
FROM EMPLOYEE;

--2 Display Total, and Average salary of all employees. Label the columns Total_Sal and Average_Sal, respectively.
SELECT * FROM EMPLOYEE
SELECT SUM(SALARY) AS TOTAL_SAL,
    AVG(SALARY) AS AVERAGE_SAL
    FROM EMPLOYEE

--3 Find total number of employees of EMPLOYEE table.
SELECT COUNT(*) AS TOTAL_EMP FROM EMPLOYEE

--4 Find highest salary from Rajkot city.
SELECT MAX(SALARY) AS HIGHEST_SAL
FROM EMPLOYEE
WHERE CITY='RAJKOT'

--5 Give maximum salary from IT department.
SELECT MAX(SALARY) AS SAL_IT
FROM EMPLOYEE
WHERE DEPARTMENT='IT'

--6 Count employee department is HR.
SELECT COUNT(EID) AS HR
FROM EMPLOYEE
WHERE DEPARTMENT='HR'

--7 Display average salary of Admin department
SELECT AVG(SALARY) AS AVG_SAL_ADMIN
FROM EMPLOYEE
WHERE DEPARTMENT='ADMIN';

--8 Display total salary of HR department.
SELECT SUM(SALARY) AS Total_Salary
FROM EMPLOYEE
WHERE DEPARTMENT='HR';

--9 Count total number of cities of employee without duplication
SELECT COUNT(DISTINCT CITY) AS Total_Cities
FROM EMPLOYEE;

--10Count unique departments.
SELECT COUNT(DISTINCT DEPARTMENT) AS DEPART
FROM EMPLOYEE

--11 Display minimum salary of employee who belongs to Ahmedabad.
SELECT MIN(SALARY) AS MIN_SAL
FROM EMPLOYEE
WHERE CITY ='AHMEDABAD'

--12 Find city wise highest salary.
SELECT CITY, MAX(SALARY) AS MAX_SALARY_CITY
FROM EMPLOYEE
GROUP BY CITY

--13 Find department wise lowest salary.
SELECT DEPARTMENT , MIN(SALARY) AS LOW_SAL_DEP
FROM EMPLOYEE
GROUP BY DEPARTMENT

--14 Display minimum salary in each city.
SELECT CITY, MIN(SALARY) AS MIN_SALARY_CITY
FROM EMPLOYEE
GROUP BY CITY

--15 Display average salary of employees from Surat.
SELECT AVG(SALARY) AS Average_Salary
FROM EMPLOYEE
WHERE CITY='SURAT';

SELECT * FROM EMPLOYEE

--16 Display total salary of female employees.
SELECT SUM(SALARY) AS TOTAL_SAL_F
FROM EMPLOYEE
WHERE GENDER='FEMALE'

--17 Count number of male employees.
SELECT COUNT(EID) AS MALE_EMP
FROM EMPLOYEE
WHERE GENDER='MALE'

--18 Display city with the total number of employees belonging to each city.
SELECT CITY, COUNT(EID) AS TOTAL_EMP_CITY
FROM EMPLOYEE
GROUP BY CITY

--19 number of employees in each city where gender is MALE.
SELECT CITY, COUNT(EID) AS TOTAL_EMP_CITY
FROM EMPLOYEE
WHERE GENDER='MALE'
GROUP BY CITY

--20 Display maximum salary in each department where city is not Ahmedabad.
SELECT DEPARTMENT,MAX(SALARY) AS MAX_SAL
FROM EMPLOYEE
WHERE CITY!='AHMEDABAD'
GROUP BY DEPARTMENT



--PART ----B--------

--21 Display minimum salary in each city where gender is FEMALE.
SELECT CITY,MIN(SALARY) AS MIN_SAL_F
FROM EMPLOYEE
WHERE GENDER='FEMALE'
GROUP BY CITY


--22 Give total salary of each department of EMPLOYEE table.
SELECT DEPARTMENT,SUM(SALARY) AS TOTAL_SAL
FROM EMPLOYEE
GROUP BY DEPARTMENT

--23 Give average salary of each department of EMPLOYEE table without displaying the respectiv department name.
SELECT AVG(SALARY) AS AVG_SALA
FROM EMPLOYEE
GROUP BY DEPARTMENT

--24 
SELECT CITY, DEPARTMENT, COUNT(EID) AS NUMBER_EMP
FROM EMPLOYEE
GROUP BY CITY, DEPARTMENT;

--25 Calculate the total salary distributed to male and female employees.
SELECT GENDER,SUM(SALARY) AS SUM_SAL
FROM EMPLOYEE
GROUP BY GENDER

-- PART -C -------
--26 Give city wise maximum and minimum salary of female employees.
SELECT CITY , MAX(SALARY) AS MAX_SAL, MIN(SALARY) AS MIN_SAL
FROM EMPLOYEE
WHERE GENDER = 'FEMALE'
GROUP BY CITY 

--27 Calculate department, city, and gender wise average salary.
SELECT CITY,DEPARTMENT,GENDER , AVG(SALARY) AS AVG_SAL
FROM EMPLOYEE
GROUP BY CITY,DEPARTMENT,GENDER

--28 Display the difference between the highest and lowest salaries. Label the column DIFFERENCE
SELECT MAX(SALARY) - MIN(SALARY) AS MIN_SAL
FROM EMPLOYEE


--29 Display sum of salaries of department wise where department name consist 5 letter.
SELECT DEPARTMENT,SUM(SALARY)
FROM EMPLOYEE
WHERE DEPARTMENT LIKE'_____'
GROUP BY DEPARTMENT

--30 Find the Maximum salary department & city wise in which city name starts with ‘R’.
SELECT CITY,DEPARTMENT ,MAX(SALARY) 
FROM EMPLOYEE
WHERE CITY LIKE'R%'
GROUP BY CITY,DEPARTMENT
