# S2-02 · db.md
Вариант / код: 2.3 / LT-23  
Компания / подразделение: LogiTrans / Склад №3  
Схема: `s2_lt`  
Объект: `s2_lt.shipments` (поля: `tracking`, `destination`)

## Матрица ролей

| Операция | s2_reader | s2_editor |
|---|---|---|
| SELECT | разрешено | разрешено |
| INSERT | отказ | разрешено |
| UPDATE | отказ | разрешено |
| DELETE | отказ | отказ |

## Настройка
- Файл `roles.sql`: `work/sprint-02/LT-23/roles.sql`
- Схема: `s2_lt`
- Таблица: `s2_lt.shipments`
- Роль `s2_reader`: LOGIN, права — только `SELECT`.
- Роль `s2_editor`: LOGIN, права — `SELECT`, `INSERT`, `UPDATE`; `DELETE` не разрешён.
- Владелец схемы и таблицы: `labuser`.

## Проверка (фактические запросы через SET ROLE)

### s2_reader
- `SELECT` — успешно (строка `LT-23-TEST`).
- `INSERT` — отказ: `permission denied for table shipments`.
- `UPDATE` — отказ: `permission denied for table shipments`.
- `DELETE` — отказ: `permission denied for table shipments`.

### s2_editor
- `SELECT` — успешно.
- `INSERT` — успешно (`LT-23-EDITED`).
- `UPDATE` — успешно (`LT-23-EDITED` → `Склад №3-обновлено`).
- `DELETE` — отказ: `permission denied for table shipments`.

## Откат тестовых изменений
BEGIN;
SET LOCAL ROLE s2_editor;
INSERT INTO s2_lt.shipments (tracking, destination)
VALUES ('LT-23-ROLLBACK', 'Temp');
ROLLBACK;

После ROLLBACK запись с tracking='LT-23-ROLLBACK' отсутствует.

## API health
curl -i http://127.0.0.1:8080/api/health

Результат: HTTP/1.1 200 OK, тело {"status":"ok","database":"connected","service":"pm01-tickets"}.

## Повторное применение roles.sql
Скрипт идемпотентен: повторный запуск не ломает схему/роли благодаря проверкам IF NOT EXISTS.