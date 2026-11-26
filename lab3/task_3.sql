--месячный отчёт храню в готовом виде, чтобы при каждом чтении не группировать переводы
--для управленческой статистики допустима задержка, для проведения переводов такой отчёт не использую
CREATE MATERIALIZED VIEW IF NOT EXISTS monthly_transfer_stats_mv AS
SELECT month,
       total_count,
       completed_count,
       pending_count,
       cancelled_count,
       completed_amount,
       completed_percent
FROM monthly_transfer_stats
WITH NO DATA;

--сначала создал структуру, теперь заполняю её результатом запроса
--при повторном запуске существующее представление просто пересчитывается
REFRESH MATERIALIZED VIEW monthly_transfer_stats_mv;

SELECT *
FROM monthly_transfer_stats_mv
ORDER BY month;

--повторный запуск сохраняет представление и пересчитывает его через REFRESH
--после изменения transfer сохранённый результат сам не пересчитается
