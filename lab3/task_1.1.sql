--рейтинг счетов внутри каждого отделения по сумме выполненных исходящих переводов
--счета без переводов тоже должны остаться, одинаковая сумма = одинаковое место

WITH account_stats AS (
    SELECT a.account_id,
           a.account_number,
           a.branch_id,
           b.branch_code,
           c.full_name,
           COUNT(t.transfer_id) AS completed_count,
           COALESCE(SUM(t.amount), 0) AS completed_amount
    FROM account a
    JOIN branch b ON b.branch_id = a.branch_id
    JOIN client c ON c.client_id = a.client_id
    LEFT JOIN transfer t ON t.from_account_id = a.account_id
                       AND t.status = 'completed' --в ON, чтобы не потерять счета без переводов
    GROUP BY a.account_id, a.account_number, a.branch_id, b.branch_code, c.full_name
)
SELECT account_id,
       account_number,
       branch_code,
       full_name,
       completed_count,
       completed_amount,
       RANK() OVER (
           PARTITION BY branch_id
           ORDER BY completed_amount DESC
       ) AS account_rank
       --рейтинг считаю отдельно в каждом отделении
FROM account_stats
ORDER BY branch_id, account_rank, account_id;

--для TMS-LAB3: 300, 300, 100, 0 -> места 1, 1, 3, 4
--account_id не добавляю внутрь RANK, иначе равные суммы получат разные места
