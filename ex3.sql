CREATE TABLE products (
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100),
stock INT,
price NUMERIC(10,2)
);

CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
customer_name VARCHAR(100),
total_amount NUMERIC (10,2),
created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE order_items (
order_item_id SERIAL PRIMARY KEY,
order_id INT REFERENCES orders (order_id),
product_id INT REFERENCES products (product_id),
quantity INT,
subtotal NUMERIC(10,2)
);

INSERT INTO products (product_name, stock, price) VALUES
('IPhone 15', 10, 20000000.00),
('Samsung S23', 8, 15000000.00),
('AirPods Pro', 20, 5000000.00),
('MacBook M3', 3, 40000000.00),
('iPad Pro', 7, 25000000.00);
--------------
select * from products

BEGIN;

DO $$
BEGIN
    IF (SELECT stock FROM products WHERE product_id = 1) < 2 THEN
        RAISE EXCEPTION 'Sản phẩm 1 không đủ hàng';
    END IF;

    IF (SELECT stock FROM products WHERE product_id = 2) < 1 THEN
        RAISE EXCEPTION 'Sản phẩm 2 không đủ hàng';
    END IF;
END $$;

INSERT INTO orders (customer_name, total_amount)
VALUES ('Nguyen Van A', 0);

UPDATE products
SET stock = stock - 2
WHERE product_id = 1;

UPDATE products
SET stock = stock - 1
WHERE product_id = 2;

INSERT INTO order_items (order_id, product_id, quantity, subtotal)
SELECT 1, product_id, 2, price * 2
FROM products WHERE product_id = 1;

INSERT INTO order_items (order_id, product_id, quantity, subtotal)
SELECT 1, product_id, 1, price
FROM products WHERE product_id = 2;

UPDATE orders
SET total_amount = (
    SELECT SUM(subtotal)
    FROM order_items
    WHERE order_id = 1
)
WHERE order_id = 1;
commit;
---------------------
rollback
