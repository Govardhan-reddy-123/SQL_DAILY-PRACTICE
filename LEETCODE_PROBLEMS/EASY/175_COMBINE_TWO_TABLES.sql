
/*
=================================================
LeetCode SQL 50
=================================================

Problem Number : 175
Problem Name   : combine two tables
Difficulty     : easy
Topic          : database

Problem Link   : https://leetcode.com/problems/combine-two-tables/

Approach:
   1. first i observed the problem statement and given example input to get understand clearly about the problem 
   2. i selected the required columns from the two tables wich are given in the statement 
   3. after that i decided to use left join wich is a perfect operation for this statement 
   4. i used a condition two make them join where the persion id equals in both tables 

 

=================================================
*/

-- SQL Solution
SELECT p.firstName,p.lastName,a.city,a.state
FROM Person AS p
LEFT JOIN Address AS a
ON p.personId = a.personId;
    


/*
=================================================
Time Complexity:452 ms 

Space Complexity: 0B (as per leetcode) 

Status: accepted
Date: 15-12-2026
=================================================
*/
