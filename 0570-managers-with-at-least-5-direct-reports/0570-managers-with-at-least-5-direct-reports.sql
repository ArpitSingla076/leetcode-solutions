# Write your MySQL query statement below
# e1:employee
# e2:manager

SELECT e2.name
FROM Employee e1
JOIN Employee e2 ON e1.managerId=e2.id
GROUP BY e2.name,e2.id
HAVING COUNT(*)>=5;    