# Отчет S1-03 (Вариант 2.3)

## 1. docker compose ps
(Сюда вставь табличку контейнеров из Шага 1)

## 2. GET /api/health
HTTP/1.1 200 OK
{"status":"ok"}

## 3. POST /api/tickets (unit_code=LT-23)
{"ticket":{"id":1,"company":"TechStore","variant":"1.1","unit_code":"LT-23","title":"Заявка для Склад 3","category":"Оборудование","priority":"normal","status":"open","created_at":"..."}}

## 4. GET /api/tickets
{"count":1,"tickets":[{"id":1,"company":"TechStore","variant":"1.1","unit_code":"LT-23","title":"Заявка для Склад 3","category":"Оборудование","priority":"normal","status":"open","created_at":"..."}]}

## 5. SQL SELECT
 id | company  | variant | unit_code |      title      |   category   | priority | status |          created_at           
----+----------+---------+-----------+-----------------+--------------+----------+--------+-------------------------------
  1 | TechStore| 1.1     | LT-23     | Заявка для Склад 3 | Оборудование | normal   | open   | 2026-12-08 09:19:52.999495+00
(1 row)
