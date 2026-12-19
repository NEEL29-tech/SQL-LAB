--1. Create a table valued function to display all student records.
CREATE or alter FUNCTION fn_AllStudents()
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
);


SELECT * FROM fn_AllStudents();

--2. Create a table valued function that accepts CITY and returns all students from that city.
CREATE OR ALTER FUNCTION fn_StudentsByCity
(
    @CITY VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE CITY = @CITY
);


SELECT * FROM fn_StudentsByCity('Rajkot');
--3. Create a table valued function that accepts BRANCH and returns all students of that branch.
CREATE OR ALTER FUNCTION fn_StudentsByBranch
(
    @BRANCH VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE BRANCH = @BRANCH
);

SELECT * FROM fn_StudentsByBranch('CSE');

--4. Create a table valued function that accepts SPI and returns students whose SPI is greater than entered SPI.
CREATE OR ALTER FUNCTION fn_StudentsBySPI
(
    @SPI DECIMAL(4,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE SPI > @SPI
);

SELECT * FROM fn_StudentsBySPI(8.00);

--5. Create a table valued function that accepts MIN_SPI and MAX_SPI and returns students whose SPI lies between given range.
CREATE OR ALTER FUNCTION fn_StudentsBySPIRange
(
    @MIN_SPI DECIMAL(4,2),
    @MAX_SPI DECIMAL(4,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE SPI BETWEEN @MIN_SPI AND @MAX_SPI
);


SELECT * FROM fn_StudentsBySPIRange(7.00, 9.00);

--Part – B

--6. Create a table valued function that accepts STDID and returns details of that student.
CREATE FUNCTION fn_StudentDetails
(
    @STDID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE STDID = @STDID
);

SELECT * FROM fn_StudentDetails(101);


--7. Create a table valued function that accepts CITY and returns students whose SPI is greater than 7 from that city.
CREATE OR ALTER FUNCTION fn_CityStudentsAbove7
(
    @CITY VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE CITY = @CITY
      AND SPI > 7
);

SELECT * FROM fn_CityStudentsAbove7('Rajkot');


--8. Create a table valued function that accepts BRANCH and returns students whose SPI is less than 8 from that branch.
CREATE OR ALTER  FUNCTION fn_BranchStudentsBelow8
(
    @BRANCH VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE BRANCH = @BRANCH
      AND SPI < 8
);

SELECT * FROM fn_BranchStudentsBelow8('CSE');

--9. Create a table valued function that accepts TOPN and returns top N students based on SPI.
CREATE OR ALTER  FUNCTION fn_TopNStudents
(
    @TOPN INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (@TOPN) *
    FROM STUDENTS
    ORDER BY SPI DESC
);

SELECT * FROM fn_TopNStudents(5);

--10. Create a table valued function that accepts BRANCH and returns highest SPI student from that branch.
CREATE OR ALTER FUNCTION fn_HighestSPIByBranch
(
    @BRANCH VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP 1 *
    FROM STUDENTS
    WHERE BRANCH = @BRANCH
    ORDER BY SPI DESC
);


SELECT * FROM fn_HighestSPIByBranch('CSE');


--Part – C

--11. Create a table valued function that accepts CITY and returns total students from that city.
CREATE OR ALTER FUNCTION fn_TotalStudentsByCity
(
    @CITY VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT COUNT(*) AS TotalStudents
    FROM STUDENTS
    WHERE CITY = @CITY
);

SELECT * FROM fn_TotalStudentsByCity('Rajkot');

---12. Create a table valued function that accepts BRANCH and returns students ordered by SPI in descending order.
CREATE OR ALTER FUNCTION fn_BranchStudentsBySPI
(
    @BRANCH VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM STUDENTS
    WHERE BRANCH = @BRANCH
    ORDER BY SPI DESC
);


SELECT * FROM fn_BranchStudentsBySPI('CSE');


--13. Create a table valued function that accepts CITY and returns top 3 students from that city based on SPI.
CREATE FUNCTION fn_Top3StudentsByCity
(
    @CITY VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP 3 *
    FROM STUDENTS
    WHERE CITY = @CITY
    ORDER BY SPI DESC
);


SELECT * FROM fn_Top3StudentsByCity('Rajkot');


--14. Create a table valued function that accepts STDID and returns student rank based on SPI (RANK).
CREATE FUNCTION fn_StudentRank
(
    @STDID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT STDID, SNAME, SPI,
           RANK() OVER (ORDER BY SPI DESC) AS StudentRank
    FROM STUDENTS
    WHERE STDID = @STDID
);


SELECT * FROM fn_StudentRank(101);



--15. Create a table valued function that accepts BRANCH and returns students having second highest SPI from that branch.

CREATE FUNCTION fn_SecondHighestSPIByBranch
(
    @BRANCH VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM
    (
        SELECT *,
               DENSE_RANK() OVER (ORDER BY SPI DESC) AS SPI_RANK
        FROM STUDENTS
        WHERE BRANCH = @BRANCH
    ) AS T
    WHERE SPI_RANK = 2
);

SELECT * FROM fn_SecondHighestSPIByBranch('COMPUTER');