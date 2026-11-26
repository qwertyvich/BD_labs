--сохранил месячный отчёт из TASK_4.sql лабы 2 как обычное представление
CREATE OR REPLACE VIEW monthly_transfer_stats AS
WITH transfer_data AS (
    SELECT DATE_TRUNC('month', transferred_at) AS month,
           CASE WHEN status = 'completed' THEN 1 ELSE 0 END AS completed_flag,
           CASE WHEN status = 'pending' THEN 1 ELSE 0 END AS pending_flag,
           CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END AS cancelled_flag,
           CASE WHEN status = 'completed' THEN amount ELSE 0 END AS completed_amount
    FROM transfer
),
monthly_stats AS (
    SELECT month,
           COUNT(*) AS total_count,
           SUM(completed_flag) AS completed_count,
           SUM(pending_flag) AS pending_count,
           SUM(cancelled_flag) AS cancelled_count,
           SUM(completed_amount) AS completed_amount
    FROM transfer_data
    GROUP BY month
)
SELECT month,
       total_count,
       completed_count,
       pending_count,
       cancelled_count,
       completed_amount,
       ROUND(100.0 * completed_count / total_count, 2) AS completed_percent
FROM monthly_stats;

--использую представление в другом запросе: месяцы где выполнено хотя бы 50% переводов
SELECT month,
       total_count,
       completed_count,
       completed_amount,
       completed_percent,
       ROUND(completed_amount / NULLIF(completed_count, 0), 2) AS average_completed_amount
FROM monthly_transfer_stats
WHERE completed_percent >= 50
ORDER BY month;

--для октября: 6 переводов, 4 выполнены, сумма 700, доля 66.67%, среднее 175
