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
```bash
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'; echo $?