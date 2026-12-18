USE money_tracker ;

SELECT * FROM transactions;

-- partie INSER NEW AND UPDATE IT AND DELETED

INSERT INTO transactions
(id ,amount, description, type, transaction_date, category_id)
VALUES
(31, 100, 'Test transaction', 'expense', '2026-12-16', 7);


UPDATE transactions
SET amount = 150 ,
    description = 'Updated test transaction'
WHERE id = 31;

SELECT * FROM transactions
WHERE id = 31;


DELETE FROM transactions
WHERE description = 'Updated test transaction';

--                  finalmon


--           la partie de filtrage et chercher 
SELECT * FROM transactions 
WHERE type = 'income';


SELECT * FROM transactions
WHERE type = 'expense' ;


SELECT * FROM transactions
WHERE amount > 500;



SELECT * FROM transactions
WHERE amount < 500;



SELECT * FROM transactions
WHERE transaction_date BETWEEN '2026-12-01' AND '2026-12-31';


SELECT * FROM transactions
WHERE description LIKE '%courses%';




SELECT * FROM transactions
WHERE category_id = 7;


SELECT * from transactions
ORDER BY transaction_date ASC;


SELECT * FROM transactions 
ORDER BY amount DESC LIMIT 5;

SELECT * FROM transactions
ORDER BY id DESC
LIMIT 10;


SELECT * FROM transactions 
ORDER BY amount ASC;

SELECT * FROM transactions 
ORDER BY transaction_date DESC LIMIT 10;



SELECT transactions.id 
  , transactions.amount 
  , transactions.category_id 
  , transactions.description 
  , transactions.transaction_date 
  , transactions.type,
  categories.name FROM transactions INNER JOIN categories
  ON transactions.category_id = categories.id;


--                la partie d maximon et minimon et mate

SELECT SUM(amount) AS total_income FROM transactions
WHERE type = 'income';

SELECT SUM(amount)  AS total_expense FROM transactions
WHERE type = 'expense';



SELECT 
    SUM(CASE WHEN TYPE = 'income' THEN amount ELSE 0 END)
    -
    SUM(CASE WHEN TYPE = 'expense' THEN amount ELSE 0 END)
    AS balance
    FROM transactions;


SELECT COUNT(*) AS total_transactions FROM transactions;



SELECT AVG(amount) AS average_expenses FROM transactions
WHERE type = 'expense';


SELECT MAX(amount) AS highest_expense from transactions
WHERE type = 'expense';


SELECT MIN(amount) AS lowest_expense from transactions
WHERE type = 'expense';


SELECT SUM(amount) AS  monthly_expenses FROM transactions
WHERE type = 'expense'
AND MONTH(transaction_date) = 12
AND YEAR(transaction_date) = 2026;



SELECT SUM(amount) AS monthly_income FROM transactions
WHERE type = 'income'
AND MONTH(transaction_date) = 12
AND YEAR(transaction_date) = 2026;

