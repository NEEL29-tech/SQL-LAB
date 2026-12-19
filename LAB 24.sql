--1 . Create a stored procedure to generate department-wise salary statistics like total salary, average salary, minimum salary, and maximum salary. (User enter only department name) 
SELECT * FROM EMPLOYEE
CREATE OR ALTER PROC PR_DEPARTMENT_SAL
	@DEPARTMENT VARCHAR(100)
	AS
	BEGIN
	SELECT 
		DEPARTMENT,
		SUM(SALARY) AS TOTAL_SAL,
		MAX(SALARY) AS MAX_SAL,
		MIN(SALARY) AS MIN_SAL,
		AVG(SALARY) AS AVG_SAL
	FROM EMPLOYEE
		WHERE DEPARTMENT=@DEPARTMENT
		GROUP BY DEPARTMENT
	END

	EXEC PR_DEPARTMENT_SAL @DEPARTMENT='ADMIN'



--2 Create a stored procedure that accepts a joining year and displays employees who joined that ye
	CREATE OR ALTER PROC PR_YEAR
		@YEAR INT 
		AS
		BEGIN 
			SELECT * FROM EMPLOYEE
			WHERE YEAR= @YEAR
		END
		EXEC PR_YEAR @YEAR=2025


--3 Create a stored procedure for dynamic employee search using parameters (User may enter partial city name)
CREATE OR ALTER PROC PR_CITY
	@CITY VARCHAR(100)
	AS
	BEGIN
		SELECT * FROM EMPLOYEE
		WHERE CITY LIKE '%'+@CITY+'%'
	END
	EXEC PR_CITY @CITY='RAJ'

--4Create a stored procedure that accepts a salary amount and displays employees earning more than the entered salary.
	CREATE OR ALTER PROC PR_SAL_AMT
	 @SALARY DECIMAL(8,2)
	 AS
	 BEGIN 
		SELECT * FROM EMPLOYEE
		WHERE SALARY>@SALARY
	 END

	 EXEC PR_SAL_AMT @SALARY=12000.00

	 SELECT * FROM EMPLOYEE

--5 Create a stored procedure to display top N highest paid employees from each department (Value of N is entered by user)
	
	CREATE OR ALTER PROC PR_HIGHEST_PAID
    @N INT
AS
BEGIN
    SET NOCOUNT ON;

    WITH RANKEDEMPLOYEES AS (
        SELECT 
            *,
            DENSE_RANK() OVER(PARTITION BY DEPARTMENT ORDER BY SALARY DESC) AS SALARYRANK
        FROM 
            EMPLOYEE
    )
    SELECT 
        *
    FROM 
        RANKEDEMPLOYEES
    WHERE 
        SALARYRANK <= @N;
END;
	EXEC PR_HIGHEST_PAID @N=3
	
--6 Create a stored procedure to increase salary department-wise by a given percentage. (User Enter Department Name and %, e.g. Computer 10) 
CREATE PROCEDURE PR_IncreaseSalaryByDepartment
    @DepartmentName VARCHAR(50),
    @Percentage DECIMAL(5, 2)
AS
BEGIN
    SET NOCOUNT ON;

    -- Update 
    UPDATE EMPLOYEE
    SET SALARY = SALARY + (SALARY * @Percentage / 100.0)
    WHERE DEPARTMENT = @DepartmentName;

   
    SELECT 
		EID,
        FIRSTNAME,
        LASTNAME,
        DEPARTMENT,
        SALARY AS Updated_Salary
    FROM 
        EMPLOYEE
    WHERE 
        DEPARTMENT = @DepartmentName;
END;

EXEC PR_IncreaseSalaryByDepartment 'ADMIN', 10.2

SELECT * FROM EMPLOYEE

--7 Create a stored procedure to display employees having experience greater than or equal to the entered years.

CREATE PROCEDURE PR_GetEmployeesByExperience
    @MinYears INT
AS
BEGIN
    SELECT * 
    FROM EMPLOYEE
    WHERE (YEAR(GETDATE()) - YEAR) >= @MinYears;
END;
GO


-- Example execution:
-- EXEC PR_GetEmployeesByExperience 3;

--8 Create a stored procedure that accepts a number as input and displays details of the last N employees who joined the organization.
CREATE PROCEDURE PR_GetLastNJoinedEmployees
    @N INT
AS
BEGIN
    SELECT TOP (@N) *
    FROM EMPLOYEE
    ORDER BY YEAR DESC, EID DESC;
END;
GO

-- Example execution:
-- EXEC PR_GetLastNJoinedEmployees 5;


SELECT * FROM AUTHOR
SELECT * FROM BOOK
SELECT * FROM PUBLISHER


--9 Create a stored procedure that accepts an author name and displays all books written by that author. 
CREATE OR ALTER PROC PR_AUTH
    @AUTHNAME VARCHAR(100)
AS
BEGIN 
    SELECT 
        A.AUTHORNAME, 
        B.TITLE 
    FROM AUTHOR A
    JOIN BOOK B
        ON A.AUTHORID = B.AUTHORID
    WHERE A.AUTHORNAME = @AUTHNAME;
END;
GO

-- Execution:
EXEC PR_AUTH @AUTHNAME = 'CHETAN BHAGAT';

--10 Create a stored procedure that accepts a publication year and displays books published after that year
CREATE OR ALTER PROC PR_Books_After_Year
    @PubYear INT
AS
BEGIN
    SELECT *
    FROM BOOK
    WHERE PUBLICATIONYEAR > @PubYear;
END;
GO

EXEC PR_Books_After_Year 2012;

--11  Create a stored procedure that accepts a country name and displays all authors from that country with their books.
CREATE OR ALTER PROC PR_Authors_By_Country
    @CountryName VARCHAR(100)
AS
BEGIN
    SELECT 
        A.AUTHORID, 
        A.AUTHORNAME, 
        A.COUNTRY, 
        B.BOOKID, 
        B.TITLE 
    FROM AUTHOR A
    LEFT JOIN BOOK B 
        ON A.AUTHORID = B.AUTHORID
    WHERE A.COUNTRY = @CountryName;
END;
GO

-- Example execution:
-- EXEC PR_Authors_By_Country 'India';

--12 Create a stored procedure that accepts a number as input and displays the top N most expensive books with author and publisher details. 
CREATE OR ALTER PROC PR_Top_N_Expensive_Books
    @N INT
AS
BEGIN
    SELECT TOP (@N) 
        B.BOOKID,
        B.TITLE,
        B.PRICE,
        A.AUTHORNAME,
        P.PUBLISHERNAME
    FROM BOOK B
    LEFT JOIN AUTHOR A 
        ON B.AUTHORID = A.AUTHORID
    LEFT JOIN PUBLISHER P 
        ON B.PUBLISHERID = P.PUBLISHERID
    ORDER BY B.PRICE DESC;
END;
GO

-- Example execution:
-- EXEC PR_Top_N_Expensive_Books 5;

--13  Create a stored procedure that accepts a publisher name and displays the total number of books published by that publisher. 
CREATE PROCEDURE GetBooksByPublisher
    @PublisherName VARCHAR(100)
AS
BEGIN
    SELECT 
        @PublisherName AS PublisherName,
        COUNT(*) AS TotalBooks
    FROM Books
    WHERE PublisherName = @PublisherName;
END;

--14  Create a stored procedure that accepts a price range (Min Price Max Price) and displays books whose prices fall within that range.

CREATE PROCEDURE GetBooksByPriceRange
    @MinPrice DECIMAL(10,2),
    @MaxPrice DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM Books
    WHERE Price BETWEEN @MinPrice AND @MaxPrice;
END;


--15 Create a stored procedure that accepts an author ID and deletes all books written by that author

CREATE PROCEDURE DeleteBooksByAuthor
    @AuthorID INT
AS
BEGIN
    DELETE FROM Books
    WHERE AuthorID = @AuthorID;
END;

