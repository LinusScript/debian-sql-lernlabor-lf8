# Datenbank Lernfeld08

Dieser Ordner setzt die Ergebnisse aus Aufgabenpaket 1 und 2 als neue
MariaDB-Datenbank um. Der Datenbankname lautet exakt `Datenbank Lernfeld08`.
Wegen des Leerzeichens muss der Name in SQL immer mit Backticks geschrieben
werden.

## Fachlicher Umfang

- 6 Tabellen in dritter Normalform
- 9 Kunden
- 7 Mitarbeiter
- 5 Hersteller
- 6 Artikel
- 9 Verkäufe
- 11 Verkaufspositionen
- schwache Entität `position` mit dem zusammengesetzten Primärschlüssel
  `(verkaufs_id, positions_nr)`

## Dateien

| Datei | Zweck |
| --- | --- |
| `01_datenbank_und_schema.sql` | Datenbank und sechs Tabellen erstellen |
| `02_testdaten.sql` | bereinigte Daten aus der Normalisierung laden |
| `03_pruefungen.sql` | Version, Datenbank, Zeilenzahlen, Beziehungen und Werte prüfen |
| `04_rechte.sql` | vorhandenen Lernkonten passende Rechte geben |
| `05_ap3_funktionspruefung.sql` | Pflichtprüfung mit MariaDB-`tee` und temporärer `db_probe` |
| `06_ap3_start_stopp.sh` | kontrollierten Stopp, Verbindungsausfall und Neustart belegen |

## Installation als Linux-root

Vorhandene Datenbank sichern, falls sie bereits existiert:

```bash
mkdir -p /root/lf8-lernfeld08/backups
mariadb-dump --databases 'Datenbank Lernfeld08' \
  > /root/lf8-lernfeld08/backups/lernfeld08-vorher.sql
```

Beim ersten Aufbau existiert die Datenbank noch nicht; dann entfällt dieser
Sicherungsschritt.

Aufbau:

```bash
mariadb < 01_datenbank_und_schema.sql
mariadb < 02_testdaten.sql
mariadb < 04_rechte.sql
mariadb --table < 03_pruefungen.sql
```

Start und Stopp als Linux-root prüfen:

```bash
./06_ap3_start_stopp.sh
```

Das Skript besitzt eine Wiederanlauf-Garantie: Falls es nach dem Stoppen
unerwartet abbricht, versucht es vor dem Beenden MariaDB erneut zu starten.

## Anmeldung als Lernbenutzer

```bash
mariadb -u sqlstudent -p --database='Datenbank Lernfeld08'
```

Das Kennwort wird verdeckt abgefragt. Es gehört nicht in die Kommandozeile
oder in Git.

## Erste Abfragen

```sql
USE `Datenbank Lernfeld08`;
SHOW TABLES;

SELECT * FROM artikel ORDER BY artikel_id;

SELECT
    v.verkaufs_id,
    k.nachname,
    k.vorname,
    p.positions_nr,
    a.bezeichnung,
    p.menge,
    p.einzelpreis,
    p.menge * p.einzelpreis AS positionsbetrag
FROM verkauf AS v
JOIN kunde AS k ON k.kunden_id = v.kunden_id
JOIN position AS p ON p.verkaufs_id = v.verkaufs_id
JOIN artikel AS a ON a.artikel_id = p.artikel_id
ORDER BY v.verkaufs_id, p.positions_nr;
```

## Datenbank kontrolliert entfernen

Nur wenn die Ergebnisse gesichert und die Löschung ausdrücklich beabsichtigt
ist:

```sql
DROP DATABASE `Datenbank Lernfeld08`;
```
