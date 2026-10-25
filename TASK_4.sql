--Cколько переводов относится к каждому месяцу, как они распределены по статусам, 
--какова сумма выполненных переводов и их доля от общего количества?


WITH transfer_data AS ( --cte 1
    SELECT DATE_TRUNC('month', transferred_at) AS month,
           CASE WHEN status = 'completed' THEN 1 ELSE 0 END AS completed_flag,
           CASE WHEN status = 'pending' THEN 1 ELSE 0 END AS pending_flag,
           CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END AS cancelled_flag,
           CASE WHEN status = 'completed' THEN amount ELSE 0 END AS completed_amount
    FROM transfer
),
monthly_stats AS ( --cte 2
    SELECT month,
           COUNT(*) AS total_count,
           SUM(completed_flag) AS completed_count,
           SUM(pending_flag) AS pending_count,
           SUM(cancelled_flag) AS cancelled_count,
           SUM(completed_amount) AS completed_amount
    FROM transfer_data --просуммировал по первому cte сгурппировав
    GROUP BY month
)
SELECT month,
       total_count,
       completed_count,
       pending_count,
       cancelled_count,
       completed_amount,
       ROUND(100.0 * completed_count / total_count, 2) AS completed_percent
       -- % выполненых от всего операций месяца
FROM monthly_stats
ORDER BY month;