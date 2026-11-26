BEGIN;

--контрольные данные для лабы 3, запускаю один раз после данных лабы 2
INSERT INTO branch (branch_code, city, address) VALUES
('TMS-LAB3', 'Tomsk', 'Lenina Avenue, 30');

INSERT INTO client (full_name, phone, email, registered_at) VALUES
('Alexey Lebedev', '+79003330001', 'alexey.lab3@example.com', '2026-09-25 10:00:00'),
('Daria Petrova', '+79003330002', 'daria.lab3@example.com', '2026-09-25 11:00:00'),
('Egor Fomin', '+79003330003', 'egor.lab3@example.com', '2026-09-25 12:00:00'),
('Olga Belova', '+79003330004', 'olga.lab3@example.com', '2026-09-25 13:00:00');

INSERT INTO account (account_number, client_id, branch_id, opened_on, status)
SELECT d.account_number,
       c.client_id,
       b.branch_id,
       '2026-09-26'::date,
       'active'
FROM (VALUES
    ('40817810000000000301', 'alexey.lab3@example.com'),
    ('40817810000000000302', 'daria.lab3@example.com'),
    ('40817810000000000303', 'egor.lab3@example.com'),
    ('40817810000000000304', 'olga.lab3@example.com')
) AS d(account_number, email)
JOIN client c ON c.email = d.email
JOIN branch b ON b.branch_code = 'TMS-LAB3';
--id нахожу по уникальным значениям, не завишу от текущего serial

INSERT INTO transfer (from_account_id, to_account_id, amount, transferred_at, status)
SELECT a_from.account_id,
       a_to.account_id,
       d.amount,
       d.transferred_at::timestamp,
       d.status
FROM (VALUES
    ('40817810000000000301', '40817810000000000304', 100.00, '2026-10-01 10:00:00', 'completed'),
    ('40817810000000000301', '40817810000000000304', 200.00, '2026-10-01 10:00:00', 'completed'),
    ('40817810000000000302', '40817810000000000304', 300.00, '2026-10-02 10:00:00', 'completed'),
    ('40817810000000000303', '40817810000000000304', 100.00, '2026-10-03 10:00:00', 'completed'),
    ('40817810000000000303', '40817810000000000304', 900.00, '2026-10-04 10:00:00', 'pending'),
    ('40817810000000000303', '40817810000000000304', 800.00, '2026-10-05 10:00:00', 'cancelled')
) AS d(from_number, to_number, amount, transferred_at, status)
JOIN account a_from ON a_from.account_number = d.from_number
JOIN account a_to ON a_to.account_number = d.to_number
ORDER BY d.transferred_at::timestamp, d.amount;

--у первых двух счетов сумма 300, у третьего 100, у четвёртого нет исходящих
--первые два перевода имеют одинаковое время, порядок уточняю через transfer_id
COMMIT;
