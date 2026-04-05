CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    position VARCHAR(50)
);
CREATE TABLE employee_log (
    log_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(50),
    action_time TIMESTAMP
);
create or replace function f_update_employees()
returns trigger
language plpgsql
as $$
begin
	insert into employee_log(emp_name,action_time)
	values (new.name,current_timestamp);
	return new;
end;
$$;

create trigger trg_update_employee
after update 
on employees
for each row 
execute function f_update_employees();

INSERT INTO employees (name, position) VALUES ('Nguyen Van A', 'Developer');
UPDATE employees 
SET position = 'Senior Developer' 
WHERE name = 'Nguyen Van A';

SELECT * FROM employee_log;
