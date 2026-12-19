-- Part – A:

-- 1. Display all students whose SPI is greater than 8.
WITH CTE_HighSPI AS (
    SELECT * FROM Students WHERE SPI > 8.0
)
SELECT * FROM CTE_HighSPI;

-- 2. Display average SPI of all students.
WITH CTE_AvgSPI AS (
    SELECT AVG(SPI) AS Avg_SPI FROM Students
)
SELECT * FROM CTE_AvgSPI;

-- 3. Display total number of students in each branch.
WITH CTE_BranchCount AS (
    SELECT BRANCH, COUNT(*) AS Total_Students 
    FROM Students 
    GROUP BY BRANCH
)
SELECT * FROM CTE_BranchCount;

-- 4. Display students who belong to RAJKOT city.
WITH CTE_RajkotStudents AS (
    SELECT * FROM Students WHERE CITY = 'RAJKOT'
)
SELECT * FROM CTE_RajkotStudents;

-- 5. Find branch names that appear more than once.
WITH CTE_DuplicateBranches AS (
    SELECT BRANCH, COUNT(*) AS Student_Count 
    FROM Students 
    GROUP BY BRANCH 
    HAVING COUNT(*) > 1
)
SELECT BRANCH FROM CTE_DuplicateBranches;

-- 6. Display row number for each student.
WITH CTE_RowNumber AS (
    SELECT ROW_NUMBER() OVER (ORDER BY STDID) AS RowNum, * 
    FROM Students
)
SELECT * FROM CTE_RowNumber;

-- 7. Display top 3 students based on SPI.
WITH CTE_Top3 AS (
    SELECT *, DENSE_RANK() OVER (ORDER BY SPI DESC) AS Rank_Num 
    FROM Students
)
SELECT STDID, SNAME, CITY, SPI, BRANCH 
FROM CTE_Top3 
WHERE Rank_Num <= 3;

-- 8. Display students having maximum SPI.
WITH CTE_MaxSPI AS (
    SELECT *, DENSE_RANK() OVER (ORDER BY SPI DESC) AS Rank_Num 
    FROM Students
)
SELECT STDID, SNAME, CITY, SPI, BRANCH 
FROM CTE_MaxSPI 
WHERE Rank_Num = 1;

-- 9. Display students having minimum SPI.
WITH CTE_MinSPI AS (
    SELECT *, DENSE_RANK() OVER (ORDER BY SPI ASC) AS Rank_Num 
    FROM Students
)
SELECT STDID, SNAME, CITY, SPI, BRANCH 
FROM CTE_MinSPI 
WHERE Rank_Num = 1;

-- 10. Display branch -wise rank of students.
WITH CTE_BranchRank AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY BRANCH ORDER BY SPI DESC) AS Branch_Rank 
    FROM Students
)
SELECT * FROM CTE_BranchRank;


-- Part – B:

-- 11. Display students SPI average belonging to Computer branch.
WITH CTE_CompAvg AS (
    SELECT AVG(SPI) AS Avg_Comp_SPI 
    FROM Students 
    WHERE BRANCH = 'COMPUTER'
)
SELECT * FROM CTE_CompAvg;

-- 12. Display students whose SPI is greater than average SPI of his/her branch.
WITH CTE_BranchAvg AS (
    SELECT BRANCH, AVG(SPI) AS Avg_SPI 
    FROM Students 
    GROUP BY BRANCH
)
SELECT S.* 
FROM Students S
JOIN CTE_BranchAvg B ON S.BRANCH = B.BRANCH
WHERE S.SPI > B.Avg_SPI;

-- 13. Display branch having more than 2 students.
WITH CTE_BranchCount AS (
    SELECT BRANCH, COUNT(*) AS Total_Students 
    FROM Students 
    GROUP BY BRANCH 
    HAVING COUNT(*) > 2
)
SELECT BRANCH FROM CTE_BranchCount;

-- 14. Display branches having average SPI between 7 and 9.
WITH CTE_AvgSPIByBranch AS (
    SELECT BRANCH, AVG(SPI) AS Avg_SPI 
    FROM Students 
    GROUP BY BRANCH 
    HAVING AVG(SPI) BETWEEN 7 AND 9
)
SELECT BRANCH, Avg_SPI FROM CTE_AvgSPIByBranch;


-- 15. Display students whose SPI is lower than overall average SPI.
WITH CTE_OverallAvg AS (
    SELECT AVG(SPI) AS Overall_Avg FROM Students
)
SELECT S.* 
FROM Students S, CTE_OverallAvg A
WHERE S.SPI < A.Overall_Avg;


-- Part – C:

-- 16. Display branches having exactly one student.
WITH CTE_BranchCount AS (
    SELECT BRANCH, COUNT(*) AS Total_Students 
    FROM Students 
    GROUP BY BRANCH 
    HAVING COUNT(*) = 1
)
SELECT BRANCH FROM CTE_BranchCount;

-- 17. Display branch having highest average SPI.
WITH CTE_AvgSPI AS (
    SELECT BRANCH, AVG(SPI) AS Avg_SPI,
           DENSE_RANK() OVER (ORDER BY AVG(SPI) DESC) AS Rank_Num
    FROM Students
    GROUP BY BRANCH
)
SELECT BRANCH, Avg_SPI 
FROM CTE_AvgSPI 
WHERE Rank_Num = 1;

-- 18. Display branch having lowest average SPI.
WITH CTE_AvgSPI AS (
    SELECT BRANCH, AVG(SPI) AS Avg_SPI,
           DENSE_RANK() OVER (ORDER BY AVG(SPI) ASC) AS Rank_Num
    FROM Students
    GROUP BY BRANCH
)
SELECT BRANCH, Avg_SPI 
FROM CTE_AvgSPI 
WHERE Rank_Num = 1;

-- 19. Display students whose SPI is lower than branch average SPI.
WITH CTE_BranchAvg AS (
    SELECT BRANCH, AVG(SPI) AS Avg_SPI 
    FROM Students 
    GROUP BY BRANCH
)
SELECT S.* 
FROM Students S
JOIN CTE_BranchAvg B ON S.BRANCH = B.BRANCH
WHERE S.SPI < B.Avg_SPI;

-- 20. Display branches having maximum number of students.
WITH CTE_StudentCount AS (
    SELECT BRANCH, COUNT(*) AS Total_Students,
           DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS Rank_Num
    FROM Students
    GROUP BY BRANCH
)
SELECT BRANCH, Total_Students 
FROM CTE_StudentCount 
WHERE Rank_Num = 1;