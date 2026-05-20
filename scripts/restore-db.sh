#!/bin/bash
BACKUP_FILE=$1

if [ -z "$BACKUP_FILE" ]; then
  echo "Usage: ./scripts/restore-db.sh <nama-file-backup>"
  exit 1
fi

VOLUME_NAME="tugaspraktikum1_db-data"

echo "Restore dari: $BACKUP_FILE"
docker compose down

docker volume rm "$VOLUME_NAME" 2>/dev/null || true
docker volume create "$VOLUME_NAME"
echo "Volume baru dibuat."

MSYS_NO_PATHCONV=1 docker run --rm \
  -v "${VOLUME_NAME}:/data" \
  -v "$(pwd)/backups:/backup" \
  alpine tar xzf /backup/$(basename $BACKUP_FILE) -C /data

echo "Restore berhasil."
docker compose up -d
echo "Stack dijalankan kembali."
