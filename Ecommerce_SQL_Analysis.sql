SELECT * FROM customers;
SELECT * FROM customers
WHERE city = 'Hyderabad';
SELECT * FROM products
ORDER BY price DESC;

SELECT
    customers.customer_name,
    orders.order_id,
    orders.order_date
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT
    customers.customer_name,
    orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT
    customers.customer_name,
    orders.order_id
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT SUM(products.price * order_items.quantity) AS total_revenue
FROM order_items
JOIN products
ON order_items.product_id = products.product_id;

SELECT AVG(price) AS average_product_price
FROM products;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT product_name, price
FROM products
WHERE price = (SELECT MAX(price) FROM products);

SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

USE ecommerce_analysis;

CREATE OR REPLACE VIEW sales_analysis AS
SELECT
    orders.order_id,
    customers.customer_name,
    products.product_name,
    products.category,
    products.price,
    order_items.quantity,
    (products.price * order_items.quantity) AS total_amount
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN order_items
ON orders.order_id = order_items.order_id
JOIN products
ON order_items.product_id = products.product_id;

SELECT * FROM sales_analysis;

CREATE INDEX idx_customer_city
ON customers(city);

CREATE INDEX idx_customer_city
ON customers(city);

SHOW INDEX FROM customers;