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
INSERT INTO products (name, stock) VALUES 
('iPhone 15', 10),     
('MacBook M3', 5),     
('AirPods Pro', 0);     

create or replace function f_product()
returns trigger
language plpgsql
as $$
declare v_current_stock int;
begin
	select stock into v_current_stock
	from products
	where product_id = new.product_id;
	if v_current_stock is null then
	raise exception 'Khong ton tai mat hang';
	elsif v_current_stock < new.quantity then
	raise exception 'Het hang';
	end if;
	return new;
end;
$$;

create trigger trg_check_stock 
before insert 
on sales
for each row 
execute function f_product();

insert into sales (product_id, quantity) values (1, 2); 
insert into sales (product_id, quantity) values (1, 100); 
insert into sales (product_id, quantity) values (6, 2); 