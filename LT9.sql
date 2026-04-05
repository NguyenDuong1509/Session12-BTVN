CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    total_amount NUMERIC(12,2),
    order_date TIMESTAMP DEFAULT NOW()
);

INSERT INTO customers (name) VALUES ('Duong');
INSERT INTO products (name, price, stock) VALUES ('Chuot khong day', 200, 50);

INSERT INTO orders (customer_id, product_id, quantity) VALUES (1, 1, 10), (1, 1, 8);

--READ COMMITTED
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
COMMIT;


BEGIN;
INSERT INTO orders (customer_id, product_id, quantity) VALUES (1, 1, 12);
COMMIT;

--REPEATABLE READ
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
COMMIT;


BEGIN;
INSERT INTO orders (customer_id, product_id, quantity) VALUES (1, 1, 20);
COMMIT;

/*
-Với READ COMMITTED: Session A nhìn thấy dòng mới mà Session B vừa chèn ngay khi B thực hiện COMMIT. 
Điều này tạo ra hiện tượng Phantom Read.

-Với REPEATABLE READ: PostgreSQL sử dụng cơ chế Snapshot Isolation. 
Khi Session A bắt đầu, nó chụp ảnh toàn bộ dữ liệu. Mọi dòng mới được thêm sau đó bởi Session khác 
sẽ không xuất hiện trong các truy vấn của Session A cho đến khi A kết thúc.
*/