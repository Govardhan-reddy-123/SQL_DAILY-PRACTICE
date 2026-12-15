-- DATE = 08/12/2026 


----------------------------------------------------------------------------------------

                                    SECTION - A  --TECHNICAL
-----------------------------------------------------------------------------------------



-----------------------------------Q1-------------------------------------------------

Q1) Database creation
    You have joined Accenture as a Junior Data Analyst.
    Your manager asks you to create a database named CompanyDB.
    Write the SQL query to create this database.

------------------------------------ANSWER Q1----------------------------------------
create database companydb

use companydb

-----------------------------------------Q2-------------------------------------------
Q2. Table creation Create an employee table with the following columns:
   - id – Integer, Primary Key
   - name – VARCHAR(50)
   - age – Integer
   - gender – VARCHAR(40)
   - salary – Integer
   - department – VARCHAR(250)
   - city – VARCHAR(70)
   Write the complete SQL query.

------------------------------------------ANSWER Q2---------------------------------------

CREATE TABLE EMPLOYEE (
    ID INT PRIMARY KEY , 
    NAME VARCHAR(50),
    AGE INT ,
    GENDER VARCHAR(40),
    SALARY INT , 
    DEPARTMENT VARCHAR(250),
    CITY VARCHAR(70))

-------------------------------------------Q3-----------------------------------------------

Q3. Single-row insertion

Your HR department provides the following employee information:
Column           	Value
id               	101
name	           Arjun
age              	24
gender	           Male
salary	          45000
department	        IT
city	          Hyderabad
Write an SQL query to insert this employee into the employee table.

------------------------------------------ANSWER Q3-------------------------------------------------

INSERT INTO EMPLOYEE VALUES (101, 'ARJUN', 24, 'MALE' , 45000 , 'IT' , 'HYDERABAD')


----------------------------------------------Q4 ------------------------------------------------

Q4. Multiple-row insertion

Your manager provides three new employee records:
ID	Name	Age	Gender	Salary	Department	City
102	Priya	25	Female	55000	HR	Chennai
103	Kiran	27	Male	60000	IT	Bangalore
104	Sneha	23	Female	40000	Accounts	Hyderabad
Write a single SQL INSERT statement to insert all three records.


---------------------------------------------ANSWER Q4 -----------------------------------------

INSERT INTO EMPLOYEE VALUES
(102 , 'PRIYA' , 25 , 'FEMALE ' , 55000 , 'HR', 'CHENNAI') , 
(103 , 'KIRAN' , 27 , 'MALE' , 60000 , 'IT', 'BENGULORE') ,
(104 , 'SNEHA' , 23 , 'FEMALE ' , 40000 , 'ACCOUNTS', 'HYDERABAD') 


-------------------------------------------------------Q5 ------------------------------------

Q5. Partial insertion

You receive employee information, but the department and city details are not available.

Insert these two employees using only the available columns:
ID	Name	Age	Gender	Salary
105	Rahul	28	Male	50000
106	Divya	26	Female	65000
Write the SQL query.

------------------------------------------ANSWER Q5---------------------------------------

INSERT INTO EMPLOYEE (ID , NAME , AGE , GENDER , SALARY) VALUES 
(105 , 'RAHUL' , 28 , 'MALE' , 50000) , 
(106 , 'DIVYA' , 26 , 'FEMALE' , 65000)

---------------------------------------------------- Q6 -------------------------------------

Q6. Data verification
     After inserting employee records, your team leader asks you to verify whether the records have been successfully inserted.
        Write the SQL query to retrieve all records from the employee table.


------------------------------------------ ANSWER Q6 ---------------------------------

SELECT * FROM EMPLOYEE


----------------------------------- Q7 --------------------------------------

Q7. Database maintenance Your manager asks you to remove the employee table completely from the database.
   Write the SQL command to perform this operation.
   Also, write the SQL command you would use to inspect the employee table structure and data types.



----------------------------------------------- ANSWER Q7-------------------------------------------

DROP TABLE EMP

SELECT * FROM EMP 

SP_HELP EMPLOYEE














