--какую долю составляет каждый выполненный перевод от общей суммы по счёту
--каждый перевод остаётся отдельной строкой, GROUP BY здесь не нужен

WITH transfer_totals AS (
    SELECT transfer_id,
           from_account_id,
           amount,
           SUM(amount) OVER (
               PARTITION BY from_account_id
           ) AS account_total
    FROM transfer
    WHERE status = 'completed'
)
SELECT transfer_id,
       from_account_id,
       amount,
       account_total,
       ROUND(100.0 * amount / NULLIF(account_total, 0), 2) AS amount_percent
       --общая сумма повторяется рядом с каждым переводом, долю округляю до сотых
FROM transfer_totals
ORDER BY from_account_id, transfer_id;

--для счёта ...301: 100 из 300 = 33.33%, 200 из 300 = 66.67%
--ORDER BY внутри OVER не ставлю, нужна сумма по всему счёту
