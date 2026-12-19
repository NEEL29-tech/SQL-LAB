--1 SELECT 5 * 30 AS result;
SELECT  5 * 30 AS result;

--2 Find out the absolute value of -25, 25, -50 and 50.
SELECT ABS(-25)
SELECT ABS(25)
SELECT ABS(-50)
SELECT ABS(-25)

--3 Find smallest integer value that is greater than or equal to 25.2, 25.7 and -25.2.
SELECT 
    FLOOR(25.2)  AS value_1,
    FLOOR(25.7)  AS value_2,
    FLOOR(-25.2) AS value_3;

--4 Find largest integer value that is smaller than or equal to 25.2, 25.7 and -25.2. 
SELECT 
    CEILING(25.2)  AS value_1,
    CEILING(25.7)  AS value_2,
    CEILING(-25.2) AS value_3;

--5 Find out remainder of 5 divided 2 and 5 divided by 3. 
SELECT (5%2)
SELECT (5%3)

--6  Find out value of 3 raised to 2nd power and 4 raised 3rd power. 
SELECT POWER(3,2)
SELECT POWER(4,3)

--7 Find out the square root of 25, 30 and 50. 
SELECT SQRT(25)
SELECT SQRT(30)
SELECT SQRT(50)

--8 Find out the square of 5, 15, and 25
SELECT SQUARE(5)
SELECT SQUARE(15)
SELECT SQUARE(25)

--9 Find out the value of PI. 
SELECT PI()

--10 Find out round value of 157.732 for 2, 0 and -2 decimal points.
SELECT ROUND(157.732,2)
SELECT ROUND(157.732,0)
SELECT ROUND(157.732,-2)

--11 Find out exponential value of 2 and 3. 
SELECT EXP(2)
SELECT EXP(3)

--12 Find out logarithm having base e of 10 and 2
SELECT LOG10(2)

--13 Find logarithm base 10 of 5 and 100
SELECT LOG10(5)
SELECT LOG10(100)

--14 Find sine, cosine and tangent of 3.1415
SELECT SIN(PI())
SELECT COS(PI())
SELECT TAN(PI())

--15  Find sign of -25, 0 and 25. 
SELECT SIGN(-25)
SELECT SIGN(25)
SELECT SIGN(0)

--16 Generate random number using function
SELECT RAND()


-------------STRING FUNCTION-------
--1 Find the length of following. (I) NULL    (II) ‘   hello     ’   (III)  Blank 
SELECT LEN('')
SELECT LEN('hELLO')
SELECT LEN(NULL)

--2  Display your name in lower & upper case
SELECT LOWER('NEEL')
SELECT UPPER('neel')

--3 Display first three characters of your name.
SELECT SUBSTRING('NEEL', 1, 3);

--4 Display 3rd to 10th character of your name.
SELECT SUBSTRING('JAVASCRPIT',3,10)

--5 Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE. 
SELECT replace('abc123efg','123','XYZ')
SELECT replace('abcabcabc','c','5')

--6 Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9. 
SELECT ASCII('A')
SELECT ASCII('a')
SELECT ASCII('Z')
SELECT ASCII('z')
SELECT ASCII('0')
SELECT ASCII('9')

--7 Write a query to display character based on number 97, 65,122,90,48,57.
SELECT CHAR(97)
SELECT CHAR(65)
SELECT CHAR(122)
SELECT CHAR(90)
SELECT CHAR(48)
SELECT CHAR(57)

--8 Write a query to remove spaces from left of a given string ‘ hello world 
SELECT LTRIM('  HELLO WORLD')

--9 Write a query to remove spaces from right of a given string ‘ hello world
SELECT RTRIM('HELLO WORLD  ')

--10  Write a query to display first 4 & Last 5 characters of ‘SQL Server’. 
 SELECT 
    LEFT('SQL Server', 4)  AS First4Chars,
    RIGHT('SQL Server', 5) AS Last5Chars;

--11  Write a query to convert a string ‘1234.56’ to number (Use cast and convert function). 
SELECT CAST(1234.56 AS INT)

--12  Write a query to convert a float 10.58 to integer (Use cast and convert function).
SELECT CONVERT(DECIMAL(10,2), '1234.56') AS NumberValue


--13  Put 10 space before your name using function. 
SELECT SPACE(10) + 'NEEL AVLANI' AS FormattedName;

--14 Combine two strings using + sign as well as CONCAT (). 
SELECT CONCAT('HELLO',' ' ,'WORLD')
SELECT CONCAT('HELLO',+ 'WORLD')

--15  Find reverse of “Darshan”. 
SELECT REVERSE('DARSHAN')

--16 Repeat your name 3 times.
SELECT REPLICATE('NEEL',3)





--PART B 
 --17 Display FIRSTNAME and LASTNAME in lowercase and uppercase. 
 SELECT LOWER('NEEL')
 SELECT LOWER('AVLANI')
 SELECT LOWER('neel')
 SELECT LOWER('avlani')

 --18  Display full name by combining FIRSTNAME and LASTNAME. 
 SELECT CONCAT('NEEL' , ' ' , ' AVLANI')

 --19  Display FIRSTNAME with first 3 characters only.
 SELECT SUBSTRING('HELLO',1,3)

 --20 Display LASTNAME with last 2 characters only. 
SELECT RIGHT('AVLANI', 2);

--21 Display length of each employee’s FIRSTNAME.
SELECT LEN('HIMNISH')

--22  Display FIRSTNAME after replacing ‘A’ with ‘@’. 
SELECT REPLACE('AVLANI','A','@')


--23 isplay FIRSTNAME and LASTNAME with - between them using CONCAT.
 SELECT CONCAT('NEEL' , ' ' , ' AVLANI')



 --24  Display FIRSTNAME without first and last character. 
SELECT SUBSTRING('NEEL', 2, LEN('NEEL') - 2);

--25  Display FIRSTNAME after replacing vowels with '*'
SELECT TRANSLATE('NEEL', 'AEIOUaeiou', '**********') 

--26  Display employees where combined length of FIRSTNAME and LASTNAME is greater than 10.
SELECT * FROM EMPLOYEE
WHERE LEN(FIRSTNAME) = LEN(LASTNAME)
--COLUMN NAME CAN'T BE IN COMMA

--27    Display FIRSTNAME and its reverse. 
SELECT REVERSE('NEEL')

--28 Display employees whose FIRSTNAME and LASTNAME start with same character using LEFT
SELECT * FROM EMPLOYEE
WHERE RIGHT('DEPARTMENT',1) =RIGHT('LASTNAME',1)