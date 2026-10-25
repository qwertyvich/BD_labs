BEGIN;

-- 1. Новый клиент, его счёт и карта.
INSERT INTO client
(client_id, full_name, phone, email, registered_at)
VALUES
(100, 'Nikita Pavlov', '+79002220009',
 'nikita.lab2@example.com', '2026-10-24 10:00:00');

INSERT INTO account
(account_id, account_number, client_id, branch_id, opened_on, status)
VALUES
(100, '40817810000000000019', 100, 1, '2026-10-24', 'active');

INSERT INTO bank_card
(card_id, card_number, account_id, issued_on, expires_on)
VALUES
(100, '4276000000000018', 100, '2026-10-24', '2029-10-24');

-- 2. Завершение ожидающего перевода.
UPDATE transfer
SET status = 'completed'
WHERE transfer_id = 14 AND status = 'pending';

-- 3. Отмена переводов, ожидающих выполнения с июля.
UPDATE transfer
SET status = 'cancelled'
WHERE status = 'pending' AND transferred_at < '2026-08-01';

-- 4. Удаление карты с истёкшим сроком действия.
DELETE FROM bank_card
WHERE card_number = '4276000000000007'
  AND expires_on < '2026-10-01';

-- 5. Статус до отмены изменений и после неё.
SELECT transfer_id, status FROM transfer WHERE transfer_id = 14;

ROLLBACK;

SELECT transfer_id, status FROM transfer WHERE transfer_id = 14;