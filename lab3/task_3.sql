--месячный отчёт храню в готовом виде, чтобы при каждом чтении не группировать переводы
--для управленческой статистики допустима задержка, для проведения переводов такой отчёт не использую
CREATE MATERIALIZED VIEW monthly_transfer_stats_mv AS
SELECT month,
       total_count,
       completed_count,
       pending_count,
       cancelled_count,
       completed_amount,
       completed_percent
FROM monthly_transfer_stats;

SELECT *
FROM monthly_transfer_stats_mv
ORDER BY month;

--материализованное представление создаю один раз
--после изменения transfer сохранённый результат сам не пересчитается
