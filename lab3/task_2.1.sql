--представление с подробной информацией о переводах, использовал запрос из лабы 2
CREATE OR REPLACE VIEW transfer_details AS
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
JOIN client c_to ON c_to.client_id = a_to.client_id;

BEGIN;

--сумма до изменения
SELECT transfer_id, sender, recipient, amount, status
FROM transfer_details
WHERE transfer_id = (SELECT MIN(transfer_id) FROM transfer);

UPDATE transfer
SET amount = amount + 100
WHERE transfer_id = (SELECT MIN(transfer_id) FROM transfer);

--VIEW сразу показывает новую сумму, отдельно обновлять его не надо
SELECT transfer_id, sender, recipient, amount, status
FROM transfer_details
WHERE transfer_id = (SELECT MIN(transfer_id) FROM transfer);

ROLLBACK;

--вернул исходную сумму
SELECT transfer_id, amount
FROM transfer_details
WHERE transfer_id = (SELECT MIN(transfer_id) FROM transfer);
