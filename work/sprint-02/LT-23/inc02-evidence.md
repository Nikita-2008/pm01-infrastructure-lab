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
(вставь вывод \dp s2_lt.shipments — видно INSERT у s2_reader)

### 3. Логи Nginx/приложения
(вставь подозрительные строки из docker compose logs nginx и app)

### 4. Данные БД
(вставь SELECT * FROM s2_lt.shipments и tickets)

### 5. API
(вставь вывод curl -i /api/health и /api/tickets)

## Связь с симптомом
Роль s2_reader по политике S2-02 должна иметь только SELECT. После подготовки INC-02 ей выдан INSERT на s2_lt.shipments, что позволяет несанкционированно добавлять записи. Подтверждается успешным INSERT 0 1 от s2_reader (в транзакции с ROLLBACK) и строкой INSERT в \dp.