# Terminal und Protokollierung

## MariaDB-Sitzung starten

```bash
cd ~/sql-lab
./bin/start-sql-session.sh
```

Das Skript:

1. erzeugt bei Bedarf `~/sql-lab/logs/`,
2. setzt private Verzeichnisrechte,
3. erstellt eine zeitgestempelte Logdatei,
4. fragt das Kennwort verdeckt ab,
5. verbindet sich als `sqlstudent` mit `schule`,
6. aktiviert MariaDB-`tee` für Ein- und Ausgaben.

Innerhalb des Clients:

```sql
status;
SHOW TABLES;
SELECT COUNT(*) AS anzahl_artikel FROM artikel;
notee;
exit;
```

`tee` protokolliert Ein- und Ausgaben. `notee` beendet die Protokollierung.

## SQL-Datei ausführen

Interaktiv mit sichtbaren Ergebnissen:

```sql
SOURCE /home/linus/sql-lab/sql/03_select_beispiele.sql;
```

Direkt aus der Shell:

```bash
mariadb -u sqlstudent -p schule < ~/sql-lab/sql/03_select_beispiele.sql
```

Für erwartete SQL-Fehler wird `--force` benutzt, damit die folgenden Tests
weiterlaufen:

```bash
mariadb --force -u sqlstudent -p schule \
  < ~/sql-lab/sql/05_integritaetstests.sql
```

## Shell-Audit

Die Serverkonfiguration schreibt interaktive Bash-Befehle nach:

```text
/var/log/shell-audit/commands.log
```

Verwendete Dateien:

- `debian-server-config/shell-audit.sh`
- `debian-server-config/30-shell-audit.conf`
- `debian-server-config/shell-audit.logrotate`

Das Audit hilft, den Lösungsweg später zu rekonstruieren. Es ist kein Ersatz
für ein erklärtes ePortfolio: Ein Befehl zeigt noch nicht, ob seine Wirkung
verstanden wurde.

## Wichtige Systemprotokolle

```bash
sudo journalctl -u mariadb --since today
sudo journalctl -u apache2 --since today
sudo journalctl -u cockpit.socket --since today
sudo tail -n 100 /var/log/apache2/error.log
```

Mit `journalctl -f` oder `tail -f` können neue Meldungen live beobachtet
werden. Abbruch erfolgt mit `Strg+C`.

## Nachweis für das ePortfolio

Für jede wichtige Übung diese Struktur verwenden:

```text
Datum und Ziel:
Ausgeführter Befehl:
Erwartung:
Tatsächliches Ergebnis:
Erklärung:
Fehler und Korrektur:
```

Vor dem Einfügen in das Portfolio Kennwörter, Tokens, private IP-Adressen aus
anderen Netzen und nicht benötigte personenbezogene Daten entfernen.

## Nützliche MariaDB-Befehle

```sql
status;
SELECT VERSION();
SHOW DATABASES;
USE schule;
SHOW TABLES;
DESCRIBE artikel;
SHOW CREATE TABLE artikel\G
SHOW INDEX FROM artikel;
SHOW GRANTS;
```

`\G` zeigt breite Ergebnisse vertikal und verbessert dadurch die Lesbarkeit.
