
/*
=================================================
LeetCode SQL 50
=================================================

Problem Number : 182
Problem Name   :Duplicate Emails
Difficulty     :EASY
Topic          : group by , having 

Problem Link   :https://leetcode.com/problems/duplicate-emails/

Approach: 
   1. first i observed the problem by reading , what he want and what was given 
   2. then i selected the email column to show the duplicate emails
   3. i used group by to make the count of emails that are having in a table 
   4. i used a logic to find out the duplicat emails count(email) >1 
 

=================================================
*/

-- SQL Solution

SELECT EMAIL FROM PERSON 
GROUP BY EMAIL
HAVING COUNT(EMAIL)>1


/*
=================================================
Time Complexity: 325ms

Space Complexity: 0 B (as reported by LeetCode).


Status: solved
Date: 15-12-2026
=================================================
*/

