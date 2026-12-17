/*

DATE:- 17/12/2026

TOPIC :- DML (DATA MANIPULATION LANGUAGE )

*/


--------------------------------------------INSERT----------------------------------------

/*

IT IS USED TO INSERT THE VALUES INTO THE TABLE MANUALLY

   EX SYNTAX:- INSERT INTO TABLE_NAME (COLUM1 , COLUMN2..ETC) VALUES (VALUE1 , VALUE2 , VALUE3,....)

NOTE :- NO OF GIVEN VALUES MUST MATCH THE NO OF COLUMNS 
*/


INSERT INTO customers( ID , first_name , country , score)
VALUES 
(6, 'ANNA', 'USA', NULL),
(7, 'SAM' , NULL, 100)

GO 

SELECT * FROM customers


-------------------------------------------INSERTING INO ANOTHER TABLE --------------------------------------

-- INSERT DATA FROM 'CUSTOMERS' INTO PERSONS

INSERT INTO PERSONS ( ID, PERSON_NAME , BIRTH_DATE ,PHONE)
SELECT 
ID ,
FIRST_NAME , 
NULL, 
'UNKOWN'
FROM customers

GO

SELECT * 
FROM PERSONS


------------------------------------------------ UPDATE ------------------------------------

/* 

UPDATE IS USED TO CHANGE THE DATA IS ALREADY EXISTING IN THE TABLE 
      EX SYNTAX:-
            UPDATE TABLE_NAME
            SET COL1 = VAL1,
                COL2 = VAL2 
            WHERE <CONDITION>
*/

-- CHANGE THE SCORE OF THE CUSTOMER 6 TO 0 

UPDATE CUSTOMERS
SET SCORE= 0 
WHERE ID=6

-- CHANGE THE SCORE OF CUSTOMER WITH ID 10 TO 0 AND AND UPDATE THE COUNTRY TO UK

UPDATE customers
SET SCORE =0 
WHERE SCORE IS NULL 


----------------------------------------------------DELETE----------------------------------------------------

/* 

IT IS USED TO DELETE THE DATA INSIDE THE TABLE BASED ON SPECIFIC CONDITION

*/

-- DELETE ALL CUSTOMERS WITH AN ID GREATER THEN 5 .

DELETE FROM customers
WHERE ID >5

-- DELETE ALL DATA FROM TABLE PERSON 
    /*
      TRUNCATE DELETES THE DATA BUT IT KEEPS THE STRUCTURE OF TABLE SAME 
      IT ONLY DELETE THE DATA 
      TRUCATE IS FASTER THEN THE DELETE 
   */

TRUNCATE TABLE PERSONS

SELECT * FROM PERSONS





















