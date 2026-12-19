/*
DATE :- 18/12/2026
TOPICS :- ADVANCED JOINS
*/

--------------------------- ( LEFT ANTI JOIN ) --------------------------------
/*
RETURN ROWS FROM LEFT THAT HAS NO MATCH IN RIGHT 

    SYNTAX:- 
         SELECT * 
         FROM A 
         LEFT JOIN B 
         ON A.KEY = B.KEY 
         WHERE B.KEY IS NULL
*/

-- GET ALL CUSTOMERS WHO HAVENOT PLACE ANY ORDER 

SELECT 
C.id, 
C.first_name
FROM customers C 
LEFT JOIN orders O 
ON C.ID = O.customer_id
WHERE O.customer_id IS NULL

---------------------------------- ( RIGHT ANTI JOIN ) -------------------------------

/*

RETURN ROWS FROM RIGHT THAT HAS NO MATCH IN LEFT 

  SYNTAX :- 
      SELECT * 
      FROM A 
      RIGHT JOIN B 
      ON  A.KEY = B.KEY 
      WHERE A.KEY IS NULL

*/

-- GET ALL ORDERS WITHOUT MATCHING CUSTOMERS 
SELECT O.order_id , O.sales
FROM customers C
RIGHT JOIN orders O 
ON C.id = O.customer_id
WHERE C.ID IS NULL

--------------------------------- (FULL ANTI JOIN ) -----------------------------------

/*
 RETURNS ONLY ROWS THAT DONT MATCH IN EITHER TABLES 
   SYNTAX :- 
       SELECT * 
       FROM A
       FULL JOIN B
       ON A.KEY = B.KEY 
       WHERE B.KEY IS NULL 
       OR 
       A.KEY IS NULL
       
*/

-- FIND CUSTOMERS WITHOUT ORDERS AND ORDERS WITHOUT CUSTOMERS

SELECT *
FROM CUSTOMERS C
FULL JOIN ORDERS O 
ON C.id = O.customer_id
WHERE C.ID IS NULL OR O.customer_id IS NULL


SELECT *
FROM orders O 
FULL JOIN customers C
ON C.id = O.customer_id
WHERE C.ID IS NULL 
OR O.customer_id IS NULL


-- GET ALL CUSTOMERS ALONG WITH THEIR ORDERS BUT ONLY FOR CUSTOMERS WHO HAVE PLACED AN ORDER WITHOUT USING INNER JOIN 
SELECT 
    C.id,
    C.first_name
FROM customers C
LEFT JOIN orders O
ON C.id = O.customer_id
WHERE O.customer_id IS NOT NULL

-------------------------------------- (CROSS JOIN) ----------------------------------
/* 

COMBINE EVERY ROE FROM LEFT WITH EVERY ROW FROM RIGHT 
ALL POSIBLE COMBINATIONS - CARTERSIAN JOIN 
 
   SYNATX:- SELECT * 
            FROM A 
            CROSS JOIN B

*/

-- GENERATE ALL POSSIBLE COMBINATIONS OF CUSTOMERS AND ORDERS 

SELECT * 
FROM customers
CROSS JOIN orders















































