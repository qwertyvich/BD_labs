--счета, с которых не 
--выполнено ни одного исходящего перевода.

SELECT a.account_id,
       a.account_number,
       c.full_name,
       a.status
FROM account a
JOIN client c ON c.client_id = a.client_id
WHERE NOT EXISTS (
    SELECT 1
    FROM transfer t
    WHERE t.from_account_id = a.account_id
      AND t.status = 'completed'
)
ORDER BY a.account_id;