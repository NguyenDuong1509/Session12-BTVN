CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50),
    balance NUMERIC
);
INSERT INTO accounts (account_name, balance) 
VALUES ('Anh', 1000), 
       ('Binh', 500);
DO $$
DECLARE 
    sender_id INT := 1;      
    receiver_id INT := 2;    
    amount NUMERIC := 200;  
    current_balance NUMERIC;
BEGIN
    SELECT balance INTO current_balance 
	FROM accounts 
	WHERE account_id = sender_id;
    IF current_balance >= amount THEN
        UPDATE accounts SET balance = balance - amount WHERE account_id = sender_id;
        UPDATE accounts SET balance = balance + amount WHERE account_id = receiver_id;
        RAISE NOTICE 'Giao dịch thành công';
    ELSE
    RAISE EXCEPTION 'Số dư không đủ! Thực hiện ROLLBACK';
    END IF;
EXCEPTION WHEN OTHERS THEN
    RAISE NOTICE 'Đã xảy ra lỗi:';
END $$;	   

SELECT * FROM accounts;