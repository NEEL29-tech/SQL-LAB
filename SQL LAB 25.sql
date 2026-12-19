--1 Implement scalar function to return "Welcome to DBMS Lab". 
CREATE FUNCTION FN_WELCOME()
RETURNS VARCHAR(50)
AS
BEGIN
    RETURN 'Welcome to DBMS Lab';
END;

SELECT DBO.FN_WELCOME() AS MESSAGE;


--2 Implement scalar function to calculate simple interest.
CREATE or alter  FUNCTION FN_SIMPLE_INT
(   @AMT DECIMAL(10,2),
    @RATE DECIMAL(4,2),
    @TIME INT
)
RETURNS DECIMAL(7,3)
AS
BEGIN
    RETURN (@AMT*@RATE*@TIME)/100 
END

SELECT DBO.FN_SIMPLE_INT (2000.2,4.2,10)



--3 Implement scalar function to find difference in days between two dates. 
CREATE OR ALTER FUNCTION FN_DIFF_DAY
(
   @STARTD DATETIME,
   @ENDD DATETIME
)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(DAY, @STARTD, @ENDD);
END;
GO

SELECT DBO.FN_DIFF_DAY('2008-12-01', '2008-12-02') AS DAYDIFF;

--4 ODD EVEN
CREATE OR ALTER FUNCTION FN_ODD_EVEN
(@NUM1 INT)
RETURNS  VARCHAR(100)
AS
BEGIN
    DECLARE @RESULT VARCHAR(100)
    IF @NUM1%2=0
        SET @RESULT = 'EVEN'

    ELSE 
        SET @RESULT ='ODD'

        RETURN @RESULT
END
SELECT DBO.FN_ODD_EVEN(20)

--5 Implement scalar function to print numbers from 1 to N. 
CREATE OR ALTER FUNCTION FN_SUM
( @N INT
)
RETURNS INT
AS
BEGIN 
    DECLARE @I INT 
    SET @I =1;
    DECLARE @SUM INT = 0 
    WHILE @I<= @N
        BEGIN
           SET @SUM = @SUM + @I
           SET  @I= @I+1
        END
        RETURN @SUM
    END

    SELECT DBO.FN_SUM(5) AS [SUM OF SERIES]
 

--6 Implement scalar function to calculate factorial of given number. 
CREATE OR ALTER FUNCTION FN_FACT
(@N INT )
RETURNS INT 
AS 
 BEGIN
    DECLARE @FACT INT = 1
    DECLARE @I INT =1;
    WHILE @I<@N
    SET @FACT = @FACT*@I
    SET @I = @I+1

    RETURN @FACT
 END 

 SELECT DBO.FN_FACT(5) AS FACTORIAL


 --7 Implement scalar function to check palindrome number. 
 CREATE OR ALTER FUNCTION FN_PALINDROME
 (@N INT)
 RETURNS VARCHAR(100)
 AS
 BEGIN
    DECLARE @ORIGINAL INT = @N
    DECLARE @REVERSE INT =0;
    WHILE @N!=0
    BEGIN
        DECLARE @DIGIT INT = @N%10;
        SET @REVERSE  =@REVERSE*10+@DIGIT;
        SET @N= @N/10
    END
    DECLARE @RESULT VARCHAR(100)
    IF @REVERSE = @ORIGINAL
    SET @RESULT='YES'

    ELSE
    SET @RESULT='NO'
    RETURN @RESULT
END

SELECT DBO.FN_PALINDROME(120)

--8 Implement scalar function to find maximum of three numbers. 
CREATE OR ALTER FUNCTION FN_MAX
( @A INT , @B INT , @C INT)
RETURNS VARCHAR(100)
AS
BEGIN
    
    DECLARE @RESULT VARCHAR(100)

    IF @A >@B AND @A>@C
    BEGIN 
        
        SET @RESULT='A'
    END

    ELSE IF @B>@A AND @B>@C
    BEGIN 
        
        SET @RESULT ='B'
    END

    ELSE

    SET @RESULT='C'


    RETURN @RESULT 
    END

    SELECT DBO.FN_MAX(10,20,30)

--9 Implement scalar function to calculate square and cube of a number. 

CREATE OR ALTER FUNCTION FN_SQ_CUBE
(@N INT)
RETURNS TABLE 
AS 
RETURN 
(
    SELECT 
        (@N * @N) AS SquareValue, 
        (@N * @N * @N) AS CubeValue
);
GO



 --10 Implement scalar function to return employee full details using EID
CREATE OR ALTER FUNCTION FN_GET_EMP_DETAILS
(@EID INT)
RETURNS VARCHAR(500)
AS
BEGIN
    DECLARE @Details VARCHAR(500);
    
    SELECT @Details = CONCAT(
        'EID: ', EID, 
        ' | Name: ', FIRSTNAME, ' ', LASTNAME, 
        ' | Dept: ', DEPARTMENT, 
        ' | Salary: ', SALARY, 
        ' | City: ', CITY, 
        ' | Gender: ', GENDER, 
        ' | Joining Year: ', YEAR
    )
    FROM EMPLOYEE
    WHERE EID = @EID;

    RETURN @Details;
END;
GO

-- How to execute:
SELECT dbo.FN_GET_EMP_DETAILS(101) AS EmployeeDetails;


 


 --11  Implement scalar function to return highest salary from a given department. 
 CREATE OR ALTER FUNCTION FN_GET_MAX_SALARY_BY_DEPT
(@DeptName VARCHAR(50))
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @MaxSalary DECIMAL(10,2);
    
    SELECT @MaxSalary = MAX(SALARY)
    FROM EMPLOYEE
    WHERE DEPARTMENT = @DeptName;

    RETURN @MaxSalary;
END;
GO


SELECT dbo.FN_GET_MAX_SALARY_BY_DEPT('IT') AS MaxSalary;



--12 Implement scalar function to count total employees in EMPLOYEE table. 

CREATE OR ALTER FUNCTION FN_GET_TOTAL_EMP_COUNT()
RETURNS INT
AS
BEGIN
    DECLARE @TotalCount INT;
    
    SELECT @TotalCount = COUNT(*)
    FROM EMPLOYEE;

    RETURN @TotalCount;
END;
GO

SELECT dbo.FN_GET_TOTAL_EMP_COUNT() AS TotalEmployees;

--13 Implement scalar function to find total experience of employee using JoiningYear. 
CREATE OR ALTER FUNCTION FN_EMP_EXP
()
RETURNS DATETIME
AS
BEGIN 
    RETURN 
END


SELECT * FROM EMPLOYEE

--14 Implement scalar function to return total number of employees in a given department.

CREATE OR ALTER FUNCTION FN_TOTAL
(@DEPARTMENT VARCHAR(100))
RETURNS INT
AS
BEGIN 
    DECLARE @EMPCOUNT INT;
    SELECT @EMPCOUNT=COUNT(*)FROM EMPLOYEE
    WHERE DEPARTMENT=@DEPARTMENT

    RETURN @EMPCOUNT
    END

    SELECT DBO.FN_TOTAL('IT')

--15. Implement scalar function to count total employees from a given city.
CREATE OR ALTER FUNCTION FN_TOTAL_CITY
(@CITY VARCHAR(100))
RETURNS INT
AS
BEGIN 
    DECLARE @EMPCOUNT INT;
    SELECT @EMPCOUNT=COUNT(*)FROM EMPLOYEE
    WHERE CITY=@CITY

    RETURN @EMPCOUNT
    END

    SELECT DBO.FN_TOTAL('SURAT')