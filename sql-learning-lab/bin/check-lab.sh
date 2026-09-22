#!/usr/bin/env bash
set -euo pipefail

printf '%s\n' '--- MariaDB-Version ---'
mariadb --version
printf '%s\n' '--- Dienststatus ---'
systemctl --no-pager --full is-active mariadb apache2 cockpit.socket
printf '%s\n' '--- Ports ---'
ss -ltn | grep -E ':(80|3306|9090)[[:space:]]'
printf '%s\n' '--- Tabellen und Zeilenzahlen ---'
sudo mariadb -NBe "
SELECT 'roh_artikel', COUNT(*) FROM schule.roh_artikel
UNION ALL SELECT 'kategorien', COUNT(*) FROM schule.kategorien
UNION ALL SELECT 'lieferanten', COUNT(*) FROM schule.lieferanten
UNION ALL SELECT 'artikel', COUNT(*) FROM schule.artikel
UNION ALL SELECT 'kunden', COUNT(*) FROM schule.kunden
UNION ALL SELECT 'verkaeufe', COUNT(*) FROM schule.verkaeufe
UNION ALL SELECT 'verkaufspositionen', COUNT(*) FROM schule.verkaufspositionen;"
printf '%s\n' '--- Lernkonten ---'
sudo mariadb -NBe "
SELECT User, Host
FROM mysql.user
WHERE User IN ('sqlstudent','sql_leser','sql_pflege','sql_entwicklung')
ORDER BY User;"
