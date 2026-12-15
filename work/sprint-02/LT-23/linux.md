# S2-01 · Отчет (Вариант 2.3, LT-23)

## 1. Параметры ресурса
- Путь: `/opt/pm01-s2/status.txt`
- Содержимое: `unit=LT-23`
- Владелец: `root`, группа: `s2readers`
- Права: каталог `/opt/pm01-s2` — `750`, файл `status.txt` — `640`

## 2. Матрица доступа (этап: исходные права без ACL)

| Субъект | Чтение файла | Запись файла | Вход в каталог |
|---|---|---|---|
| `root` | разрешено | разрешено | разрешено |
| `s2operator` (группа `s2readers`) | разрешено (факт: `unit=LT-23`) | отказ (факт: Permission denied) | разрешено |
| `s2guest` | отказ (факт: Permission denied) | отказ | отказ |

## 3. Команды настройки и проверки
```bash
sudo groupadd -f s2readers
sudo useradd -m -g s2readers -s /bin/bash s2operator
sudo useradd -m -s /bin/bash s2guest
sudo chown root:s2readers /opt/pm01-s2 /opt/pm01-s2/status.txt
sudo chmod 750 /opt/pm01-s2
sudo chmod 640 /opt/pm01-s2/status.txt

sudo ls -ld /opt/pm01-s2 /opt/pm01-s2/status.txt
sudo su -s /bin/bash s2operator -c 'cat /opt/pm01-s2/status.txt'
sudo su -s /bin/bash s2operator -c 'echo test > /opt/pm01-s2/status.txt'
sudo su -s /bin/bash s2guest -c 'cat /opt/pm01-s2/status.txt'