# 1. Подготовка:
CREATE TABLE accounts (
    id INT PRIMARY KEY,
    balance DECIMAL(10, 2)
);


INSERT INTO accounts (id, balance) VALUES (1, 1000.00);
INSERT INTO accounts (id, balance) VALUES (2, 500.00);

select * from accounts;

# 2. Запуск первого сеанса:
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

START TRANSACTION;

UPDATE accounts SET balance = 1500.00 WHERE id = 1;

# 3. Запуск второго сеанса:
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT * FROM accounts WHERE id = 1;

# 4. Завершение первого сеанса:
ROLLBACK;

