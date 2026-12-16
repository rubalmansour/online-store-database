-- Reconstructed from the final coursework report, pp. 10–14.
-- Run after setup.sql in a new demo database.
SELECT * FROM Product;
UPDATE Product SET price = 250 WHERE product_id = 1;
SELECT * FROM Product;
DELETE FROM Product WHERE product_id = 2;
SELECT * FROM Product;
SELECT Customer.name, Orders.order_id
FROM Customer JOIN Orders ON Customer.customer_id = Orders.customer_id;
SELECT COUNT(order_id) FROM Orders;
SELECT AVG(price) FROM Product;
SELECT Product.name, Product.price, Category.name AS category_name
FROM Product JOIN Category ON Product.category_id = Category.category_id
WHERE Product.price < (SELECT AVG(price) FROM Product)
ORDER BY Product.price ASC;
