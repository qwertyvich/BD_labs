


SELECT a.account_id,
       a.account_number,
       c.full_name,
       (
           SELECT COUNT(*)
           FROM transfer t
           WHERE t.from_account_id = a.account_id
             AND t.status = 'completed'
       ) AS completed_count
FROM account a
JOIN client c ON c.client_id = a.client_id
ORDER BY a.account_id;

--Подзапрос коррелированный, потому что использует ID счёта из внешнего запроса.
--Для каждого счёта он вычисляет собственное количество выполненных исходящих переводов