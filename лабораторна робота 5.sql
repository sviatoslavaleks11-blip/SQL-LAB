-- Лабораторна робота 5. SQL JOIN
-- Схема company.
USE company;

-- ВАЖЛИВО ПРО СТРУКТУРУ:
-- У раніше підготовленому company.sql таблиці invoice немає,
-- а в orders немає invoice_id. Домашні завдання нижче використовують
-- зв'язок orders.invoice_id -> invoice.invoice_id.
-- Перед виконанням запитів потрібно один раз виконати блок підготовки
-- структури нижче. Якщо у вашій базі invoice вже існує, не запускайте
-- CREATE TABLE invoice повторно; перевірте її поля та зв'язок з orders.

-- ПІДГОТОВКА СТРУКТУРИ ДЛЯ ЗАПИТІВ ДОМАШНЬОГО ЗАВДАННЯ:
CREATE TABLE IF NOT EXISTS invoice (
  invoice_id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT NOT NULL,
  customer_id INT NULL,
  transaction_moment DATETIME NOT NULL,
  CONSTRAINT fk_invoice_employee
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_invoice_customer
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Додаємо invoice_id до orders, якщо такого стовпця ще немає.
-- MySQL не підтримує ADD COLUMN IF NOT EXISTS у всіх версіях,
-- тому цю команду виконуйте лише один раз, якщо поля ще немає:
-- ALTER TABLE orders ADD COLUMN invoice_id INT NULL;
-- ALTER TABLE orders
--   ADD CONSTRAINT fk_orders_invoice
--   FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id)
--   ON UPDATE CASCADE ON DELETE RESTRICT;


-- 5.1. Список керівників (CEO та Manager)
SELECT
  e.employee_id AS `Manager ID`,
  e.last_name AS `Manager Last Name`,
  e.first_name AS `Manager First Name`,
  e.position AS `Manager Title`,
  e.employment_date AS `Manager Hire Date`
FROM employee AS e
WHERE e.position IN ('CEO', 'Manager')
ORDER BY e.last_name, e.first_name;


-- 5.2. Усі працівники та їхні керівники (SELF JOIN)
SELECT
  CONCAT(e.first_name, ' ', e.last_name) AS `Працівники`,
  e.employee_id AS `Employee ID`,
  e.last_name AS `Employee Last Name`,
  e.first_name AS `Employee First Name`,
  e.position AS `Employee Title`,
  e.employment_date AS `Hire Date`,
  CONCAT(m.first_name, ' ', m.last_name) AS `Менеджери`,
  m.employee_id AS `Manager ID`,
  m.last_name AS `Manager Last Name`,
  m.first_name AS `Manager First Name`,
  m.position AS `Manager Title`
FROM employee AS e
LEFT JOIN employee AS m ON e.manager_id = m.employee_id
ORDER BY e.employee_id;


-- 5.3. Працівники та назви департаментів (EQUIJOIN)
SELECT
  e.employee_id AS `Employee ID`,
  e.last_name AS `Employee Last Name`,
  e.first_name AS `Employee First Name`,
  e.position AS `Employee Title`,
  d.department_name AS `Department Name`
FROM employee AS e, department AS d
WHERE e.department_id = d.department_id
ORDER BY e.employee_id;


-- 5.4. Працівники, які здійснювали продажі (INNER JOIN)
SELECT
  e.employee_id AS `Employee ID`,
  e.last_name AS `Employee Last Name`,
  e.first_name AS `Employee First Name`,
  e.position AS `Employee Title`,
  i.invoice_id AS `Invoice`,
  i.transaction_moment AS `Transaction moment`
FROM employee AS e
INNER JOIN invoice AS i ON e.employee_id = i.employee_id
ORDER BY i.transaction_moment;


-- 5.5. NATURAL JOIN.
-- Обидві таблиці мають мати спільне поле employee_id.
SELECT
  employee_id AS `Employee ID`,
  last_name AS `Employee Last Name`,
  first_name AS `Employee First Name`,
  position AS `Employee Title`,
  invoice_id AS `Invoice`,
  transaction_moment AS `Transaction moment`
FROM employee
NATURAL JOIN invoice
ORDER BY transaction_moment;


-- 5.6. Працівники, продажі та клієнти (JOIN трьох таблиць)
SELECT
  e.employee_id AS `Employee ID`,
  e.last_name AS `Employee Last Name`,
  e.first_name AS `Employee First Name`,
  e.position AS `Employee Title`,
  i.invoice_id AS `Invoice`,
  i.transaction_moment AS `Transaction moment`,
  c.customer_id AS `Customer ID`,
  c.last_name AS `Customer Last Name`,
  c.first_name AS `Customer First Name`
FROM employee AS e
INNER JOIN invoice AS i ON e.employee_id = i.employee_id
LEFT JOIN customer AS c ON i.customer_id = c.customer_id
ORDER BY i.invoice_id;


-- 5.7. Продажі працівників неавторизованим клієнтам
SELECT
  e.employee_id AS `Employee ID`,
  e.first_name AS `Employee First Name`,
  e.last_name AS `Employee Last Name`,
  i.invoice_id AS `Invoice`,
  i.transaction_moment AS `Transaction moment`
FROM employee AS e
INNER JOIN invoice AS i ON e.employee_id = i.employee_id
LEFT JOIN customer AS c ON i.customer_id = c.customer_id
WHERE i.customer_id IS NULL
ORDER BY i.invoice_id;


-- 5.8. Організаційна структура: працівник, керівник і департамент
SELECT
  e.employee_id AS `Employee ID`,
  e.first_name AS `Employee First Name`,
  e.last_name AS `Employee Last Name`,
  e.position AS `Employee Title`,
  CONCAT(m.first_name, ' ', m.last_name) AS `Manager Name`,
  d.department_name AS `Department Name`
FROM employee AS e
LEFT JOIN employee AS m ON e.manager_id = m.employee_id
LEFT JOIN department AS d ON e.department_id = d.department_id
ORDER BY d.department_name, m.last_name, e.last_name;


-- 5.9. UNION: працівники, які можуть / не можуть консультувати
-- Приклад класифікації: Consultant та Senior Consultant можуть консультувати.
SELECT
  employee_id,
  first_name,
  last_name,
  position,
  'Може консультувати' AS `Consulting ability`
FROM employee
WHERE position IN ('Consultant', 'Senior Consultant')
UNION
SELECT
  employee_id,
  first_name,
  last_name,
  position,
  'Не може консультувати' AS `Consulting ability`
FROM employee
WHERE position NOT IN ('Consultant', 'Senior Consultant')
ORDER BY last_name, first_name;


-- ДОМАШНЄ ЗАВДАННЯ

-- 1. Замовлені товари, інвойс і клієнти; сортування за Orders ID
SELECT
  o.orders_id AS `Orders ID`,
  p.product_name AS `Product name`,
  p.category AS `Product category`,
  i.invoice_id AS `Invoice ID`,
  i.transaction_moment AS `Transaction moment`,
  c.last_name AS `Customer last name`,
  c.first_name AS `Customer first name`
FROM orders AS o
INNER JOIN invoice AS i ON o.invoice_id = i.invoice_id
INNER JOIN product AS p ON o.product_id = p.product_id
LEFT JOIN customer AS c ON i.customer_id = c.customer_id
ORDER BY o.orders_id;


-- 2. Працівники відділу «Меркурій» та товари, замовлені
-- з 2023-07-01 до 2023-10-01 включно.
SELECT
  o.orders_id AS `Orders ID`,
  p.product_name AS `Product name`,
  p.category AS `Product category`,
  i.invoice_id AS `Invoice ID`,
  i.transaction_moment AS `Transaction moment`,
  c.last_name AS `Customer last name`,
  c.first_name AS `Customer first name`,
  e.first_name AS `Employee first name`,
  e.last_name AS `Employee last name`,
  d.department_name AS `Department name`
FROM orders AS o
INNER JOIN invoice AS i ON o.invoice_id = i.invoice_id
INNER JOIN product AS p ON o.product_id = p.product_id
INNER JOIN employee AS e ON i.employee_id = e.employee_id
INNER JOIN department AS d ON e.department_id = d.department_id
LEFT JOIN customer AS c ON i.customer_id = c.customer_id
WHERE d.department_name = 'Меркурій'
  AND i.transaction_moment >= '2023-07-01'
  AND i.transaction_moment < '2023-10-02'
ORDER BY o.orders_id;


-- 3. Усі клієнти, клієнти без замовлень і замовлення без клієнтів.
-- FULL OUTER JOIN у MySQL відсутній, тому використано LEFT JOIN + UNION.
SELECT
  c.customer_id AS `Customer ID`,
  c.last_name AS `Last Name`,
  c.first_name AS `First Name`,
  i.invoice_id AS `Invoice ID`,
  i.transaction_moment AS `Transaction Moment`
FROM customer AS c
LEFT JOIN invoice AS i ON c.customer_id = i.customer_id

UNION

SELECT
  c.customer_id AS `Customer ID`,
  c.last_name AS `Last Name`,
  c.first_name AS `First Name`,
  i.invoice_id AS `Invoice ID`,
  i.transaction_moment AS `Transaction Moment`
FROM invoice AS i
LEFT JOIN customer AS c ON i.customer_id = c.customer_id
WHERE c.customer_id IS NULL
ORDER BY `Invoice ID`;
