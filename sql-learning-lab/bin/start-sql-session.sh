#!/usr/bin/env bash
set -euo pipefail

lab_dir="${HOME}/sql-lab"
log_dir="${lab_dir}/logs"
mkdir -p "$log_dir"
chmod 700 "$log_dir"
log_file="${log_dir}/mariadb-$(date +%Y%m%d-%H%M%S).log"

printf 'MariaDB-Lernsitzung\n'
printf 'Logdatei: %s\n' "$log_file"
printf 'Das Passwort wird verdeckt abgefragt.\n\n'

exec mariadb \
    --user=sqlstudent \
    --password \
    --database=schule \
    --tee="$log_file"
