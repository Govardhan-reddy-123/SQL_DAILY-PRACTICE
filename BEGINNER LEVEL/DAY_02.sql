use companydb


-- DATE: ______________
-- SQL DAILY PRACTICE
-- LEVEL: BEGINNER


/* ==========================================
   TOPIC 1: SELECT OPERATION
   ========================================== */

-- Q1. Write a query to display all columns
-- from the employee table.

-- ANSWER:
      
         select * from EMPLOYEE




-- Q2. Write a query to display only ID, NAME,
-- AGE and SALARY from the employee table.

-- ANSWER:
           
         select id , name, age , salary from EMPLOYEE



/* ==========================================
   TOPIC 2: WHERE CONDITION
   ========================================== */

-- Q3. Display all employees whose gender is FEMALE.

--  ANSWER:

             select * from EMPLOYEE where gender='female'


-- Q4. Display employees who belong to the IT department.

-- ANSWER:
            select * from EMPLOYEE where DEPARTMENT='it'
          


-- Q5. Display employees whose salary is 50000.

-- ANSWER:
      
          select * from EMPLOYEE 
          where SALARY=50000




/* ==========================================
   TOPIC 3: TOP COMMAND
   ========================================== */

-- Q6. Display the first 3 records from the employee table.

--  ANSWER:

               select top(3) * from employee
      

/* ==========================================
   TOPIC 4: DISTINCT COMMAND
   ========================================== */

-- Q7. Display all unique department names
-- from the employee table.

--  ANSWER:
           select distinct department from EMPLOYEE


/* ==========================================
   TOPIC 5: NULL VALUES
   ========================================== */

-- Q8. Display employees whose department value is NULL.

-- ANSWER:
            
            select * from EMPLOYEE where DEPARTMENT is null



/* ==========================================
   TOPIC 6: UPDATE COMMAND
   ========================================== */

-- Q9. Update Amit's age to 31.

--  ANSWER:
   
       update employee set age=31 , where name='amit'



-- Q10. Update the city of the employee
-- whose ID is 2 to Ajmer.

--  ANSWER:
          update EMPLOYEE set CITY='ajmer' where id=2



-- Q11. Update Dinesh's department to Accounts
-- and city to Pune.

--  ANSWER:
         update EMPLOYEE set DEPARTMENT='accounts' where CITY='pune'



/* ==========================================
   TOPIC 7: TABLE CLONING
   ========================================== */

-- Q12. Create a new table named EMP
-- containing all records and columns from EMPLOYEE.

-- ANSWER:
          select * into emp from EMPLOYEE 



-- Q13. Create a new table named EMPL
-- containing only ID, NAME and AGE from EMPLOYEE.

-- ANSWER:
     
       select id, name , age into empl from EMPLOYEE

       select * from empl


-- Q14. Create a new table named EMPF
-- containing only female employees.

-- ANSWER:

           select * into empf from EMPLOYEE
           where gender ='female'

           select * from empf
/* ==========================================
   END OF DAY 02 PRACTICE
   ========================================== */
