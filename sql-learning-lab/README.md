# SQL-Lernlabor

Dieses Lernlabor bildet den vollständigen Weg von Rohdaten über Modellierung und Normalisierung bis zur laufenden MariaDB-Datenbank ab. Alle Übungen arbeiten mit der Datenbank `schule`.

## Schnellstart

```bash
cd ~/sql-lab
./bin/check-lab.sh
./bin/start-sql-session.sh
```

Anmeldung:

- Benutzer: `sqlstudent`
- Datenbank: `schule`
- Passwort wird sicher abgefragt. Es gehört nicht in die Befehlszeile.

Die protokollierte MariaDB-Sitzung landet automatisch in `~/sql-lab/logs/`.

## Lernreihenfolge

1. `modelle/normalisierung.md`: Funktionale Abhängigkeiten, Anomalien und 1NF bis 3NF.
2. `modelle/chen.svg`: Chen-Modell mit schwacher Entität und identifizierender Beziehung.
3. `modelle/relationales-modell.md`: Relationales Modell in Krähenfußnotation.
4. `sql/00_rohskript_mit_fehlern.sql`: Fünf Fehler finden und begründen.
5. `sql/01_schema.sql`: Erstellreihenfolge, Datentypen, Schlüssel, NULL-Regeln und Indizes.
6. `sql/02_testdaten.sql`: Fünf Artikel und drei Verkaufsfälle.
7. `sql/03_select_beispiele.sql`: Sechs SELECT-Abfragen mit WHERE, ORDER BY, COUNT und AVG.
8. `sql/04_aenderungen_sicher.sql`: UPDATE und DELETE mit Transaktion sowie Vorher-Nachher-Vergleich.
9. `sql/05_integritaetstests.sql`: RESTRICT, CASCADE, SET NULL sowie gültige und ungültige Fälle.
10. `sql/06_rollen_und_rechte.sql`: Drei Rollen mit CREATE USER, GRANT, REVOKE und DROP USER.
11. `sql/07_fehlerfaelle.sql`: Drei typische Fehler analysieren und korrigieren.
12. `portfolio/VORLAGE.md`: Belege, Ergebnisse, Schwierigkeiten und Reflexion dokumentieren.

## Lernfeld08-Datenbank aus Aufgabenpaket 1 bis 3

Der Ordner [`lernfeld08/`](lernfeld08/README.md) enthält die neue Datenbank
`Datenbank Lernfeld08` mit den sechs Tabellen aus dem 3NF-/EER-Modell, den
bereinigten neun Verkäufen und den elf Positionen. Das tatsächlich
durchgeführte Einrichtungs- und Betriebsprotokoll steht in
[`portfolio/AUFGABENPAKET-3.md`](portfolio/AUFGABENPAKET-3.md).

## Aufgabenpaket 4: SQL und Datenbankaufbau

Der Ordner [`aufgabenpaket-4/`](aufgabenpaket-4/README.md) enthält die drei
geforderten Aufbauskripte `01_struktur.sql`, `02_integritaet.sql` und
`03_testdaten.sql`, die Konsolenübungen mit `tee` sowie eine vollständige
ePortfolio-Dokumentation. Dafür wird die getrennte Datenbank
`dbverkauf_ap4` verwendet; `Datenbank Lernfeld08` bleibt unverändert.

## Aufgabenpaket 5: Benutzer und Rechte

Der Ordner [`aufgabenpaket-5/`](aufgabenpaket-5/README.md) dokumentiert die
Rechtematrix, lokale Konten, `GRANT`, praktische Positiv- und Negativtests,
die MariaDB-Systemobjekte für Rechte sowie `REVOKE` und `DROP USER`.
Entsprechend der Aufgabenstellung werden die Befehle direkt in der Konsole
ausgeführt. Es gibt dafür keine zusätzlichen SQL-Skripte.

Der [Lernplan zum Datenbankexperten](LERNPLAN-DATENBANK-EXPERTE.md) verbindet
alle Bewertungsbereiche mit einem zwölfwöchigen Übungsprogramm.

## Weboberflächen

- Startseite: `http://192.168.64.7/`
- phpMyAdmin: `http://192.168.64.7/phpmyadmin/`
- Adminer: `http://192.168.64.7/adminer/`
- Cockpit: `https://192.168.64.7:9090/`

Die Übungen sind für die Arbeit im Terminal ausgelegt. Die Weboberflächen dienen zum Gegenprüfen und Visualisieren.

## Datenbankrollen

| Benutzer | Zweck | Typische Rechte |
| --- | --- | --- |
| `sql_leser` | nur lesen | `SELECT` |
| `sql_pflege` | Daten pflegen | `SELECT`, `INSERT`, `UPDATE`, `DELETE` |
| `sql_entwicklung` | Schema und Daten bearbeiten | Rechte auf `schule.*` |

Diese Konten funktionieren ausschließlich auf `localhost`. Sie sind für die
isolierte Lern-VM bestimmt und nicht für einen öffentlichen Server. Die
Beispielkennwörter im Übungsskript müssen nach der Rechteübung geändert werden
und gehören nicht in das ePortfolio.

## Werkzeugwahl

- Terminal: Hauptwerkzeug für nachvollziehbare, protokollierte SQL-Arbeit.
- phpMyAdmin: umfangreiche visuelle Kontrolle von Tabellen und Schlüsseln.
- Adminer: schlanke zweite Oberfläche für schnelle Prüfungen.
- Cockpit: Verwaltung von Debian-Diensten und Serverprotokollen.

Eine ausführliche Erklärung steht in
[`docs/03-weboberflaechen.md`](../docs/03-weboberflaechen.md).

## Sicherung und Wiederherstellung

Sicherung erstellen:

```bash
~/sql-lab/bin/backup-schule.sh
```

Schema und Testdaten neu aufbauen:

```bash
mariadb -u sqlstudent -p schule < ~/sql-lab/sql/01_schema.sql
mariadb -u sqlstudent -p schule < ~/sql-lab/sql/02_testdaten.sql
```

Vor größeren Änderungen immer zuerst sichern. Die Sicherungen liegen in `~/sql-lab/backups/`.

## Protokollierung

- SQL-Sitzungen: `~/sql-lab/logs/mariadb-*.log`
- Interaktive Bash-Befehle: `/var/log/shell-audit/commands.log`
- MariaDB-Dienstprotokoll: `sudo journalctl -u mariadb`
- Apache-Protokolle: `/var/log/apache2/`

Passwörter und Tokens niemals direkt als Befehlsargument eingeben.

Hinweis: `information_schema.TABLES.TABLE_ROWS` liefert bei InnoDB häufig nur eine Schätzung. Für einen exakten Nachweis wird je Tabelle `COUNT(*)` verwendet.
