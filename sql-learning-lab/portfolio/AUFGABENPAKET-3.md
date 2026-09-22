# Aufgabenpaket 3: Datenbankmanagementsystem einrichten

Name: ____________________

Klasse: ____________________

Lerngruppe: ____________________

Durchgeführt am 22.09.2026 auf der Debian-VM `debian-vm` unter
`192.168.64.7`.

## Ziel

Ich prüfe eine vorhandene MariaDB-Umgebung, dokumentiere Produkt, Version,
Port und Startweg, protokolliere eine Funktionsprüfung mit `tee` und teste das
kontrollierte Stoppen und Starten. Anschließend setze ich das normalisierte
Modell aus Aufgabenpaket 1 und 2 als Datenbank `Datenbank Lernfeld08` um.

## A3.1: Umgebung auswählen und vorbereiten

### Vergleich

| Kriterium | UniServer Zero | XAMPP | Native MariaDB auf Debian |
| --- | --- | --- | --- |
| Plattform | vor allem portable Windows-Umgebung | gebündelte Entwicklungsumgebung | direkt in Debian integriert |
| Installation | portabel nach dem Entpacken | eigenes Paket mit mehreren Komponenten | reproduzierbar über `apt` |
| Dienststeuerung | UniController | XAMPP-Control-Panel | `systemctl` |
| SQL-Konsole | enthaltene MySQL-/MariaDB-Werkzeuge | enthaltene Werkzeuge | `mariadb`-Client über SSH |
| Verwaltungsoberfläche | je nach Paket | phpMyAdmin | phpMyAdmin und Adminer vorhanden |
| Protokollierung | paketabhängig | paketabhängig | MariaDB-`tee`, `journalctl` und Shell-Audit |

### Entscheidung

Ich verwende die bereits vorhandene native MariaDB-Installation auf Debian.
Die Aufgabenstellung erlaubt eine geeignete vorhandene Installation. Meine
Entscheidung beruht auf mindestens drei Kriterien:

1. MariaDB ist bereits lauffähig und mit den geforderten SQL-Anweisungen
   kompatibel.
2. Installation, Start und Stopp sind mit `apt` und `systemctl`
   reproduzierbar.
3. Die Arbeit erfolgt hauptsächlich in der SQL-Konsole und kann mit `tee`
   protokolliert werden.
4. phpMyAdmin und Adminer stehen ergänzend zur visuellen Kontrolle bereit.
5. Es wird kein paralleler XAMPP-/UniServer-Datenbankdienst benötigt, der Port
   `3306` belegen könnte.

MySQL Workbench wird wegen möglicher Unterschiede zu MariaDB nicht verwendet.

### Ziel- und Dokumentationsordner

```text
/root/lf8-lernfeld08/
├── sql/       SQL-Dateien und Start-/Stopp-Skript
├── logs/      Funktions-, Port-, Daten- und Betriebsprotokolle
└── backups/   Sicherungen vor einem erneuten Aufbau
```

### Rückfallweg

Die bestehende Datenbank `schule` bleibt unverändert. Eine schon vorhandene
`Datenbank Lernfeld08` wird vor einem Neuaufbau mit `mariadb-dump` gesichert.
Beim ersten Aufbau war keine Sicherung erforderlich, weil die Datenbank noch
nicht existierte. Das Schema und alle Übungsdaten lassen sich aus den
versionierten SQL-Dateien reproduzieren.

## A3.2: Server installieren oder vorbereiten

### Produkt und Version

| Bestandteil | Ergebnis |
| --- | --- |
| Betriebssystem | Debian GNU/Linux 13 (Trixie) |
| DBMS | MariaDB Server |
| Serverversion | `11.8.6-MariaDB-0+deb13u1` |
| Client | MariaDB-Konsolenclient 15.2 |
| Host | `debian-vm` |
| Port | `3306` |
| Bindung | `127.0.0.1:3306` |
| Dienst | `mariadb.service` |
| Startweg | `systemctl start mariadb` |
| Datenverzeichnis | `/var/lib/mysql` |

Die Bindung an `127.0.0.1` ist für das Lernlabor sinnvoll: MariaDB ist nicht
direkt im VM-Netz veröffentlicht. SSH, phpMyAdmin und Adminer ermöglichen den
benötigten Zugriff.

### Reproduzierbare Installation

```bash
apt update
apt install mariadb-server mariadb-client
systemctl enable --now mariadb
mariadb --version
systemctl status mariadb --no-pager
```

Für reine SQL-Arbeit genügt MariaDB. Apache wird nur für das Dashboard,
phpMyAdmin und Adminer benötigt. Die vorhandenen, aber für den Datenbankstart
nicht benötigten Dienste wurden während der Start-/Stopp-Prüfung nicht beendet.

## A3.3: Verbindung und Version prüfen

### Lokale Verbindung

Als Linux-`root` wurde der lokale MariaDB-Administrator über den Unix-Socket
verwendet:

```bash
mariadb
```

### Protokollierung mit tee

```sql
tee /root/lf8-lernfeld08/logs/ap3-funktionspruefung.txt

SELECT VERSION() AS mariadb_version;
SELECT @@hostname AS server, @@port AS port;
SHOW DATABASES;

DROP DATABASE IF EXISTS db_probe;
CREATE DATABASE db_probe;
SHOW DATABASES LIKE 'db_probe';
DROP DATABASE db_probe;
SHOW DATABASES LIKE 'db_probe';

notee
```

### Ergebnis

```text
mariadb_version: 11.8.6-MariaDB-0+deb13u1 from Debian
server: debian-vm
port: 3306
db_probe nach CREATE sichtbar: ja
db_probe nach DROP vorhanden: nein
```

Portprüfung:

```bash
ss -ltnp | grep ':3306 '
```

Ergebnis: MariaDB lauscht lokal auf `127.0.0.1:3306`.

## A3.4: Start und Stopp testen

Die Prüfung wurde mit `06_ap3_start_stopp.sh` durchgeführt. Das Skript besitzt
eine Wiederanlauf-Garantie, damit MariaDB auch nach einem unerwarteten Fehler
erneut gestartet wird.

### Betriebsprotokoll

```text
Ausgangszustand MariaDB: active
Version vorher: 11.8.6-MariaDB-0+deb13u1
Status nach systemctl stop mariadb: inactive
Verbindungsversuch: ERROR 2002, Socket nicht erreichbar
Apache währenddessen: active
Cockpit währenddessen: active
Status nach systemctl start mariadb: active
Version nachher: 11.8.6-MariaDB-0+deb13u1
Skript-Rückgabewert: 0
```

Serverprotokoll:

```text
/root/lf8-lernfeld08/logs/ap3-start-stopp-20260922-123635.txt
```

Der Verbindungsausfall war erwartet und belegt, dass wirklich der
Datenbankserver beendet war. Unnötige Dienste blieben aktiv.

## Neue Datenbank `Datenbank Lernfeld08`

### Aufbau

```bash
mariadb < /root/lf8-lernfeld08/sql/01_datenbank_und_schema.sql
mariadb < /root/lf8-lernfeld08/sql/02_testdaten.sql
mariadb < /root/lf8-lernfeld08/sql/04_rechte.sql
mariadb --table < /root/lf8-lernfeld08/sql/03_pruefungen.sql
```

### Tabellen und Zeilenzahlen

| Tabelle | Aufgabe | Zeilen |
| --- | --- | ---: |
| `kunde` | bereinigte Kundendaten | 9 |
| `mitarbeiter` | eindeutige Verkaufsmitarbeiter | 7 |
| `hersteller` | Hersteller und Herstellerland | 5 |
| `artikel` | Artikel mit Herstellerbezug | 6 |
| `verkauf` | Zuordnung Kunde und Mitarbeiter | 9 |
| `position` | Artikel, Menge und Einzelpreis je Verkauf | 11 |

Die Zahlen stimmen mit der Normalisierung überein: Aus neun Rohzeilen werden
elf Positionen, weil Verkauf 6 und Verkauf 9 jeweils zwei Artikel enthalten.

### Schlüssel und Beziehungen

- `kunde.kunden_id`, `mitarbeiter.mitarbeiter_id`,
  `hersteller.hersteller_id`, `artikel.artikel_id` und
  `verkauf.verkaufs_id` sind künstliche Primärschlüssel.
- `position` ist eine schwache Entität.
- Der Primärschlüssel von `position` ist
  `(verkaufs_id, positions_nr)`.
- `positions_nr` ist nur innerhalb eines Verkaufs eindeutig und damit der
  partielle Schlüssel.
- Das Löschen eines Verkaufs löscht seine Positionen mit `ON DELETE CASCADE`.
- Referenzierte Kunden, Mitarbeiter, Hersteller und Artikel werden durch
  `ON DELETE RESTRICT` geschützt.

### Kontrollierte Verkaufswerte

| Verkauf | Positionen | Gesamtwert |
| ---: | ---: | ---: |
| 1 | 1 | 20,00 € |
| 2 | 1 | 30,00 € |
| 3 | 1 | 300,00 € |
| 4 | 1 | 20,00 € |
| 5 | 1 | 1.000,00 € |
| 6 | 2 | 820,00 € |
| 7 | 1 | 2.500,00 € |
| 8 | 1 | 2.500,00 € |
| 9 | 2 | 60,00 € |

Damit sind auch die mehrdeutigen Rohwerte aus Aufgabenpaket 1 nachvollziehbar
auf einzelne Positionen verteilt.

### Lernkonten und Rechte

| Konto | Rechte auf `Datenbank Lernfeld08` |
| --- | --- |
| `sqlstudent@localhost` | alle Rechte innerhalb der Lerndatenbank |
| `sql_leser@localhost` | `SELECT` |
| `sql_pflege@localhost` | `SELECT`, `INSERT`, `UPDATE`, `DELETE` |
| `sql_entwicklung@localhost` | alle Rechte innerhalb der Lerndatenbank |

Anmeldung als Lernbenutzer:

```bash
mariadb -u sqlstudent -p --database='Datenbank Lernfeld08'
```

Der Datenbankname enthält ein Leerzeichen. Innerhalb von SQL wird er deshalb
so geschrieben:

```sql
USE `Datenbank Lernfeld08`;
```

## Eigene Reflexion

Diese vier Punkte in eigenen Worten ergänzen:

1. Welche Entscheidung bei der Werkzeugwahl kann ich besonders gut begründen?
2. Welche Schwierigkeit trat bei Verbindung, Port, Rechten oder Datenmodell
   auf und wie habe ich die Ursache geprüft?
3. Warum ist das `tee`-Protokoll für meinen Lösungsweg nützlich?
4. Welchen konkreten SQL-Schritt übe ich als Nächstes und woran erkenne ich,
   dass ich ihn beherrsche?

Keine fertige Reflexion übernehmen. Im Fachgespräch muss der persönliche
Lernweg anhand eines eigenen Beispiels erklärt werden können.
