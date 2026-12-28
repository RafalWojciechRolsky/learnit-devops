# Karta pakietu: ufw

Data: 2026-12-28.

## Co to jest

`ufw` (Uncomplicated Firewall) to front-end do iptables do zarządzania zaporą sieciową.

## Wersje

- zainstalowana: `0.36.2-9build1`
- kandydująca: `0.36.2-9build1`

## Repozytorium

- Origin: Ubuntu
- mirror: `https://mirror.hetzner.com/ubuntu/packages`
- suite: `resolute`
- komponent: `main`

## Zależności

- `iptables`
- `procps`
- `ucf`
- `python3:any`
- `debconf (>= 0.5) | debconf-2.0`
- Suggests: `rsyslog`
- Breaks: `iptables-persistent`, `netfilter-persistent`

## Pliki

- liczba plików: 123

## Konfiguracja

Katalogi: `/etc/ufw` i `/etc/default`.

Pliki uzyskane z `dpkg -L`:

- `/etc/default/ufw`
- `/etc/ufw/sysctl.conf`
- `/etc/ufw/applications.d`
- `/etc/logrotate.d/ufw`
- `/etc/rsyslog.d/20-ufw.conf`
- `/etc/init.d/ufw`

## Jak sprawdzone

- `apt policy ufw`
- `apt show ufw`
- `apt-cache depends ufw`
- `dpkg -L ufw | wc -l`
- `dpkg -L ufw | grep '^/etc/'`
