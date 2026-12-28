# Write your MySQL query statement below
SELECT P.product_id,IFNULL(ROUND(SUM(p.price*U.units)/SUM(U.units),2),0) AS average_price
FROM Prices P
LEFT JOIN UnitsSold U ON P.product_id=U.product_id
AND U.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY P.product_id;