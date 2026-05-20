#!/bin/bash
echo "Membuat backup volume database..."
docker compose down

# Ambil nama volume yang spesifik untuk project ini
VOLUME_NAME="tugaspraktikum1_db-data"
FILENAME="barangdb-backup-$(date +%Y%m%d-%H%M%S).tar.gz"

echo "Volume: $VOLUME_NAME"

MSYS_NO_PATHCONV=1 docker run --rm \
  -v "${VOLUME_NAME}:/data" \
  -v "$(pwd)/backups:/backup" \
  alpine tar czf /backup/$FILENAME -C /data .

echo "Backup berhasil dibuat: backups/$FILENAME"
docker compose up -d
echo "Stack dijalankan kembali."
