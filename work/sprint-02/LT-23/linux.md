# S2-01 · linux.md
Вариант / код: 2.3 / LT-23

## Матрица
Ресурс: `/opt/pm01-s2/status.txt` (содержимое `unit=LT-23`).
Владелец: `root`, группа: `s2readers`.
Права: каталог `/opt/pm01-s2` — `750`, файл `status.txt` — `640`.

Этап проверки: исходно (без ACL)

| Субъект | Чтение файла | Запись файла | Вход в каталог |
|---|---|---|---|
| Оператор (`s2operator`, группа `s2readers`) | ожидаю разрешено / получил разрешено (`unit=LT-23`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю разрешено / получил разрешено |
| Гость (`s2guest`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю отказ / получил отказ (`Permission denied`) | ожидаю отказ / получил отказ (`Permission denied`) |

## Команды
```bash
sudo groupadd -f s2readers
sudo useradd -m -g s2readers -s /bin/bash s2operator
sudo useradd -m -s /bin/bash s2guest
sudo usermod -aG s2readers s2operator
sudo chown root:s2readers /opt/pm01-s2 /opt/pm01-s2/status.txt
sudo chmod 750 /opt/pm01-s2
sudo chmod 640 /opt/pm01-s2/status.txt

## ACL: команды и фактические результаты

### До выдачи ACL
Команда:
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'
Результат: Permission denied, код 1.

### Выдача временного ACL
Команды:
sudo setfacl --modify=u:s2guest:x /opt/pm01-s2
sudo setfacl --modify=u:s2guest:r /opt/pm01-s2/status.txt
sudo getfacl /opt/pm01-s2/status.txt
Результат: в выводе getfacl появилась строка user:s2guest:r--.

### Проверка после выдачи
Команда:
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'
Результат: unit=LT-23, код 0.

### Отзыв ACL
Команды:
sudo setfacl --remove=u:s2guest /opt/pm01-s2/status.txt
sudo setfacl --remove=u:s2guest /opt/pm01-s2
sudo getfacl /opt/pm01-s2/status.txt
Результат: строка user:s2guest исчезла из getfacl.

### Проверка после отзыва
Команда:
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'
Результат: Permission denied, код 1.

### Проверка оператора
Команда:
sudo su -s /bin/bash s2operator -c 'cat /opt/pm01-s2/status.txt'
Результат: unit=LT-23, код 0.