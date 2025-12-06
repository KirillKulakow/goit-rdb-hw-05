USE hw_2;
SELECT *, (SELECT customer_id FROM orders WHERE id = order_id) as customer_id FROM order_details;
SELECT * FROM order_details WHERE order_id IN (SELECT id FROM orders WHERE shipper_id=3);
SELECT order_id, AVG(quantity) FROM (SELECT * FROM order_details WHERE quantity > 10) as od_d GROUP BY order_id;
WITH TemporalTable AS (
	SELECT * FROM order_details WHERE quantity > 10
)
SELECT order_id, AVG(quantity) FROM TemporalTable GROUP BY order_id;

DROP FUNCTION IF EXISTS Divide;
DELIMITER //
CREATE FUNCTION Divide (first INT, second INT)
RETURNS FLOAT
DETERMINISTIC 
NO SQL
BEGIN
    DECLARE result FLOAT;
    SET result = first / second;
    RETURN result;
END //
DELIMITER ;

SELECT order_id, Divide(AVG(quantity), 2) FROM order_details GROUP BY order_id;