-- Подробная информация о переводах | исольлзовал transfer, account, client.
SELECT t.transfer_id,
       c_from.full_name AS sender,
       a_from.account_number AS sender_account,
       c_to.full_name AS recipient,
       a_to.account_number AS recipient_account,
       t.amount,
       t.status,
       t.transferred_at
FROM transfer t
JOIN account a_from ON a_from.account_id = t.from_account_id
JOIN client c_from ON c_from.client_id = a_from.client_id
JOIN account a_to ON a_to.account_id = t.to_account_id
JOIN client c_to ON c_to.client_id = a_to.client_id
ORDER BY t.transfer_id;

--Счета, для которых не выпущено ни одной карты
SELECT a.account_id,
       a.account_number,
       c.full_name,
       a.status
FROM account a
JOIN client c ON c.client_id = a.client_id
LEFT JOIN bank_card bc ON bc.account_id = a.account_id
WHERE bc.card_id IS NULL
ORDER BY a.account_id;

--нескольким связанным условиям
SELECT t.transfer_id,
       a_from.account_number AS sender_account,
       b_from.city AS sender_city,
       a_to.account_number AS recipient_account,
       b_to.city AS recipient_city,
       t.amount,
       t.status
FROM transfer t
JOIN account a_from ON a_from.account_id = t.from_account_id
JOIN branch b_from ON b_from.branch_id = a_from.branch_id
JOIN account a_to ON a_to.account_id = t.to_account_id
JOIN branch b_to ON b_to.branch_id = a_to.branch_id
WHERE t.status = 'completed'
  AND t.amount > 10000
  AND b_from.city = 'Kazan'
  AND b_to.city = 'Yekaterinburg'
ORDER BY t.transfer_id;