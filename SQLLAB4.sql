	--1 ADD COLUMN STATE VARCHAR(20).

	ALTER TABLE DEPOSIT
	ADD STATE VARCHAR(50);
	SELECT * FROM DEPOSIT

	--2 ADD TWO MORE COLUMNS CITY VARCHAR(20) AND PINCODE INT.
	ALTER TABLE DEPOSIT 
	ADD CITY VARCHAR(20),
	PINCODE INT;

	--3 CHANGE THE SIZE OF CNAME COLUMN FROM VARCHAR(50) TO VARCHAR(35).
	ALTER TABLE DEPOSIT 
	ALTER COLUMN CNAME VARCHAR(35)

	--4 CHANGE DATA TYPE OF AMOUNT FROM DECIMAL TO INT
	ALTER TABLE DEPOSIT
	ALTER COLUMN AMOUNT INT;

	--5 DELETE CITY COLUMN
	ALTER TABLE DEPOSIT
	DROP COLUMN CNAME;

	--6 RENAME ACTNO TO ANO
	EXEC SP_RENAME 'DEPOSIT.ACTNO', 'ANO'

	--7 RENAME BNAME TO BRANCH_NAME
	EXEC SP_RENAME 'DEPOSIT.BNAME', 'BRANCH_NAME'

	--8 RENAME TABLE DEPOSIT TO DEPOSIT_DETAIL
	EXEC SP_RENAME 'DEPOSIT', 'DEPOSIT_DETAIL';

	--9 ADD IFSC_CODE COLUMN
	ALTER TABLE DEPOSIT_DETAIL
	ADD IFSC_CODE VARCHAR(15);

	--10 CHANGE SIZE OF BRANCH_NAME FROM VARCHAR(50) TO VARCHAR(30)
	ALTER TABLE DEPOSIT_DETAIL
	ALTER COLUMN BRANCH_NAME VARCHAR(30);

	SELECT * FROM DEPOSIT_DETAIL

	--PART B
	--1 Rename column adate to aopendate

	EXEC SP_RENAME 'DEPOSIT_DETAIL.ADATE', 'OPENDATE'

	--2 Delete column aopendate from DEPOSIT_DETAIL table.
	ALTER TABLE DEPOSIT_DETAIL 
	DROP COLUMN OPENDATE
	ALTER TABLE DEPOSIT_DETAIL
	ADD CNAME VARCHAR(50);
	--3 Rename column cname to customer_name.
	EXEC sp_rename 'DEPOSIT_DETAIL.CNAME' ,'CUSTOMER_NAME'

	--4 Add column country varchar(20).
	ALTER TABLE DEPOSIT_DETAIL
	ADD COUNTRY VARCHAR(20)

	--5 Add column account_type varchar(15).
	ALTER TABLE DEPOSIT_DETAIL
	ADD ACCOUNT_TYPE VARCHAR(15)

	--PART C 

	--1 Change data type of pincode from int to bigint
	ALTER TABLE DEPOSIT_DETAIL
	ALTER COLUMN PINCODE BIGINT

	--2 Delete column account_type.
	ALTER TABLE DEPOSIT_DETAIL
	DROP COLUMN ACCOUNT_TYPE

	--3 Rename column amount to balance.
	EXEC sp_rename 'DEPOSIT_DETAIL.AMOUNT', 'BALANCE'

	--4 Add column status varchar(10).
	ALTER TABLE DEPOSIT_DETAIL
	ADD STATUS VARCHAR(10)

	--5 Change table name deposit_detail to bank_deposit.
	EXEC sp_rename DEPOSIT_dETAIL , BANK_DEPOSIT

	SELECT * FROM BANK_DEPOSIT

	--From the table DEPOSIT perform the following queries:
	--1 Delete all the records having amount less than or equal to 3000.

	DELETE FROM BANK_DEPOSIT 
	WHERE BALANCE<=3000

	--2 Delete all the accounts of ‘BEDI’ branch customer.
	DELETE FROM BANK_DEPOSIT
	WHERE BRANCH_NAME='BEDI'

	--3 Delete all the accounts having account number greater than 102 and less than 109.
	DELETE FROM BANK_DEPOSIT 
	WHERE ANO >102 AND ANO<109


	--4 Delete all the accounts whose branch is ‘BEDI’ or ‘MADHAPAR’.
	DELETE FROM BANK_DEPOSIT 
	WHERE BRANCH_NAME='MADHAPAR'

	--5 Delete all the accounts details where amount is 8000 and account open after 1-1-2025;
	DELETE FROM BANK_DEPOSIT 
	WHERE BALANCE =8000 

	--6 Delete all the accounts whose account branch is NULL.
	DELETE FROM BANK_DEPOSIT 
	WHERE BRANCH_NAME IS NULL

	--7 Delete all the accounts details where amount is 7000 and name is CHARMI and branch is SHITAL PARK.
	DELETE FROM BANK_DEPOSIT 
	WHERE BALANCE = 7000 AND CUSTOMER_NAME='CHARMI'AND BRANCH_NAME='SHITAL PARK'

	--8 Delete all the remaining records using DELETE command
	DELETE FROM BANK_DEPOSIT
	SELECT*FROM BANK_DEPOSIT

	--9 Delete all the records of DEPOSIT table. (Use TRUNCATE)
	TRUNCATE TABLE BANK_DEPOSIT

	--10 Remove DEPOSIT table. (Use DROP)
	DROP  TABLE BANK_DEPOSIT






	--------From the table STUDENT perform the following queries:
	--1 Delete all the students whose stdid is greater than 105.
	DELETE FROM Student
	WHERE STDID >105
	SELECT * FROM Student

	--2 Delete the records whose branch is NULL and sname is not NULL.
	DELETE FROM Student
	WHERE BRANCH IS NULL AND SNAME IS NOT NULL

	--3 Delete the records whose SPI is less than 9 and city is RAJKOT.
	DELETE FROM Student
	WHERE SPI<9 AND CITY='RAJKOT'

	--4 Delete the records whose branch name is not empty.
	DELETE FROM Student
	WHERE BRANCH IS NOT NULL

	--5 Delete all the records of STUDENT table. (Use TRUNCATE)
	TRUNCATE TABLE STUDENT
	SELECT * FROM Student