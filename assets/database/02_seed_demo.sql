-- Запустить один раз после 01_create_schema.sql в той же базе.
-- Все сотрудники, контакты, карточки и сообщения — демонстрационные.
BEGIN;
SET LOCAL search_path TO pvz_catalog, public;
SET LOCAL TIME ZONE 'UTC';

INSERT INTO city (code, name) VALUES
    ('MSK', 'Москва'),
    ('SPB', 'Санкт-Петербург'),
    ('EKB', 'Екатеринбург'),
    ('KZN', 'Казань'),
    ('NSK', 'Новосибирск');

INSERT INTO department (id, name) VALUES
    (1, 'Операции'),
    (2, 'Контроль качества'),
    (3, 'Администрирование');

INSERT INTO role (id, role) VALUES
    (1, 'OPERATOR'),
    (2, 'MODERATOR'),
    (3, 'ADMIN');

INSERT INTO permission (id, code, name) VALUES
    (1, 'CARD_READ', 'Чтение карточек'),
    (2, 'CARD_CREATE', 'Создание карточек'),
    (3, 'CARD_EDIT', 'Редактирование карточек'),
    (4, 'CARD_ARCHIVE', 'Архивирование карточек'),
    (5, 'CARD_MODERATE', 'Решение по первой публикации'),
    (6, 'PERMISSIONS_MANAGE', 'Выдача и отзыв прав'),
    (7, 'CARD_EVENTS_READ', 'Чтение событий карточек');

-- Тестовые хэши сгенерированы для случайных, не публикуемых паролей.
INSERT INTO app_user (
    id, last_name, first_name, patronymic, login, password_hash,
    role_id, department_id, email, phone
) VALUES
    (1, 'Соколова', 'Анна', 'Игоревна', 'operator.anna', '$2a$10$dAcZN/5mpt2nvuqL9EpwT.BbguaugdXz4vAnoTVYka4dJ016S9tYK', 1, 1, 'anna@example.test', NULL),
    (2, 'Лебедев', 'Михаил', NULL, 'operator.mikhail', '$2a$10$hwBtRG2Nfd6ub0/JKYeAFeSR1KJso7d8fN2VlNsbG8g.T0hOZoj66', 1, 1, 'mikhail@example.test', NULL),
    (3, 'Романова', 'Ирина', 'Павловна', 'operator.irina', '$2a$10$siTG60o1u1pV7XjlKFwSuOUgChitnwvcBByaMLF9evn.luA82pDaa', 1, 1, 'irina@example.test', NULL),
    (4, 'Морозова', 'Юлия', NULL, 'moderator.yulia', '$2a$10$6BQi8Kl0vPP/qqVigsDi5en7XcHFFH/v43i2pUGH7H47N9uXzh13.', 2, 2, 'yulia@example.test', NULL),
    (5, 'Орлов', 'Егор', 'Сергеевич', 'moderator.egor', '$2a$10$PQyuSLR8xjr.DWfErL6Rk.6P5QTvFctowut0ZNdYoye/70mCUZE.S', 2, 2, NULL, NULL),
    (6, 'Белова', 'Дарья', NULL, 'admin.daria', '$2a$10$E8sn0H3vZZxkn8TfFh1tr.rBg1FgXMkKgwsuLhEBybhOn2eNBCsh.', 3, 3, 'daria@example.test', NULL),
    (7, 'Волков', 'Павел', NULL, 'operator.pavel', '$2a$10$RrLDK5ZVlXUEwkM2l4K0zeRK0zbFKx4OCrdDwa92QZCSFYysEm9XW', 1, 1, NULL, NULL),
    (8, 'Козлова', 'Мария', 'Андреевна', 'admin.maria', '$2a$10$myUtVzLr5MR9vxl6uftY3ufsh56dx0VUvb00UG3cui8a6DXQo5Esy', 3, 3, 'maria@example.test', NULL);

INSERT INTO system_consumer (id, code, name, rest_client_id, kafka_principal) VALUES
    (1, 'CHECKOUT', 'Система оформления заказов', 'checkout-client', 'checkout-catalog'),
    (2, 'SUPPORT', 'АРМ службы поддержки', 'support-client', NULL),
    (3, 'ANALYTICS', 'Витрина аналитики', NULL, 'analytics-catalog');

INSERT INTO user_permission (user_id, permission_id, granted_at, revoked_at) VALUES
    (1, 1, '2026-11-26 07:00+00', NULL),
    (1, 2, '2026-11-26 07:00+00', NULL),
    (1, 3, '2026-11-26 07:00+00', NULL),
    (1, 4, '2026-11-26 07:00+00', NULL),
    (2, 1, '2026-11-26 07:00+00', NULL),
    (2, 2, '2026-11-26 07:00+00', NULL),
    (2, 3, '2026-11-26 07:00+00', NULL),
    (3, 1, '2026-11-26 07:00+00', NULL),
    (3, 2, '2026-11-26 07:00+00', NULL),
    (3, 3, '2026-11-26 07:00+00', NULL),
    (3, 4, '2026-11-26 07:00+00', NULL),
    (4, 5, '2026-11-26 07:30+00', NULL),
    (5, 5, '2026-11-26 07:30+00', NULL),
    (6, 6, '2026-11-26 07:30+00', NULL),
    (7, 1, '2026-11-30 10:00+00', '2026-12-05 11:00+00'),
    (7, 2, '2026-11-30 10:00+00', NULL),
    (8, 6, '2026-11-30 10:30+00', NULL);

INSERT INTO consumer_permission (consumer_id, permission_id, granted_at, revoked_at) VALUES
    (1, 1, '2026-11-26 08:00+00', NULL),
    (1, 7, '2026-11-26 08:00+00', NULL),
    (2, 1, '2026-11-29 10:00+00', NULL),
    (3, 7, '2026-11-30 10:00+00', '2026-12-02 15:00+00'),
    (3, 7, '2026-12-04 07:00+00', NULL);

INSERT INTO chart (id, time_zone) VALUES
    (1, 'Europe/Moscow'),
    (2, 'Europe/Moscow'),
    (3, 'Europe/Moscow'),
    (4, 'Asia/Yekaterinburg'),
    (5, 'Europe/Moscow'),
    (6, 'Asia/Novosibirsk'),
    (7, 'Asia/Yekaterinburg'),
    (8, 'Europe/Moscow');

-- Создаём по семь дней для каждого графика. Понедельник — 1, воскресенье — 7.
WITH sample_hours (chart_id, opens_at, closes_at, day_off) AS (
    VALUES (1, time '09:00', time '18:00', 7),
           (2, time '09:00', time '20:00', 7),
           (3, time '10:00', time '20:00', NULL),
           (4, time '09:00', time '19:00', 7),
           (5, time '08:00', time '19:00', 6),
           (6, time '10:00', time '21:00', NULL),
           (7, time '08:00', time '22:00', NULL),
           (8, time '10:00', time '18:00', 7)
)
INSERT INTO schedule_day (chart_id, day_of_week, is_day_off, start_of_day, end_of_day)
SELECT hours.chart_id,
       week.day_number,
       coalesce(week.day_number = hours.day_off, false),
       CASE WHEN week.day_number = hours.day_off THEN NULL ELSE hours.opens_at END,
       CASE WHEN week.day_number = hours.day_off THEN NULL ELSE hours.closes_at END
FROM sample_hours AS hours
CROSS JOIN generate_series(1, 7) AS week(day_number)
ORDER BY hours.chart_id, week.day_number;

INSERT INTO pvz_card (id, publication_state, created_at, archived_at, created_by) VALUES
    (101, 'PUBLISHED',      '2026-11-27 08:00+00', '2026-12-04 10:30+00', 1),
    (102, 'PUBLISHED',      '2026-11-28 09:00+00', NULL, 2),
    (103, 'PUBLISHED',      '2026-11-29 08:35+00', NULL, 2),
    (104, 'NEEDS_REVISION', '2026-11-29 11:00+00', NULL, 3),
    (105, 'PENDING_REVIEW', '2026-12-04 12:00+00', NULL, 7),
    (106, 'PUBLISHED',      '2026-11-30 07:00+00', NULL, 3),
    (107, 'PUBLISHED',      '2026-12-02 07:00+00', NULL, 3),
    (108, 'PENDING_REVIEW', '2026-12-02 09:00+00', NULL, 2),
    (109, 'PUBLISHED',      '2026-12-03 08:00+00', NULL, 1),
    (110, 'PUBLISHED',      '2026-11-28 06:00+00', '2026-12-05 10:00+00', 3),
    (111, 'PUBLISHED',      '2026-12-02 06:00+00', NULL, 1);

-- 101 показывает отклонение, повторную подачу, смену графика и архивирование.
INSERT INTO card_version (
    id, pvz_card_id, author_id, version_number, created_at,
    city_code, address, chart_id, availability_status, change_reason
) VALUES
    (1001, 101, 1, 1, '2026-11-27 08:00+00', 'MSK', 'ул. Ясная, 18', 1, 'AVAILABLE', NULL),
    (1002, 101, 1, 2, '2026-11-28 08:45+00', 'MSK', 'ул. Ясная, 18, корп. 2', 1, 'AVAILABLE', 'Указан корпус по замечанию модератора'),
    (1003, 101, 1, 3, '2026-12-01 09:00+00', 'MSK', 'ул. Ясная, 18, корп. 2', 2, 'AVAILABLE', 'График продлён до 20:00'),
    (1004, 101, 1, 4, '2026-12-04 10:30+00', 'MSK', 'ул. Ясная, 18, корп. 2', 2, 'ARCHIVED', NULL),
    (1005, 102, 2, 1, '2026-11-28 09:00+00', 'MSK', 'пер. Вересковый, 7', 2, 'AVAILABLE', NULL),
    (1006, 102, 2, 2, '2026-12-04 08:00+00', 'MSK', 'пер. Вересковый, 7', 2, 'TEMP_UNAVAILABLE', 'Временная остановка приёма'),
    (1007, 103, 2, 1, '2026-11-29 08:35+00', 'SPB', 'наб. Тихая, 12', 3, 'AVAILABLE', NULL),
    (1008, 104, 3, 1, '2026-11-29 11:00+00', 'MSK', 'ул. Садовая, 6', 1, 'AVAILABLE', NULL),
    (1009, 105, 7, 1, '2026-12-04 12:00+00', 'SPB', 'ул. Янтарная, 2', 8, 'AVAILABLE', NULL),
    (1010, 106, 3, 1, '2026-11-30 07:00+00', 'EKB', 'ул. Речная, 19', 4, 'AVAILABLE', NULL),
    (1011, 106, 3, 2, '2026-12-03 12:00+00', 'EKB', 'ул. Речная, 19, пом. 4', 4, 'AVAILABLE', 'Добавлен номер помещения'),
    (1012, 107, 3, 1, '2026-12-02 07:00+00', 'KZN', 'ул. Липовая, 4', 5, 'TEMP_UNAVAILABLE', NULL),
    (1013, 108, 2, 1, '2026-12-02 09:00+00', 'NSK', 'ул. Северная, 31', 6, 'AVAILABLE', NULL),
    (1014, 108, 2, 2, '2026-12-05 08:00+00', 'NSK', 'ул. Северная, 31, стр. 1', 6, 'AVAILABLE', 'Исправлен номер строения'),
    (1015, 109, 1, 1, '2026-12-03 08:00+00', 'EKB', 'пр. Солнечный, 23', 7, 'AVAILABLE', NULL),
    (1016, 110, 3, 1, '2026-11-28 06:00+00', 'NSK', 'ул. Ивовая, 16', 6, 'AVAILABLE', NULL),
    (1017, 110, 3, 2, '2026-12-05 10:00+00', 'NSK', 'ул. Ивовая, 16', 6, 'ARCHIVED', NULL),
    (1018, 111, 1, 1, '2026-12-02 06:00+00', 'SPB', 'пер. Маячный, 5', 8, 'AVAILABLE', NULL),
    (1019, 111, 1, 2, '2026-12-03 15:00+00', 'SPB', 'пер. Маячный, 5', 8, 'TEMP_UNAVAILABLE', 'Приём поставлен на паузу'),
    (1020, 111, 1, 3, '2026-12-05 07:00+00', 'SPB', 'пер. Маячный, 5', 3, 'AVAILABLE', 'Приём возобновлён, график обновлён');

INSERT INTO moderator_decision (decision, card_version_id, comment, decided_at, moderator_id) VALUES
    ('REJECTED', 1001, 'Укажите корпус', '2026-11-27 09:00+00', 4),
    ('APPROVED', 1002, NULL, '2026-11-28 10:00+00', 4),
    ('APPROVED', 1005, NULL, '2026-11-29 08:00+00', 5),
    ('APPROVED', 1007, NULL, '2026-11-29 10:00+00', 4),
    ('REJECTED', 1008, 'Уточните адрес по заявке', '2026-11-30 08:00+00', 5),
    ('APPROVED', 1010, NULL, '2026-11-30 09:00+00', 4),
    ('APPROVED', 1012, NULL, '2026-12-02 10:00+00', 5),
    ('REJECTED', 1013, 'Добавьте номер строения', '2026-12-02 11:00+00', 5),
    ('APPROVED', 1015, NULL, '2026-12-03 09:00+00', 4),
    ('APPROVED', 1016, NULL, '2026-11-28 09:00+00', 5),
    ('APPROVED', 1018, NULL, '2026-12-02 07:00+00', 4);

-- Контрольные события. payload собирается из конкретной версии и её графика.
WITH demo_event (card_version_id, event_type, occurred_at, sent) AS (
    VALUES (1002, 'CARD_PUBLISHED', timestamptz '2026-11-28 10:00+00', true),
           (1003, 'CARD_UPDATED',   timestamptz '2026-12-01 09:00+00', true),
           (1004, 'CARD_ARCHIVED',  timestamptz '2026-12-04 10:30+00', true),
           (1005, 'CARD_PUBLISHED', timestamptz '2026-11-29 08:00+00', true),
           (1006, 'CARD_UPDATED',   timestamptz '2026-12-04 08:00+00', false),
           (1007, 'CARD_PUBLISHED', timestamptz '2026-11-29 10:00+00', true),
           (1010, 'CARD_PUBLISHED', timestamptz '2026-11-30 09:00+00', true),
           (1011, 'CARD_UPDATED',   timestamptz '2026-12-03 12:00+00', true),
           (1012, 'CARD_PUBLISHED', timestamptz '2026-12-02 10:00+00', true),
           (1015, 'CARD_PUBLISHED', timestamptz '2026-12-03 09:00+00', true),
           (1016, 'CARD_PUBLISHED', timestamptz '2026-11-28 09:00+00', true),
           (1017, 'CARD_ARCHIVED',  timestamptz '2026-12-05 10:00+00', false),
           (1018, 'CARD_PUBLISHED', timestamptz '2026-12-02 07:00+00', true),
           (1019, 'CARD_UPDATED',   timestamptz '2026-12-03 15:00+00', true),
           (1020, 'CARD_UPDATED',   timestamptz '2026-12-05 07:00+00', false)
)
INSERT INTO outbox (card_version_id, event_type, occurred_at, payload, published_at)
SELECT cv.id, e.event_type, e.occurred_at,
       jsonb_build_object(
           'card_id', cv.pvz_card_id,
           'version', cv.version_number,
           'city_code', cv.city_code,
           'address', cv.address,
           'availability_status', cv.availability_status,
           'schedule', jsonb_build_object('time_zone', c.time_zone, 'days', days.value)
       ),
       CASE WHEN e.sent THEN e.occurred_at + interval '5 seconds' END
FROM demo_event AS e
JOIN card_version AS cv ON cv.id = e.card_version_id
JOIN chart AS c ON c.id = cv.chart_id
CROSS JOIN LATERAL (
    SELECT jsonb_agg(
        jsonb_build_object(
            'day_of_week', d.day_of_week,
            'is_day_off', d.is_day_off,
            'start_of_day', d.start_of_day,
            'end_of_day', d.end_of_day
        ) ORDER BY d.day_of_week
    ) AS value
    FROM schedule_day AS d
    WHERE d.chart_id = c.id
) AS days
ORDER BY e.occurred_at, cv.id;

-- Сдвигаем генераторы только у таблиц, где ID были заданы явно.
ALTER TABLE department ALTER COLUMN id RESTART WITH 100;
ALTER TABLE role ALTER COLUMN id RESTART WITH 100;
ALTER TABLE permission ALTER COLUMN id RESTART WITH 100;
ALTER TABLE app_user ALTER COLUMN id RESTART WITH 100;
ALTER TABLE system_consumer ALTER COLUMN id RESTART WITH 100;
ALTER TABLE chart ALTER COLUMN id RESTART WITH 100;
ALTER TABLE pvz_card ALTER COLUMN id RESTART WITH 200;
ALTER TABLE card_version ALTER COLUMN id RESTART WITH 2000;

COMMIT;

-- Сводка появится в результате выполнения скрипта в DBeaver.
SELECT 'Карточки ПВЗ' AS entity, count(*) AS rows FROM pvz_catalog.pvz_card
UNION ALL SELECT 'Версии карточек', count(*) FROM pvz_catalog.card_version
UNION ALL SELECT 'Дни расписания', count(*) FROM pvz_catalog.schedule_day
UNION ALL SELECT 'Решения модератора', count(*) FROM pvz_catalog.moderator_decision
UNION ALL SELECT 'События Outbox', count(*) FROM pvz_catalog.outbox
UNION ALL SELECT 'События, ожидающие отправки', count(*) FROM pvz_catalog.outbox WHERE published_at IS NULL;
