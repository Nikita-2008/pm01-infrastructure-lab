# S2-03 · network.md
Вариант / код: 2.3 / LT-23
Компания / подразделение: LogiTrans / Склад №3

## Топология и адресный план

| Устройство / интерфейс | IP / маска | Шлюз | VLAN / порт |
|---|---|---|---|
| PC-WH (PC0) | 10.23.30.10/24 | 10.23.30.1 | VLAN 30, SW1 Fa0/2 |
| PC-DISP (PC1) | 10.23.30.11/24 | 10.23.30.1 | VLAN 30, SW2 Fa0/4 |
| SRV (Server0) | 10.23.40.10/24 | 10.23.40.1 | VLAN 40, SW2 Fa0/6 |
| R1 Gi0/0.30 | 10.23.30.1/24 | — | VLAN 30 |
| R1 Gi0/0.40 | 10.23.40.1/24 | — | VLAN 40 |
| SW1 Gi0/1 ↔ SW2 Gi0/2 | trunk | — | allowed 30,40 |
| SW2 Gi0/1 ↔ R1 Gi0/0 | trunk | — | allowed 30,40 |

## Настройка

- VLAN 30 (WORK), VLAN 40 (SERVERS) на SW1 и SW2.
- Access-порты: SW1 Fa0/2 — VLAN 30; SW2 Fa0/4 — VLAN 30; SW2 Fa0/6 — VLAN 40.
- Транки: SW1 Gi0/1 ↔ SW2 Gi0/2; SW2 Gi0/1 ↔ R1 Gi0/0, allowed vlan 30,40.
- Маршрутизация: router-on-a-stick на R1 (Gi0/0.30 — 10.23.30.1/24, Gi0/0.40 — 10.23.40.1/24).
- ACL: extended ACL_30_TO_40 на R1 Gi0/0.30 in:
  deny ip 10.23.30.0 0.0.0.255 10.23.40.0 0.0.0.255
  permit ip any any

## Проверки

| Источник | Назначение | Проверка | До ACL | После ACL |
|---|---|---|---|---|
| PC-WH (VLAN 30) | PC-DISP (VLAN 30) | ping | успешно | успешно |
| PC-WH (VLAN 30) | SRV (VLAN 40) | ping | успешно | отказ (Destination host unreachable) |
| SRV (VLAN 40) | PC-WH (VLAN 30) | ping | успешно | успешно |

## Выводы show

### SW1 (Switch0)
show vlan brief: VLAN 30 WORK — Fa0/2; VLAN 40 SERVERS.
show interfaces trunk: Gi0/1 trunking, allowed 30,40, forwarding 30,40.

### SW2 (Switch1)
show vlan brief: VLAN 30 WORK — Fa0/4; VLAN 40 SERVERS — Fa0/6.
show interfaces trunk: Gi0/1, Gi0/2 trunking, allowed 30,40, forwarding 30,40.

### R1 (Router0)
show ip interface brief:
Gi0/0.30 — 10.23.30.1/24 — up/up
Gi0/0.40 — 10.23.40.1/24 — up/up

show ip route:
C 10.23.30.0/24 is directly connected, GigabitEthernet0/0.30
C 10.23.40.0/24 is directly connected, GigabitEthernet0/0.40
L 10.23.30.1/32 is directly connected, GigabitEthernet0/0.30
L 10.23.40.1/32 is directly connected, GigabitEthernet0/0.40

show access-lists:
Extended IP access list ACL_30_TO_40
    10 deny ip 10.23.30.0 0.0.0.255 10.23.40.0 0.0.0.255 (8 match(es))
    20 permit ip any any

show ip interface Gi0/0.30:
GigabitEthernet0/0.30 is up, line protocol is up (connected)
Internet address is 10.23.30.1/24
Inbound access list is ACL_30_TO_40

show ip interface Gi0/0.40:
GigabitEthernet0/0.40 is up, line protocol is up (connected)
Internet address is 10.23.40.1/24

## Файлы
- network.pkt — сохранён в Packet Tracer.
- network.md — этот файл.