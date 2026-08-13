USE goit_rdb_hw_04;
-- Завдання 1

SELECT
    order_id,
    order_date,
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    DAY(order_date) AS day
FROM orders;

-- Завдання 2

SELECT
    order_id,
    order_date,
    DATE_ADD(order_date, INTERVAL 1 DAY) AS next_day
FROM orders;

-- Завдання 3

SELECT
    order_id,
    order_date,
    UNIX_TIMESTAMP(order_date) AS timestamp_value
FROM orders;

-- Завдання 4

SELECT
    COUNT(*) AS orders_count
FROM orders
WHERE order_date BETWEEN '1996-07-10 00:00:00'
                     AND '1996-10-08 00:00:00';
-- Завдання 5

SELECT
    order_id,
    order_date,
    JSON_OBJECT(
        'id', order_id,
        'date', order_date
    ) AS order_json
FROM orders;