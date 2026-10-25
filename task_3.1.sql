


SELECT t.transfer_id,
       t.from_account_id,
       t.amount
FROM transfer t
WHERE t.status = 'completed'
  AND t.amount > (
      SELECT AVG(t2.amount)
      FROM transfer t2
      WHERE t2.from_account_id = t.from_account_id
        AND t2.status = 'completed'
  )
ORDER BY t.from_account_id, t.amount DESC;

--средняя сумма выполненных переводов некторого счёта

--Для каждого выполненного перевода рассчитываю среднюю сумму 
--выполненных переводов с того же счёта отправителя и оставляю перевод, 
--если его сумма выше этого среднего