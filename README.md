# Инструкция по установке

## Создание секретов

pwgen -s 64 1 > reg_token
pwgen -s 64 1 > turn_secret

## Конфигурация

### coturn

**В coturn.conf изменить:**
- listening-port
- min-port
- max-port
- static-auth-secret

### tuwunel

**В tuwunel.toml изменить:**
- server_name
- turn_uris

**Так же можно обратить внимание на:**
- port
- max_request_size
- allow_registration
- allow_federation
- trusted_servers

> В случае изменения порта необходимо так же изменить его в docker-compose.yml и сервисе nginx

### nginx

Сервис для nginx содержится в файле matrix.example.ru
Необхоимо изменить сертификаты и server_name, а так же ip и порты при необхоимости