SELECT * FROM STUDENTS



-- 1. INSERT Procedures: Create stored procedures to insert records into STUDENTS tables (SP_INSERT_STUDENT)
GO
CREATE PROCEDURE SP_INSERT_STUDENT
    @STDID INT,
    @SNAME VARCHAR(50),
    @CITY VARCHAR(50),
    @SPI DECIMAL(4,2),
    @BRANCH VARCHAR(50)
AS
BEGIN
    INSERT INTO STUDENTS (STDID, SNAME, CITY, SPI, BRANCH)
    VALUES (@STDID, @SNAME, @CITY, @SPI, @BRANCH);
END;
GO

-- Execution examples for Question 1:
-- EXEC SP_INSERT_STUDENT 115, 'PUSHTI', 'RAJKOT', 9.48, 'COMPUTER';
-- EXEC SP_INSERT_STUDENT 116, 'NIKUNJ', 'SURAT', 8.80, 'CHEMICAL';


-- 2. INSERT Procedures: Create stored procedures to insert records into DEPOSIT tables (SP_INSERT_DEPOSIT)
GO
CREATE PROCEDURE SP_INSERT_DEPOSIT
    @ACTNO INT,
    @CNAME VARCHAR(50),
    @BNAME VARCHAR(50),
    @AMOUNT DECIMAL(8,2),
    @ADATE DATETIME
AS
BEGIN
    INSERT INTO DEPOSIT (ACTNO, CNAME, BNAME, AMOUNT, ADATE)
    VALUES (@ACTNO, @CNAME, @BNAME, @AMOUNT, @ADATE);
END;
GO

-- Execution examples for Question 2:
-- EXEC SP_INSERT_DEPOSIT 118, 'HEMENT', 'BEDI', 16000, '2025-05-05';
-- EXEC SP_INSERT_DEPOSIT 119, 'RAVI', 'MAVDI', 24000, '2024-07-09';


-- 3. UPDATE Procedures: Create stored procedure SP_UPDATE_STUDENT to update Branch in STUDENTS table. (Update using studentID)
GO
CREATE PROCEDURE SP_UPDATE_STUDENT
    @STDID INT,
    @BRANCH VARCHAR(50)
AS
BEGIN
    UPDATE STUDENTS
    SET BRANCH = @BRANCH
    WHERE STDID = @STDID;
END;
GO

-- Execution examples for Question 3:
-- EXEC SP_UPDATE_STUDENT 115, 'ELECTRICAL';
-- EXEC SP_UPDATE_STUDENT 116, 'MECHANICAL';


-- 4. DELETE Procedures: Create stored procedure SP_DELETE_STUDENT to delete records from STUDENTS where Student Name is RAVI.
GO
CREATE PROCEDURE SP_DELETE_STUDENT
AS
BEGIN
    DELETE FROM STUDENTS
    WHERE SNAME = 'RAVI';
END;
GO

-- Execution example for Question 4:
-- EXEC SP_DELETE_STUDENT;


-- 5. SELECT BY PRIMARY KEY: Create stored procedures to select records by primary key (SP_SELECT_STUDENT_BY_ID) from STUDENTS table. (Display All Columns)
GO
CREATE PROCEDURE SP_SELECT_STUDENT_BY_ID
    @STDID INT
AS
BEGIN
    SELECT * 
    FROM STUDENTS
    WHERE STDID = @STDID;
END;
GO

-- Execution example for Question 5:
-- EXEC SP_SELECT_STUDENT_BY_ID 101;


-- 6. Create a stored procedure that shows details of the first 5 students ordered by SPI (Highest First).
GO
CREATE PROCEDURE SP_GET_TOP_5_STUDENTS_BY_SPI
AS
BEGIN
    SELECT TOP 5 *
    FROM STUDENTS
    ORDER BY SPI DESC;
END;
GO

-- Execution example for Question 6:
-- EXEC SP_GET_TOP_5_STUDENTS_BY_SPI;



-- ============================================================================
-- Part - B: EMPLOYEE Stored Procedures
-- ============================================================================

-- 7. Create a stored procedure which displays all employee details.
GO
CREATE PROCEDURE SP_GET_ALL_EMPLOYEES
AS
BEGIN
    SELECT * 
    FROM EMPLOYEE;
END;
GO

-- Execution example for Question 7:
-- EXEC SP_GET_ALL_EMPLOYEES;


-- 8. Create a stored procedure that takes department name as input and returns all the employee in that department.
GO
CREATE PROCEDURE SP_GET_EMPLOYEES_BY_DEPT
    @DEPARTMENT VARCHAR(50)
AS
BEGIN
    SELECT * 
    FROM EMPLOYEE
    WHERE DEPARTMENT = @DEPARTMENT;
END;
GO

-- Execution example for Question 8:
-- EXEC SP_GET_EMPLOYEES_BY_DEPT 'IT';



-- ============================================================================
-- Part - C: Advanced EMPLOYEE Stored Procedures
-- ============================================================================

-- 9. Create a stored procedure which displays department-wise maximum, minimum, and average salary of employee.
GO
CREATE PROCEDURE SP_DEPT_WISE_SALARY_STATS
AS
BEGIN
    SELECT 
        DEPARTMENT,
        MAX(SALARY) AS Maximum_Salary,
        MIN(SALARY) AS Minimum_Salary,
        AVG(SALARY) AS Average_Salary
    FROM EMPLOYEE
    GROUP BY DEPARTMENT;
END;
GO

-- Execution example for Question 9:
-- EXEC SP_DEPT_WISE_SALARY_STATS;


-- 10. Create a stored procedure that accepts department name as parameter and returns total salary of their department.
GO
CREATE PROCEDURE SP_GET_DEPT_TOTAL_SALARY
    @DEPARTMENT VARCHAR(50),
    @TotalSalary DECIMAL(10,2) OUTPUT
AS
BEGIN
    SELECT @TotalSalary = SUM(SALARY)
    FROM EMPLOYEE
    WHERE DEPARTMENT = @DEPARTMENT;
END;
GO

-- Execution example for Question 10:
-- DECLARE @Total DECIMAL(10,2);
-- EXEC SP_GET_DEPT_TOTAL_SALARY 'IT', @Total OUTPUT;
-- SELECT @Total AS Department_Total_Salary;