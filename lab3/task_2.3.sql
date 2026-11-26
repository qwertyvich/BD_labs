--простое представление над одной таблицей, через него редактирую только активные счета
CREATE OR REPLACE VIEW active_accounts AS
SELECT account_id,
       account_number,
       client_id,
       branch_id,
       opened_on,
       status
FROM account
WHERE status = 'active'
WITH CHECK OPTION;

BEGIN;

SELECT account_id, opened_on, status
FROM active_accounts
WHERE account_id = (SELECT MIN(account_id) FROM active_accounts);

--успешное изменение, счёт остаётся активным
UPDATE active_accounts
SET opened_on = opened_on + 1
WHERE account_id = (SELECT MIN(account_id) FROM active_accounts)
RETURNING account_id, opened_on, status;

--изменение через VIEW попало в исходную таблицу account
SELECT account_id, opened_on, status
FROM account
WHERE account_id = (SELECT MIN(account_id) FROM active_accounts);

ROLLBACK;

--отклонение изменения показываю отдельно в task_2.3_check.sql
--там ожидается ошибка WITH CHECK OPTION, данные не изменятся
