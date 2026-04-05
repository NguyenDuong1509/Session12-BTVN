create table customers (
	customer_id serial primary key,
	name varchar(50),
	email varchar(50)
);
create table customer_log (
	log_id serial primary key,
	customer_name varchar(50),
	action_time Timestamp
);

Create or replace function f_insert_customer()
returns trigger
language plpgsql
as $$
begin
	insert into customer_log(customer_name, action_time)
	values (new.customer_name,now());
end;
$$;

create trigger trg_after_insert_customer
after insert 
on customer_log
for each row
execute function f_insert_customer();

INSERT INTO customers (name, email) VALUES ('Nguyen Van A', 'a@gmail.com');

select* from customers;