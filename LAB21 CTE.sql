--1. Display all students whose SPI is greater than 8
WITH SPIS AS
(
	SELECT * FROM Students
	
)
SELECT * FROM SPIS
WHERE SPI>8

--2 Display average SPI of all students. 
WITH AvgSPI_CTE AS (
    SELECT AVG(SPI) AS Average_SPI
    FROM STUDENT
)
SELECT Average_SPI 
FROM AvgSPI_CTE;

--3 Display total number of students in each branch. 
WITH RankedStudents AS (
    SELECT 
        BRANCH,
        ROW_NUMBER() OVER(PARTITION BY BRANCH ORDER BY STDID) AS RowNum
    FROM Students
)
SELECT 
    BRANCH,
    MAX(RowNum) AS Total_Students
FROM RankedStudents
GROUP BY BRANCH;

SELECT * FROM Students

--4  Display students who belong to RAJKOT city. 
WITH RAJKOT AS
(
    SELECT SNAME FROM Students
    WHERE CITY= 'RAJKOT'
)
SELECT SNAME FROM RAJKOT

--5 Find branch names that appear more than once. 
WITH BranchCounts AS (
    SELECT 
        BRANCH,
        COUNT(STDID) AS StudentCount
    FROM Students
    GROUP BY BRANCH
)
SELECT 
    BRANCH
FROM BranchCounts
WHERE StudentCount > 1;

--6 Display row number for each student. 
