--для каждого выполненного перевода показываю предыдущий с того же счёта
--сравниваю суммы и время, первый перевод тоже оставляю

WITH transfer_history AS (
    SELECT transfer_id,
           from_account_id,
           amount,
           transferred_at,
           LAG(amount) OVER (
               PARTITION BY from_account_id
               ORDER BY transferred_at, transfer_id
           ) AS previous_amount,
           LAG(transferred_at) OVER (
               PARTITION BY from_account_id
               ORDER BY transferred_at, transfer_id
           ) AS previous_transferred_at
    FROM transfer
    WHERE status = 'completed'
)
SELECT transfer_id,
       from_account_id,
       amount,
       previous_amount,
       amount - previous_amount AS amount_difference,
       transferred_at,
       previous_transferred_at,
       transferred_at - previous_transferred_at AS time_since_previous
FROM transfer_history
ORDER BY from_account_id, transferred_at, transfer_id;

--у первого перевода previous_amount и интервал = NULL, предыдущего события нет
--для счёта ...301: сначала 100, затем 200; разница 100, интервал 00:00:00
--transfer_id уточняет порядок, когда время совпало
