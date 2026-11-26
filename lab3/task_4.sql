--политика обновления: месячный отчёт для аналитика обновляю каждые 30 минут
--допустимая задержка до 1 часа после фиксации перевода, включая время пересчёта
--пересчёт должен укладываться в оставшиеся 30 минут, иначе периодичность пересматриваю
--для операционной информации использую transfer_details, там нужны актуальные данные
--перед итоговым отчётом за месяц выполняю внеплановый REFRESH
--автоматизацию по заданию не делаю

BEGIN;

--сначала обычное и материализованное представления показывают одинаковые суммы
SELECT month, completed_amount FROM monthly_transfer_stats ORDER BY month;
SELECT month, completed_amount FROM monthly_transfer_stats_mv ORDER BY month;

UPDATE transfer
SET amount = amount + 100
WHERE transfer_id = (
    SELECT MIN(transfer_id) FROM transfer WHERE status = 'completed'
);

--обычное VIEW уже показывает +100, материализованное ещё хранит старую сумму
SELECT month, completed_amount FROM monthly_transfer_stats ORDER BY month;
SELECT month, completed_amount FROM monthly_transfer_stats_mv ORDER BY month;

REFRESH MATERIALIZED VIEW monthly_transfer_stats_mv;

--после REFRESH суммы снова совпали
SELECT month, completed_amount FROM monthly_transfer_stats ORDER BY month;
SELECT month, completed_amount FROM monthly_transfer_stats_mv ORDER BY month;

ROLLBACK;
--отменил и изменение перевода, и обновление материализованного представления

--проверяю, что после демонстрации оба отчёта снова соответствуют исходным данным
SELECT month, completed_amount FROM monthly_transfer_stats ORDER BY month;
SELECT month, completed_amount FROM monthly_transfer_stats_mv ORDER BY month;

--для реального обновления выполняю отдельно вне демонстрационной транзакции:
--REFRESH MATERIALIZED VIEW monthly_transfer_stats_mv;
