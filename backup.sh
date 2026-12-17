#!/bin/bash
# Makes a copy of the database into the backups folder
mkdir -p backups
FILE="backups/db-$(date +%Y%m%d-%H%M).sql"
docker compose exec -T db sh -c 'mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"' > "$FILE"
echo "Backup saved: $FILE"
ls -lh backups
