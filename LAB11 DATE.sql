--1 Write a query to display the current date & time. Label the column Today_Date.
SELECT GETDATE() AS TODAY_DATE

--2 Write a query to find new date after 365 day with reference to today. 
SELECT DATEADD(D,365,GETDATE())

--3 Display the current date in a format that appears as may 5 1994 12:00AM.
SELECT LOWER(FORMAT(GETDATE(), 'MMM d yyyy h:mmtt')) AS FormattedDate

--4 Display the current date in a format that appears as 03 Jan 1995
SELECT LOWER(FORMAT(GETDATE(), 'd MMM yyyy ')) AS FormattedDate

--5 Display the current date in a format that appears as Jan 04, 96. 
SELECT LOWER(FORMAT(GETDATE(), 'MMM d,yy ')) AS FormattedDate

--6 Write a query to find out total number of months between 31-Dec-08 and 31-Mar-09.
SELECT DATEDIFF(MONTH ,'31-DEC-08','31-MAR-09')

--7 Write a query to find out total number of hours between 25-Jan-12 7:00 and 26-Jan-12 10:30.
SELECT DATEDIFF(HOUR ,'25-Jan-12 7:00','26-Jan-12 10:30')

--8 Write a query to extract Day, Month, Year from given date 12-May-16
SELECT DATEPART(DAY,'12-MAY-16') AS DATE
SELECT DATEPART(MONTH,'12-MAY-16') AS MONTH
SELECT DATEPART(YEAR,'12-MAY-16') AS YEAR

--9 Write a query that adds 5 years to current date. 
SELECT DATEADD(YYYY,5,GETDATE())

--10  Write a query to subtract 2 months from current date. 
SELECT DATEDIFF(M,2,GETDATE())

--11 Extract month from current date using datename () and datepart () function
SELECT DATENAME(DAY,GETDATE())
SELECT DATEPART(DAY,GETDATE())

--12  Write a query to find out last date of current month. 
SELECT EOMONTH(GETDATE())

--13  Calculate your age in years and months.
SELECT DATEDIFF(YEAR,'20080229', GETDATE())
SELECT DATEDIFF(MONTH,'20080229', GETDATE())

--------------------PART B 

SELECT * FROM DEPOSIT
--1  Display all records where account date is in the year 2025. 
SELECT *
FROM DEPOSIT
WHERE ADATE>= '2025-01-01'
  AND ADATE < '2026-01-01';

--2  Display all records where account date is in the month of March.
SELECT * FROM DEPOSIT
WHERE DATENAME(MONTH,ADATE)='MARCH'

--3 Display records where account date is after ‘01-Jan-2025’.
SELECT * FROM DEPOSIT
WHERE ADATE>='01-JAN-2025'

--4 Display records where account date is before ‘01-Jan-2025’. 
SELECT * FROM DEPOSIT
WHERE ADATE<='01-JAN-2025'

--5 Display records where day of account date is 1. 
SELECT * FROM DEPOSIT 
WHERE DATEPART(DAY ,ADATE)='1'

--6  Display records where month of account date is greater than 6.
SELECT * FROM DEPOSIT 
WHERE MONTH(ADATE)>6

--7  Display records where year of account date is 2026. 
SELECT * FROM DEPOSIT 
WHERE DATEPART(YEAR,ADATE)='2026'

--8 Display number of accounts opened in each year. 
SELECT YEAR(ADATE) AS OpenYear, COUNT(actno) AS TotalAccounts
FROM DEPOSIT
GROUP BY YEAR(ADATE)
ORDER BY OpenYear DESC;

--9  Display number of accounts opened in each month. 
SELECT MONTH(ADATE) AS OpenMONTH, COUNT(actno) AS TotalAccounts
FROM DEPOSIT
GROUP BY MONTH(ADATE)
ORDER BY OpenMONTH DESC;


--10  Display maximum amount deposited in each year. 
SELECT YEAR(ADATE) AS OpenYear, MAX(AMOUNT) AS TotalAccounts
FROM DEPOSIT
GROUP BY YEAR(ADATE)
ORDER BY OpenYear DESC;

--PART C
--11 Display minimum amount deposited in each month. 
SELECT MONTH(ADATE) AS OpenYear, MIN(AMOUNT) AS TotalAccounts
FROM DEPOSIT
GROUP BY MONTH(ADATE)
ORDER BY OpenYear DESC;


--12  Display total amount deposited in each year
SELECT YEAR(ADATE) AS OpenYear, SUM(AMOUNT) AS TotalAccounts
FROM DEPOSIT
GROUP BY YEAR(ADATE)
ORDER BY OpenYear DESC;

--13  Display records where account date is between ‘01-Mar-2025’ and ‘31-Dec-2025’
SELECT * FROM DEPOSIT 
WHERE ADATE>='01-MAR-2025'  AND ADATE<='31-DEC-2025'

--14 . Display records where account date is in the current year. 
SELECT * FROM DEPOSIT 
WHERE YEAR(ADATE)=DATEPART(YEAR,GETDATE())

--15  Display difference in days between today’s date and account date. 
SELECT DATEDIFF(DAY,ADATE,GETDATE()) FROM DEPOSIT 
