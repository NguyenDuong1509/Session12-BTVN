CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    total_amount NUMERIC(10,2)
);
CREATE TABLE order_log (
    log_id SERIAL PRIMARY KEY,
    order_id INT,
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (name, price, stock) VALUES ('Laptop Dell', 1500.00, 10);

DO $$
DECLARE 
    target_product_id INT := 1; 
    buy_quantity INT := 5;         
    current_stock INT;
    new_order_id INT;
    product_price NUMERIC;
BEGIN
    SELECT stock, price INTO current_stock, product_price 
    FROM products WHERE product_id = target_product_id;
    IF current_stock >= buy_quantity THEN
        INSERT INTO orders (product_id, quantity, total_amount)
        VALUES (target_product_id, buy_quantity, product_price * buy_quantity)
        RETURNING order_id INTO new_order_id;
        UPDATE products 
        SET stock = stock - buy_quantity 
        WHERE product_id = target_product_id;
        INSERT INTO order_log (order_id) VALUES (new_order_id);
        RAISE NOTICE 'Dat hang thanh cong';
    ELSE
        RAISE EXCEPTION 'Giao dich bi huy: Khong du hang ton kho';
    END IF;

EXCEPTION WHEN OTHERS THEN
    RAISE NOTICE 'ROLLBACK:';
END $$;

SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_log;