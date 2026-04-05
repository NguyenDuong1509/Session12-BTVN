CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    stock INT
);
CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT
);

create or replace function f_stock()
returns trigger 
language plpgsql
as $$
begin
update products
set stock = stock - new.quantity
where product_id = new.product_id;
return new;
end;
$$;

create trigger trg_check_stock
after insert 
on sales 
for each row 
execute function f_stock();

INSERT INTO products (name, stock) VALUES 
('iPhone 15', 10),      
('MacBook M3', 5),      
('AirPods Pro', 0);    

INSERT INTO sales (product_id, quantity) VALUES (1, 2);
select * from products;