
--Количество переводов каждого статуса
SELECT status,
       COUNT(*) AS transfer_count
FROM transfer
GROUP BY status
ORDER BY status;


-- счета где суммарно перевод на >50000 
SELECT a.account_number,
       COUNT(*) AS completed_count,
       SUM(t.amount) AS total_amount
FROM transfer t
JOIN account a ON a.account_id = t.from_account_id
WHERE t.status = 'completed'
GROUP BY a.account_number
HAVING SUM(t.amount) > 50000
ORDER BY total_amount DESC;

--по месяцам вывд завершёных транз.
SELECT DATE_TRUNC('month', transferred_at) AS month, -- обрезал даты по мес.
       COUNT(*) AS completed_count,
       SUM(amount) AS total_amount,
       AVG(amount) AS average_amount
FROM transfer
WHERE status = 'completed'
GROUP BY DATE_TRUNC('month', transferred_at)
ORDER BY month;