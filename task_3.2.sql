--ищу клиентов, у которых есть хотя бы один 
--выполненный исходящий перевод на сумму больше 10 000.

SELECT c.client_id,
       c.full_name
FROM client c
WHERE EXISTS (
    SELECT 1
    FROM account a
    JOIN transfer t ON t.from_account_id = a.account_id
    WHERE a.client_id = c.client_id
      AND t.status = 'completed'
      AND t.amount > 10000
)
ORDER BY c.client_id;