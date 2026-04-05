CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50) NOT NULL,
    balance NUMERIC(12,2) NOT NULL
);
INSERT INTO accounts (account_name, balance) VALUES ('Duong', 1000.00);


BEGIN;
SELECT balance FROM accounts WHERE account_id = 1;
SELECT balance FROM accounts WHERE account_id = 1;
COMMIT;


BEGIN;
UPDATE accounts SET balance = 1500 WHERE account_id = 1;
COMMIT;
/*
-READ COMMITTED:Mức độ này chỉ đảm bảo bạn không đọc phải dữ liệu rác,
nhưng không tránh được việc dữ liệu thay đổi giữa hai lần đọc -> Xảy ra Non-Repeatable Read
-REPEATABLE READ:Mức độ này đảm bảo tính nhất quán: Dữ liệu ta đọc lần đầu sẽ được giữ nguyên
cho đến khi bạn kết thúc Transaction -> Ngăn chặn được Non-Repeatable Read
*/

/*
Cách tránh hiện tượng Non-Repeatable Read
Hiện tượng này xảy ra khi một hàng dữ liệu được đọc hai lần trong cùng một Transaction 
và giá trị thay đổi giữa hai lần đọc đó vì vậy ta nên nâng cấp mức độ cô lập lên ít nhất là
REPEATABLE READ hoặc SERIALIZABLE.
*/
