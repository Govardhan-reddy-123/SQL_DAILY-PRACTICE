/* 

DATE:- 07-12-2026

*/



-- ORDER EXCECUTION OF THE CODE
 
 1. FROM 
 2. SELECT 
 3. 
 3. WHERE
 4. GROUP BY 
 6. HAVING 
 5. ORDER BY 



use salesdb

-------------------------------------------------SELECT-----------------------------------------------

-- retriving all customers data 

select * from customers 

-- retriving all orders data 

select * from orders

-- retrieve each customers name, coountry , and score .

select firstname , country , score from customers -- by changing the order of column names output also changes as same as given order of columns 

/* 
CODE EXECUTIONS ORDER 
      1. IT EXCECUTES THE FROM STATEMENT 
      2. IT EXECUTES THE SELECT STATEMENT 

*/


-------------------------WHERE-----------------------------
/*

WHERE IS USED TO GET A OUTPUT BASED ON A PERTICULAR CONDITION 

*/

-- RETRIEVE THE CUSTOMERS WITH  A SCORE NOT EQUAL TO 0

SELECT * 
FROM CUSTOMERS 
WHERE SCORE !=0     -- (!=)--> THIS IS A NOT EQUAL OPERATER

-- RETRIEVE CUSTOMERS FROM GERMANY 

SELECT *
FROM CUSTOMERS
WHERE COUNTRY='GERMANY'  -- STRING VALUE SHOULD BE IN A SINGLE QOUTE 


--------------------------------------------ORDER BY --------------------------------------------------

/* 

ORDER BY IS USED TO SORT THE DATA IN TWO FORMATS ACCENDING OR DESENDING 

ASC --> LOWEST TO HIGHEST 

DESC----> HIGHEST TO LOWEST 

*/


-- RETRIVE ALL CUSTOMERS AND SORT THE RESULTS BY THE HIGHEST SCORE FIRST 

SELECT * 
FROM CUSTOMERS 
ORDER BY SCORE DESC

-- RETRIVE ALL CUSTOMERS AND SORT THE RESULTS BY THE LOWEST SCORE FIRST 

SELECT * 
FROM CUSTOMERS 
ORDER BY SCORE 

-- NASTED ORDER BY 

  /* 

    RETRIEVE ALL CUSTOMERS AND 
    SORT TH ERESULTS  BY THE COUNTRY AND THEN BY THE HIGHEST SCORE . 

 */


SELECT * 
FROM CUSTOMERS 
ORDER BY COUNTRY ASC , SCORE DESC 


-------------------------------------------------- GROUP BY ----------------------------------

/*

GROUP BY IS USED TO GROUP THE SIMILAR VALUES AND WE USE AGGRIGATIONS LIKE SUM()

*/

-- FIND THE TOTAL SCORE FOR EACH COUNTRY
SELECT 
    COUNTRY ,
    SUM(SCORE )
FROM CUSTOMERS 
GROUP BY COUNTRY


-- FIND THE TOTAL SCORE AND TOTAL NUMBER OF CUSTOMERS FOR EACH COUNTRY 
SELECT 
    COUNTRY,
    SUM(SCORE) AS TOTAL_SCORE,
    COUNT(CUSTOMERID) AS NO_OF_CUSTOMERS 
FROM CUSTOMERS 
GROUP BY COUNTRY 


-------------------------------------------HAVING-----------------------------------------

/* 

FILER DATA AFTER AGGREGATION

CAN BE USED ONLY WITH GROUP BY 

  WHERE CLOUSE EXCECUTES BEFORE THE GROUP BY COMMAND

  ORDER BY CLOUSE EXECUTES AFTER THE GROUP BY COMMAND

*/


/*

FIND THE AVERAGE SCORE FOR EACH COUNTRY CONSIDERING ONLY CUSTOMERS WITH A SCORE NOT EQUAL TO 0 
AND RETURN ONLY THOSE COUNTRIES WITH AN AVG SCORE GREATER THEN 439 

*/

SELECT
    COUNTRY , 
    AVG(SCORE) AS AVG_SCORE
FROM CUSTOMERS 
WHERE SCORE !=0
GROUP BY COUNTRY 
HAVING AVG(SCORE) > 439


------------------------------- DISTINCT -------------------------------------
/*

REMOVES DUPLICATES (REPEATED VALUES)

EACH VALUE APPEARS ONLY ONCE 

*/

-- RETURN UNIQUE LIST OF ALL COUNTRIES

SELECT DISTINCT
    COUNTRY 
FROM CUSTOMERS

-------------------------------------- TOP / LIMIT  --------------------------------------

/*

RESTRICT THE NUMBER OF ROWS RETURNRD

      EX : TOP(3) ----> IT ONLY SHOWS THE TOP 3 RECORDS

*/

-- RETRIEVE THE TOP 3 CUSTOMERS WITH THE HIGHEST SCORES

SELECT TOP(3) * 
FROM CUSTOMERS 
ORDER BY SCORE DESC

-- RETRIEVE THE TOP 2 CUSTOMERS WITH THE LOWEST SCORES

SELECT TOP 2 * 
FROM CUSTOMERS 
ORDER BY SCORE ASC

-- GET THE TWO MOST RECENT ORDERS

SELECT TOP 2 *  
FROM ORDERS
ORDER BY ORDERDATE DESC

------------------------------------- CODING ORDER VS EXECUTION ORDER----------------------------------

    CODING ORDER                                                                  EXECUTION ORDER
    ------------                                                                ------------------
   SELECT DISTINCT TOP 2                                                       1. FROM
      COL1,                                                                    2. WHERE
      SUM(COL2)                                                                3. GROUP BY 
   FROM TABLE                                                                  4. HAVING 
   WHERE COL=10                                                                5. SELECT DISTINCT                                       
   GROUP BY COL1                                                               6. ORDER BY 
   HAVING SUM(COL2)>30                                                         7. TOP 
   ORDER BY COL1 DESC                                                                                     





































SELECT * FROM CUSTOMERS



























