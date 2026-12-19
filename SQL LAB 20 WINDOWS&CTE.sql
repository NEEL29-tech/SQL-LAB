    --PART – A:
SELECT * FROM Students
--1. DISPLAY RANK OF STUDENTS BASED ON SPI.
SELECT *, 
RANK() OVER(ORDER BY SPI )AS [RANK]
FROM STUDENTS

--2 Display dense rank of students based on SPI.
SELECT *, 
DENSE_RANK() OVER(ORDER BY SPI )AS [RANK]
FROM STUDENTS

--3 --3Display sequential number for each student record.
SELECT *, 
ROW_NUMBER() OVER(ORDER BY SPI )AS [RANK]
FROM STUDENTS

--4 Display branch-wise rank of students
SELECT *, 
RANK() OVER(
PARTITION BY BRANCH
ORDER BY SPI )AS [RANK]
FROM STUDENTS

--5 Display branch-wise dense ranking of students.
SELECT *, 
DENSE_RANK() OVER(
PARTITION BY BRANCH
ORDER BY SPI )AS [RANK]
FROM STUDENTS

--6 Display branch-wise sequential numbering of students.
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY BRANCH
ORDER BY SPI )AS [RANK]
FROM STUDENTS

--7 Display SNAME, Current SPI, Previous SPI and SPI Difference with previous student in ascending order of SPI
SELECT 
    SNAME, 
    SPI AS [CURRENT SPI],
    LAG(SPI) OVER (ORDER BY SPI) AS [PREVIOUS SPI],
    (SPI - LAG(SPI) OVER (ORDER BY SPI)) AS [SPI DIFFERENCE]
FROM STUDENTS
ORDER BY SPI ASC;

--8 Display SNAME, Current SPI, Next SPI and SPI Difference with next student in descending order of SPI.
SELECT 
    SNAME, 
    SPI AS [CURRENT SPI],
    LEAD(SPI) OVER (ORDER BY SPI ) AS [NEXT SPI],
    (LEAD(SPI)OVER (ORDER BY SPI ) - SPI ) AS [SPI DIFFERENCE]
FROM STUDENTS
ORDER BY SPI DESC;

--9 Display top 3 students based on SPI.
WITH RankedStudents AS (
    SELECT 
        *, 
        DENSE_RANK() OVER (ORDER BY SPI ASC) AS [RANK]
    FROM STUDENTS
)
SELECT * 
FROM RankedStudents
WHERE [RANK] <= 3;

--10 . Display top 2 students from each branch.
WITH RANKEDSTUDENTS AS (
    SELECT 
        S.SNAME, 
        S.SPI, 
        S.STDID, 
        S.BRANCH, 
        DENSE_RANK() OVER ( 
            PARTITION BY S.BRANCH 
            ORDER BY S.SPI DESC 
        ) AS RN 
    FROM Students S
) 
SELECT 
    SNAME, 
    SPI, 
    STDID, 
    BRANCH 
FROM RANKEDSTUDENTS 
WHERE RN <= 2;

--11 . Display 5th highest SPI
WITH RankedStudents AS (
    SELECT 
        *, 
        DENSE_RANK() OVER (ORDER BY SPI ASC) AS [RANK]
    FROM STUDENTS
)
SELECT * 
FROM RankedStudents
WHERE [RANK] = 5;

--12 Display 6th highest SPI.
WITH RankedStudents AS (
    SELECT 
        *, 
        DENSE_RANK() OVER (ORDER BY SPI ASC) AS [RANK]
    FROM STUDENTS
)
SELECT * 
FROM RankedStudents
WHERE [RANK] = 6;

--13  Display students having same ranking.
-- Display students having same ranking.
WITH RANKSTU AS (
    SELECT *, 
           RANK() OVER (ORDER BY SPI) AS [RANK_STU] 
    FROM Students
)
SELECT * 
FROM RANKSTU
WHERE RANK_STU IN (
    SELECT RANK_STU 
    FROM RANKSTU 
    GROUP BY RANK_STU 
    HAVING COUNT(*) > 1
);

--14 Display SNAME, Previous SPI, Current SPI and Next SPI based on ascending order of SPI.
SELECT 
    SNAME, 
    SPI AS [CURRENT SPI],
    LEAD(SPI) OVER (ORDER BY SPI  ASC ) AS [NEXT SPI],
    (LAG(SPI)OVER (ORDER BY SPI )) AS [SPI DIFFERENCE]
FROM STUDENTS
ORDER BY SPI DESC;


--15 Display topper of each branch.
WITH TOPPER AS 
(
    SELECT *,
    RANK()OVER(
    PARTITION BY BRANCH ORDER BY SPI) AS [TOPSTU ]
    FROM STUDENTS
)
SELECT * FROM TOPPER
WHERE TOPSTU=1 

--16 Display students whose SPI is greater than the previous student and less than the next student
WITH NEXT_SPI AS
(
    SELECT *,
    LEAD(SPI) OVER(ORDER BY SPI) AS  NEXTSPI,
    LAG(SPI) OVER (ORDER BY SPI) AS PREVSPI
    FROM Students
)
SELECT * FROM NEXT_SPI
WHERE SPI>PREVSPI AND SPI < NEXTSPI

--17 Display branch-wise second topper students
WITH RANKWISE AS
(
    SELECT * ,
    DENSE_RANK() OVER(
    PARTITION BY BRANCH 
    ORDER BY SPI )AS RANK_WISE_STU
    FROM Students

)
SELECT * FROM RANKWISE
WHERE RANK_WISE_STU=2

--18 Display students whose rank and dense rank are different.
WITH RankComparison AS
(
    SELECT *,
           DENSE_RANK() OVER(
               PARTITION BY BRANCH 
               ORDER BY SPI DESC
           ) AS DenseRankNo,
           
           RANK() OVER(
               PARTITION BY BRANCH 
               ORDER BY SPI DESC
           ) AS RankNo
    FROM Students
)
SELECT * 
FROM RankComparison
WHERE RankNo <> DenseRankNo;

-- 19. Display consecutive students having same branch ordered by SPI.
WITH OrderedStudents AS (
    SELECT 
        STDID, 
        SNAME, 
        CITY, 
        SPI, 
        BRANCH,
        LAG(BRANCH) OVER (ORDER BY SPI) AS PrevBranch,
        LEAD(BRANCH) OVER (ORDER BY SPI) AS NextBranch
    FROM Students
)
SELECT STDID, SNAME, CITY, SPI, BRANCH
FROM OrderedStudents
WHERE BRANCH = PrevBranch 
   OR BRANCH = NextBranch;


-- 20. Display students whose SPI difference with previous student is maximum.
WITH SPIDifferences AS (
    SELECT 
        STDID, 
        SNAME, 
        CITY, 
        SPI, 
        BRANCH,
        ABS(SPI - LAG(SPI) OVER (ORDER BY SPI)) AS SPIDiff
    FROM STUDENT
)
SELECT TOP 1 WITH TIES 
    STDID, 
    SNAME, 
    CITY, 
    SPI, 
    BRANCH, 
    SPIDiff
FROM SPIDifferences
WHERE SPIDiff IS NOT NULL
ORDER BY SPIDiff DESC;

