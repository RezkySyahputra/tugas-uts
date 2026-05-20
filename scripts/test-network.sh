#!/bin/bash
echo "Menguji pemisahan network Docker Compose..."
echo ""

echo "1. Menguji web -> db (harusnya GAGAL)"
docker compose exec -T web python -c "
import socket
try:
    socket.gethostbyname('db')
    print('GAGAL: web bisa resolve db (tidak sesuai desain!)')
except:
    print('OK: web tidak dapat mengakses db. Ini sesuai desain.')
"

echo ""
echo "2. Menguji api -> db (harusnya BERHASIL)"
docker compose exec -T api python -c "
import socket
try:
    ip = socket.gethostbyname('db')
    print(f'OK: api dapat mengakses db melalui backend network. IP: {ip}')
except:
    print('GAGAL: api tidak bisa resolve db')
"

echo ""
echo "3. Menguji web -> api (harusnya BERHASIL)"
docker compose exec -T web python -c "
import socket
try:
    ip = socket.gethostbyname('api')
    print(f'OK: web dapat mengakses api melalui frontend network. IP: {ip}')
except:
    print('GAGAL: web tidak bisa resolve api')
"

echo ""
echo "Ringkasan pengujian:"
echo "- web -> db: expected failed"
echo "- api -> db: expected success"
echo "- web -> api: expected success"
