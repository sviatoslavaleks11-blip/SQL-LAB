-- Module 4. Simple SQL Queries
-- Database: company
USE company;

-- 1. Усі зареєстровані клієнти, сортування за прізвищем
SELECT *
FROM customer
ORDER BY last_name ASC;

-- 2. Унікальні виробники товарів за алфавітом
SELECT DISTINCT manufacture
FROM product
ORDER BY manufacture ASC;

-- 3. Коротка інформація про товари виробника DELL
SELECT product_name, manufacture, category, product_type, price
FROM product
WHERE manufacture = 'DELL'
ORDER BY product_name ASC;

-- 4. Жінки, народжені з 1990 по 2000 рік включно
SELECT first_name, last_name, gender, birth_date, phone_number
FROM customer
WHERE gender = 'F'
  AND birth_date >= '1990-01-01'
  AND birth_date < '2001-01-01'
ORDER BY last_name ASC;

-- 5. Ноутбуки з диском 512 GB, які є на складі
-- Передбачається, що product_type містить 'Laptop',
-- а product_description описує обсяг диска.
SELECT *
FROM product
WHERE product_type = 'Laptop'
  AND amount > 0
  AND product_description LIKE '%512 GB%';

-- 6. Ноутбуки або настільні комп'ютери з диском 512 GB або 1 TB,
-- які є на складі
SELECT *
FROM product
WHERE product_type IN ('Laptop', 'Desktop')
  AND amount > 0
  AND (
    product_description LIKE '%512 GB%'
    OR product_description LIKE '%1 TB%'
  );

-- 7. Покупки неавторизованих клієнтів.
-- У поточній схемі company таблиці invoice немає.
-- Цей запит запрацює після створення таблиці invoice
-- з полями invoice_id та customer_id:
SELECT *
FROM invoice
WHERE customer_id IS NULL;
