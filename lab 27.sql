-- 1. Create a cursor Employee_Cursor to fetch all rows from EMPLOYEE table and display them.

DECLARE Employee_Cursor CURSOR FOR
SELECT *
FROM EMPLOYEE;

OPEN Employee_Cursor;

FETCH NEXT FROM Employee_Cursor;

WHILE @@FETCH_STATUS = 0
BEGIN
    FETCH NEXT FROM Employee_Cursor;
END;

CLOSE Employee_Cursor;
DEALLOCATE Employee_Cursor;

-- 2. Create a cursor to display all female employees from EMPLOYEE table.

DECLARE Female_Cursor CURSOR FOR
SELECT *
FROM EMPLOYEE
WHERE Gender = 'Female';

OPEN Female_Cursor;

FETCH NEXT FROM Female_Cursor;

WHILE @@FETCH_STATUS = 0
BEGIN
    FETCH NEXT FROM Female_Cursor;
END;

CLOSE Female_Cursor;
DEALLOCATE Female_Cursor;

-- 3. Create a cursor Employee_Cursor_Fetch to fetch records in form of EID_FirstName_LastName.
-- Example: 101_Hetvi_Patel

DECLARE Employee_Cursor_Fetch CURSOR FOR
SELECT EID, FirstName, LastName
FROM EMPLOYEE;

DECLARE @EID INT,
        @FirstName VARCHAR(50),
        @LastName VARCHAR(50);

OPEN Employee_Cursor_Fetch;

FETCH NEXT FROM Employee_Cursor_Fetch
INTO @EID, @FirstName, @LastName;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT CONCAT(@EID, '_', @FirstName, '_', @LastName);

    FETCH NEXT FROM Employee_Cursor_Fetch
    INTO @EID, @FirstName, @LastName;
END;

CLOSE Employee_Cursor_Fetch;
DEALLOCATE Employee_Cursor_Fetch;

-- 4. Create a cursor to find and display all employees with Salary greater than 12000.

DECLARE Salary_Cursor CURSOR FOR
SELECT *
FROM EMPLOYEE
WHERE Salary > 12000;

OPEN Salary_Cursor;

FETCH NEXT FROM Salary_Cursor;

WHILE @@FETCH_STATUS = 0
BEGIN
    FETCH NEXT FROM Salary_Cursor;
END;

CLOSE Salary_Cursor;
DEALLOCATE Salary_Cursor;

-- 5. Create a cursor to display all employees who joined in year 2022 or later.

DECLARE Joining_Cursor CURSOR FOR
SELECT *
FROM EMPLOYEE
WHERE YEAR(JoiningDate) >= 2022;

OPEN Joining_Cursor;

FETCH NEXT FROM Joining_Cursor;

WHILE @@FETCH_STATUS = 0
BEGIN
    FETCH NEXT FROM Joining_Cursor;
END;

CLOSE Joining_Cursor;
DEALLOCATE Joining_Cursor;


-- 6. Create a cursor to fetch Employee Name with Department Name.
-- Example: Raj Mehta works in IT Department

DECLARE Department_Cursor CURSOR FOR
SELECT E.FirstName + ' ' + E.LastName,
       D.DepartmentName
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DeptID = D.DeptID;

DECLARE @EmployeeName VARCHAR(100),
        @DepartmentName VARCHAR(50);

OPEN Department_Cursor;

FETCH NEXT FROM Department_Cursor
INTO @EmployeeName, @DepartmentName;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @EmployeeName + ' works in ' + @DepartmentName + ' Department';

    FETCH NEXT FROM Department_Cursor
    INTO @EmployeeName, @DepartmentName;
END;

CLOSE Department_Cursor;
DEALLOCATE Department_Cursor;

-- 7. Create a cursor to update CITY as 'AHMEDABAD' for employees whose CITY value is NULL.

DECLARE City_Cursor CURSOR FOR
SELECT EID
FROM EMPLOYEE
WHERE CITY IS NULL;

DECLARE @EID INT;

OPEN City_Cursor;

FETCH NEXT FROM City_Cursor INTO @EID;

WHILE @@FETCH_STATUS = 0
BEGIN
    UPDATE EMPLOYEE
    SET CITY = 'AHMEDABAD'
    WHERE EID = @EID;

    FETCH NEXT FROM City_Cursor INTO @EID;
END;

CLOSE City_Cursor;
DEALLOCATE City_Cursor;

-- 8. Create a cursor to display Employee Name with City Name.
-- Example: Deep Patel lives in Rajkot

DECLARE Employee_City_Cursor CURSOR FOR
SELECT FirstName + ' ' + LastName,
       CITY
FROM EMPLOYEE;

DECLARE @EmployeeName VARCHAR(100),
        @City VARCHAR(50);

OPEN Employee_City_Cursor;

FETCH NEXT FROM Employee_City_Cursor
INTO @EmployeeName, @City;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @EmployeeName + ' lives in ' + @City;

    FETCH NEXT FROM Employee_City_Cursor
    INTO @EmployeeName, @City;
END;

CLOSE Employee_City_Cursor;
DEALLOCATE Employee_City_Cursor;


-- 9. Create a cursor to delete employees whose Salary is less than 5000.

DECLARE Delete_Cursor CURSOR FOR
SELECT EID
FROM EMPLOYEE
WHERE Salary < 5000;

DECLARE @EID INT;

OPEN Delete_Cursor;

FETCH NEXT FROM Delete_Cursor INTO @EID;

WHILE @@FETCH_STATUS = 0
BEGIN
    DELETE FROM EMPLOYEE
    WHERE EID = @EID;

    FETCH NEXT FROM Delete_Cursor INTO @EID;
END;

CLOSE Delete_Cursor;
DEALLOCATE Delete_Cursor;


-- 10. Create a cursor to display employees department-wise.

DECLARE DepartmentWise_Cursor CURSOR FOR
SELECT D.DepartmentName,
       E.FirstName + ' ' + E.LastName
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DeptID = D.DeptID
ORDER BY D.DepartmentName;

DECLARE @DepartmentName VARCHAR(50),
        @EmployeeName VARCHAR(100);

OPEN DepartmentWise_Cursor;

FETCH NEXT FROM DepartmentWise_Cursor
INTO @DepartmentName, @EmployeeName;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @DepartmentName + ' : ' + @EmployeeName;

    FETCH NEXT FROM DepartmentWise_Cursor
    INTO @DepartmentName, @EmployeeName;
END;

CLOSE DepartmentWise_Cursor;
DEALLOCATE DepartmentWise_Cursor;


-- 11. Create a cursor to count total employees from each department.

DECLARE DeptCount_Cursor CURSOR FOR
SELECT D.DepartmentName,
       COUNT(E.EID)
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DeptID = D.DeptID
GROUP BY D.DepartmentName;

DECLARE @DepartmentName VARCHAR(50),
        @TotalEmployees INT;

OPEN DeptCount_Cursor;

FETCH NEXT FROM DeptCount_Cursor
INTO @DepartmentName, @TotalEmployees;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @DepartmentName + ' Department = '
          + CAST(@TotalEmployees AS VARCHAR);

    FETCH NEXT FROM DeptCount_Cursor
    INTO @DepartmentName, @TotalEmployees;
END;

CLOSE DeptCount_Cursor;
DEALLOCATE DeptCount_Cursor;

-- 12. Create a cursor to display employees whose CITY starts with letter 'R'.

DECLARE CityR_Cursor CURSOR FOR
SELECT *
FROM EMPLOYEE
WHERE CITY LIKE 'R%';

OPEN CityR_Cursor;

FETCH NEXT FROM CityR_Cursor;

WHILE @@FETCH_STATUS = 0
BEGIN
    FETCH NEXT FROM CityR_Cursor;
END;

CLOSE CityR_Cursor;
DEALLOCATE CityR_Cursor;

-- 13. Create a cursor to display top 3 highest salary employees from EMPLOYEE table.

DECLARE Top3_Cursor CURSOR FOR
SELECT TOP 3 *
FROM EMPLOYEE
ORDER BY Salary DESC;

OPEN Top3_Cursor;

FETCH NEXT FROM Top3_Cursor;

WHILE @@FETCH_STATUS = 0
BEGIN
    FETCH NEXT FROM Top3_Cursor;
END;

CLOSE Top3_Cursor;
DEALLOCATE Top3_Cursor;



-- 14. Create a cursor to calculate total salary department-wise.
-- Example: IT Department total salary = 33000

DECLARE TotalSalary_Cursor CURSOR FOR
SELECT D.DepartmentName,
       SUM(E.Salary)
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DeptID = D.DeptID
GROUP BY D.DepartmentName;

DECLARE @DepartmentName VARCHAR(50),
        @TotalSalary DECIMAL(12,2);

OPEN TotalSalary_Cursor;

FETCH NEXT FROM TotalSalary_Cursor
INTO @DepartmentName, @TotalSalary;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @DepartmentName + ' Department total salary = '
          + CAST(@TotalSalary AS VARCHAR);

    FETCH NEXT FROM TotalSalary_Cursor
    INTO @DepartmentName, @TotalSalary;
END;

CLOSE TotalSalary_Cursor;
DEALLOCATE TotalSalary_Cursor;

-- 15. Create a cursor to calculate average salary city-wise.

DECLARE AvgSalary_Cursor CURSOR FOR
SELECT CITY,
       AVG(Salary)
FROM EMPLOYEE
GROUP BY CITY;

DECLARE @City VARCHAR(50),
        @AverageSalary DECIMAL(12,2);

OPEN AvgSalary_Cursor;

FETCH NEXT FROM AvgSalary_Cursor
INTO @City, @AverageSalary;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @City + ' Average Salary = '
          + CAST(@AverageSalary AS VARCHAR);

    FETCH NEXT FROM AvgSalary_Cursor
    INTO @City, @AverageSalary;
END;

CLOSE AvgSalary_Cursor;
DEALLOCATE AvgSalary_Cursor;

-- 16. Create a cursor to display employee experience using JOININGYEAR.
-- Example: Raj Mehta has experience = 4 years

DECLARE Experience_Cursor CURSOR FOR
SELECT FirstName + ' ' + LastName,
       YEAR(GETDATE()) - JoiningYear
FROM EMPLOYEE;

DECLARE @EmployeeName VARCHAR(100),
        @Experience INT;

OPEN Experience_Cursor;

FETCH NEXT FROM Experience_Cursor
INTO @EmployeeName, @Experience;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @EmployeeName + ' has experience = '
          + CAST(@Experience AS VARCHAR) + ' years';

    FETCH NEXT FROM Experience_Cursor
    INTO @EmployeeName, @Experience;
END;

CLOSE Experience_Cursor;
DEALLOCATE Experience_Cursor;

-- 17. Create a cursor to display employee full name with annual salary.
-- Example: Hetvi Patel annual salary = 144000

DECLARE AnnualSalary_Cursor CURSOR FOR
SELECT FirstName + ' ' + LastName,
       Salary * 12
FROM EMPLOYEE;

DECLARE @EmployeeName VARCHAR(100),
        @AnnualSalary DECIMAL(12,2);

OPEN AnnualSalary_Cursor;

FETCH NEXT FROM AnnualSalary_Cursor
INTO @EmployeeName, @AnnualSalary;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @EmployeeName + ' annual salary = '
          + CAST(@AnnualSalary AS VARCHAR);

    FETCH NEXT FROM AnnualSalary_Cursor
    INTO @EmployeeName, @AnnualSalary;
END;

CLOSE AnnualSalary_Cursor;
DEALLOCATE AnnualSalary_Cursor;

-- 18. Create a cursor to calculate total male and female employees separately.

DECLARE Gender_Cursor CURSOR FOR
SELECT Gender, COUNT(*)
FROM EMPLOYEE
GROUP BY Gender;

DECLARE @Gender VARCHAR(20),
        @TotalEmployees INT;

OPEN Gender_Cursor;

FETCH NEXT FROM Gender_Cursor
INTO @Gender, @TotalEmployees;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @Gender + ' Employees = '
          + CAST(@TotalEmployees AS VARCHAR);

    FETCH NEXT FROM Gender_Cursor
    INTO @Gender, @TotalEmployees;
END;

CLOSE Gender_Cursor;
DEALLOCATE Gender_Cursor;


-- 19. Create a cursor to display employees whose salary is greater than department average salary.

DECLARE SalaryAverage_Cursor CURSOR FOR
SELECT E.FirstName + ' ' + E.LastName,
       E.Salary,
       D.DepartmentName
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DeptID = D.DeptID
WHERE E.Salary >
(
    SELECT AVG(E2.Salary)
    FROM EMPLOYEE E2
    WHERE E2.DeptID = E.DeptID
);

DECLARE @EmployeeName VARCHAR(100),
        @Salary DECIMAL(12,2),
        @DepartmentName VARCHAR(50);

OPEN SalaryAverage_Cursor;

FETCH NEXT FROM SalaryAverage_Cursor
INTO @EmployeeName, @Salary, @DepartmentName;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT @EmployeeName + ' - Salary = '
          + CAST(@Salary AS VARCHAR)
          + ' - ' + @DepartmentName;

    FETCH NEXT FROM SalaryAverage_Cursor
    INTO @EmployeeName, @Salary, @DepartmentName;
END;

CLOSE SalaryAverage_Cursor;
DEALLOCATE SalaryAverage_Cursor;


-- 20. Create a cursor to transfer all employees from ADMIN department to HR department.

DECLARE Transfer_Cursor CURSOR FOR
SELECT E.EID
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DeptID = D.DeptID
WHERE D.DepartmentName = 'ADMIN';

DECLARE @EID INT,
        @HRDeptID INT;

SELECT @HRDeptID = DeptID
FROM DEPARTMENT
WHERE DepartmentName = 'HR';

OPEN Transfer_Cursor;

FETCH NEXT FROM Transfer_Cursor INTO @EID;

WHILE @@FETCH_STATUS = 0
BEGIN
    UPDATE EMPLOYEE
    SET DeptID = @HRDeptID
    WHERE EID = @EID;

    FETCH NEXT FROM Transfer_Cursor INTO @EID;
END;

CLOSE Transfer_Cursor;
DEALLOCATE Transfer_Cursor;