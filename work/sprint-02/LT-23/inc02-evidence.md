# INC-02 · Доказательства (Вариант 2.3, LT-23, роль: Сбор технических доказательств)

## Факты до изменений

### 1. Нарушение политики: s2_reader может INSERT
В транзакции от имени s2_reader успешно выполнен INSERT (с откатом):
BEGIN;
SET LOCAL ROLE s2_reader;
INSERT INTO s2_lt.shipments (id, unit_code, tracking, destination) VALUES (9999, 'LT-23-UNAUTH', 'Test', 'Test');
ROLLBACK;
Результат: INSERT 0 1.

### 2. Права на таблице
docker compose exec db psql -U labuser -d labdb -c "\dp s2_lt.shipments"
Факт: в списке прав у s2_reader есть INSERT (и SELECT). По политике S2-02 у s2_reader должен быть только SELECT.

### 3. Логи Nginx/приложения
docker compose logs nginx | tail -n 30
Факт: видны запросы GET /api/health HTTP/1.1" 200, GET /api/info HTTP/1.1" 200.
docker compose logs app | tail -n 30
Факт: "API слушает порт 3000".

### 4. Данные БД
SELECT * FROM s2_lt.shipments:
id | unit_code | tracking | destination
1 | LT-23 | LT-23-TEST | Склад №3
(1 row)

SELECT * FROM tickets: count 0, tickets [].

### 5. API
curl -i http://127.0.0.1:8080/api/health → HTTP/1.1 200 OK, {"status":"ok","database":"connected","service":"pm01-tickets"}
curl -i http://127.0.0.1:8080/api/tickets → HTTP/1.1 200 OK, {"count":0,"tickets":[]}

## Связь с симптомом
Роль s2_reader по политике S2-02 должна иметь только SELECT. После подготовки INC-02 ей выдан INSERT на s2_lt.shipments, что позволяет несанкционированно добавлять записи. Подтверждается успешным INSERT 0 1 от s2_reader (в транзакции с ROLLBACK) и строкой INSERT в \dp.