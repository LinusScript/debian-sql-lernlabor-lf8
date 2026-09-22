#!/usr/bin/env bash
set -euo pipefail

if (( EUID != 0 )); then
    printf 'Dieses Skript muss als Linux-root ausgeführt werden.\n' >&2
    exit 1
fi

log_dir=/root/lf8-lernfeld08/logs
mkdir -p "$log_dir"
chmod 700 "$log_dir"
log_file="$log_dir/ap3-start-stopp-$(date +%Y%m%d-%H%M%S).txt"

exec > >(tee "$log_file") 2>&1

ensure_mariadb_started() {
    if ! systemctl is-active --quiet mariadb; then
        systemctl start mariadb
    fi
}
trap ensure_mariadb_started EXIT

printf '%s\n' '=== A3.4 Start und Stopp testen ==='
printf 'Zeit: %s\n' "$(date --iso-8601=seconds)"
printf 'Host: %s\n' "$(hostname)"

printf '%s\n' '--- Ausgangszustand ---'
systemctl is-active mariadb
mariadb -NBe "SELECT VERSION() AS version_vorher;"

printf '%s\n' '--- MariaDB kontrolliert stoppen ---'
systemctl stop mariadb
stop_status=$(systemctl is-active mariadb || true)
printf 'Status nach Stopp: %s\n' "$stop_status"

printf '%s\n' '--- Verbindung muss jetzt scheitern ---'
if mariadb --connect-timeout=3 -NBe "SELECT VERSION();"; then
    printf '%s\n' 'FEHLER: Verbindung war trotz gestopptem Dienst möglich.'
    exit 1
else
    printf '%s\n' 'Erwartetes Ergebnis: Keine Verbindung bei gestopptem Dienst.'
fi

printf '%s\n' '--- Unnötige Dienste bleiben aktiv ---'
systemctl is-active apache2
systemctl is-active cockpit.socket

printf '%s\n' '--- MariaDB erneut starten ---'
systemctl start mariadb
systemctl is-active mariadb
mariadb -NBe "SELECT VERSION() AS version_nachher;"

trap - EXIT
printf 'Protokoll: %s\n' "$log_file"
printf '%s\n' '=== Prüfung erfolgreich beendet ==='
