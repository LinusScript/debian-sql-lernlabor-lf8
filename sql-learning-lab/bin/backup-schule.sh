#!/usr/bin/env bash
set -euo pipefail

backup_dir="${HOME}/sql-lab/backups"
mkdir -p "$backup_dir"
chmod 700 "$backup_dir"
backup_file="${backup_dir}/schule-$(date +%Y%m%d-%H%M%S).sql"

printf 'Sicherung nach %s\n' "$backup_file"
mariadb-dump \
    --user=sqlstudent \
    --password \
    --single-transaction \
    --routines \
    --triggers \
    --events \
    schule > "$backup_file"
chmod 600 "$backup_file"
printf 'Sicherung abgeschlossen.\n'
