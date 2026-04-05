create table orders(
	order_id serial primary key,
	product_id int references products(product_id),
	quantity int,
	total_amount numeric
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price NUMERIC(10, 2) NOT NULL
);
INSERT INTO products (product_name, price) VALUES 
('Laptop', 1500.00),
('Mouse', 25.50),
('Keyboard', 50.00);

create or replace function f_total_amount()
returns trigger
language plpgsql
as $$
begin
	select price * new.quantity into new.total_amount
	from products
	where product_id = new.product_id;
	return new;
end;
$$;

create or replace trigger trg_total_amount
before insert 
on orders
for each row
execute function f_total_amount();

INSERT INTO orders (product_id, quantity) VALUES (1, 2); 
INSERT INTO orders (product_id, quantity) VALUES (2, 10);

SELECT * FROM orders;
