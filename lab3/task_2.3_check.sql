--запускаю после task_2.3.sql; этот запрос ДОЛЖЕН завершиться ошибкой
--inactive разрешён CHECK таблицы account, но не проходит условие представления
UPDATE active_accounts
SET status = 'inactive'
WHERE account_id = (SELECT MIN(account_id) FROM active_accounts);

--ожидается: new row violates check option for view "active_accounts" (SQLSTATE 44000)
--WITH CHECK OPTION проверяет изменения через VIEW, саму таблицу он не ограничивает
