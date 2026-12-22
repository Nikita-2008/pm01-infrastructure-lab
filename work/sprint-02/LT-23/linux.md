# S2-01 · linux.md
Вариант / код: 2.3 / LT-23

## Матрица
Ресурс: `/opt/pm01-s2/status.txt` (содержимое `unit=LT-23`).  
Владелец: `root`, группа: `s2readers`.  
Права: каталог `/opt/pm01-s2` — `750`, файл `status.txt` — `640`.

### Этап проверки: исходно (без ACL)

| Субъект | Чтение файла | Запись файла | Вход в каталог |
|---|---|---|---|
| Оператор (`s2operator`, группа `s2readers`) | ожидаю разрешено / получил разрешено (`unit=LT-23`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю разрешено / получил разрешено |
| Гость (`s2guest`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю отказ / получил отказ (`Permission denied`) |

### Этап проверки: с ACL (временный доступ гостю: `r` на файл, `x` на каталог)

| Субъект | Чтение файла | Запись файла | Вход в каталог |
|---|---|---|---|
| Оператор (`s2operator`, группа `s2readers`) | ожидаю разрешено / получил разрешено (`unit=LT-23`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю разрешено / получил разрешено |
| Гость (`s2guest`, временный ACL `r` + `x`) | ожидаю разрешено / получил разрешено (`unit=LT-23`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю разрешено / получил разрешено |

## Команды

sudo groupadd -f s2readers
sudo useradd -m -g s2readers -s /bin/bash s2operator
sudo useradd -m -s /bin/bash s2guest
sudo usermod -aG s2readers s2operator
sudo chown root:s2readers /opt/pm01-s2 /opt/pm01-s2/status.txt
sudo chmod 750 /opt/pm01-s2
sudo chmod 640 /opt/pm01-s2/status.txt

## Проверка доступа

Оператор читает:
sudo su -s /bin/bash s2operator -c 'cat /opt/pm01-s2/status.txt'
Факт: unit=LT-23, код 0.

Оператор пишет:
sudo su -s /bin/bash s2operator -c 'echo test > /opt/pm01-s2/status.txt'
Факт: Permission denied, код 1.

Гость читает до ACL:
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'
Факт: Permission denied, код 1.

## ACL

### До выдачи ACL
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'
Результат: Permission denied, код 1.

### Выдача временного ACL
sudo setfacl --modify=u:s2guest:x /opt/pm01-s2
sudo setfacl --modify=u:s2guest:r /opt/pm01-s2/status.txt
sudo getfacl /opt/pm01-s2/status.txt
Результат: в выводе getfacl появилась строка user:s2guest:r--.

### Проверка после выдачи ACL
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'
Результат: unit=LT-23, код 0.

### Отзыв ACL
sudo setfacl --remove=u:s2guest /opt/pm01-s2/status.txt
sudo setfacl --remove=u:s2guest /opt/pm01-s2
sudo getfacl /opt/pm01-s2/status.txt
Результат: строка user:s2guest исчезла из getfacl.

### Проверка после отзыва ACL
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'
Результат: Permission denied, код 1.

Проверка оператора после отзыва:
sudo su -s /bin/bash s2operator -c 'cat /opt/pm01-s2/status.txt'
Результат: unit=LT-23, код 0.

## check-service.sh

1. Рабочий URL:
./work/sprint-02/LT-23/check-service.sh; echo "Код возврата: $?"
Результат: OK: http://127.0.0.1:8080/api/health вернул HTTP 200, Код возврата: 0.

2. Несуществующий путь:
./work/sprint-02/LT-23/check-service.sh http://127.0.0.1:8080/does-not-exist; echo "Код возврата: $?"
Результат: ERROR: http://127.0.0.1:8080/does-not-exist вернул HTTP 404, Код возврата: 1.