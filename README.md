# Debian-, Linux- und SQL-Lernlabor

Dieses private Lernrepository dokumentiert den Aufbau einer Debian-13-VM vom
Linux-Terminal bis zum vollständigen MariaDB-Lernserver. Es verbindet
Systemadministration, SQL-Grundlagen, Datenmodellierung, Rechteverwaltung und
die Nachweise für die Themenwoche LF8.

## Was im Lernserver enthalten ist

- Debian 13 (Trixie) mit XFCE und LightDM
- MariaDB als relationales Datenbankmanagementsystem
- Apache und PHP für lokale Webwerkzeuge
- phpMyAdmin und Adminer zur grafischen Datenbankverwaltung
- Cockpit zur grafischen Serververwaltung
- Datenbank `schule` mit normalisiertem Verkaufsschema und Testdaten
- Terminalbasierte SQL-Sitzungen mit Protokolldateien
- Shell-Audit für interaktive Befehle
- Übungen, Fehlerfälle, Rollen, Integritätstests und ePortfolio-Vorlage

## Einstieg

| Ziel | Dokument |
| --- | --- |
| Gesamtsystem verstehen | [Systemübersicht](docs/01-systemuebersicht.md) |
| Installation nachvollziehen | [Installation und Wiederaufbau](docs/02-installation-und-wiederaufbau.md) |
| Weboberflächen unterscheiden | [Weboberflächen](docs/03-weboberflaechen.md) |
| SQL im Terminal und Logs nutzen | [Terminal und Protokollierung](docs/04-terminal-und-protokollierung.md) |
| Verbindungs- und APT-Fehler lösen | [Fehlerbehebung](docs/05-fehlerbehebung.md) |
| Nach Bewertungsbogen lernen | [Lernpfad und Bewertung](docs/06-lernpfad-und-bewertung.md) |
| Fachgespräch vorbereiten | [Präsentationsleitfaden](docs/07-praesentationsleitfaden.md) |
| Aufgabenpaket 3 nachweisen | [Einrichtungsprotokoll](sql-learning-lab/portfolio/AUFGABENPAKET-3.md) |
| Aufgabenpaket 4 bearbeiten | [SQL und Datenbankaufbau](sql-learning-lab/aufgabenpaket-4/README.md) |
| Aufgabenpaket 5 bearbeiten | [Benutzer und Rechte](sql-learning-lab/aufgabenpaket-5/README.md) |
| systematisch weiterlernen | [Lernplan zum Datenbankexperten](sql-learning-lab/LERNPLAN-DATENBANK-EXPERTE.md) |
| Zugangsdaten sicher behandeln | [Sicherheit](SECURITY.md) |
| SQL praktisch üben | [SQL-Lernlabor](sql-learning-lab/README.md) |

## Architektur

```mermaid
flowchart LR
    B[Browser] -->|HTTP 80| A[Apache Dashboard]
    B -->|HTTP 80| P[phpMyAdmin]
    B -->|HTTP 80| D[Adminer]
    B -->|HTTPS 9090| C[Cockpit]
    T[Terminal / MariaDB-Client] -->|lokal 3306| M[(MariaDB)]
    P --> M
    D --> M
    S[SQL-Skripte] --> T
    T --> L[SQL-Sitzungslogs]
    H[Bash-Sitzung] --> Q[Shell-Audit-Log]
```

Der MariaDB-Port `3306` muss für dieses lokale Lernlabor nicht im Netzwerk
freigegeben werden. Terminal, phpMyAdmin und Adminer greifen auf dem Server
lokal auf MariaDB zu.

## Schnellstart auf der Debian-VM

```bash
cd ~/sql-lab
./bin/check-lab.sh
./bin/start-sql-session.sh
```

In MariaDB helfen diese ersten Befehle:

```sql
SHOW DATABASES;
USE schule;
SHOW TABLES;
SELECT * FROM artikel ORDER BY artikel_id;
SELECT * FROM v_verkaufsuebersicht ORDER BY verkauf_id, positions_nr;
```

## Lokale Webadressen

Die aktuelle VM-Adresse lautet `192.168.64.7`:

- Dashboard: <http://192.168.64.7/>
- phpMyAdmin: <http://192.168.64.7/phpmyadmin/>
- Adminer: <http://192.168.64.7/adminer/>
- Cockpit: <https://192.168.64.7:9090/>

Die IP-Adresse kann sich nach einem Neustart oder einer Änderung der
VM-Netzwerkkonfiguration ändern. Mit `ip -br address` wird die aktuelle Adresse
geprüft.

## Empfohlene Lernreihenfolge

1. Systemübersicht lesen und Dienste, Clients und Ports erklären.
2. Normalisierung und Datenmodelle im Ordner `sql-learning-lab/modelle/`
   durcharbeiten.
3. Schema und Testdaten aus `sql-learning-lab/sql/` nachvollziehen.
4. Sechs Abfragen, sichere Änderungen und drei Fehlerfälle ausführen.
5. Integritätsregeln und Rollen praktisch testen.
6. Aufgabenpaket 3 mit dem Einrichtungsprotokoll nachvollziehen.
7. Aufgabenpaket 4 mit den drei Aufbauskripten und echten `tee`-Nachweisen
   nachvollziehen.
8. Aufgabenpaket 5 mit Rechtematrix und praktischen Positiv- und Negativtests
   nachvollziehen.
9. Den zwölfwöchigen Lernplan für die weitere Vertiefung verwenden.
10. Eigene Terminalausgaben in das ePortfolio übernehmen.
11. Mit der Bewertungsmatrix prüfen, welche Nachweise noch fehlen.
12. Fachfragen aus dem Präsentationsleitfaden laut beantworten.

## Repository-Struktur

```text
.
├── README.md
├── SECURITY.md
├── docs/                       Gesamtdokumentation und Lernpfad
├── kapitel/                    Linux-Grundlagen
├── aufgaben/                   Linux-Übungen
├── befehle/                    Linux-Befehlsübersicht
├── notizen/                    Eigene Notizen
├── debian-server-config/       Dashboard- und Shell-Audit-Konfiguration
└── sql-learning-lab/
    ├── bin/                    Prüf-, Sitzungs- und Backupskripte
    ├── modelle/                Normalisierung, Chen und relationales Modell
    ├── sql/                    Ausführbare SQL-Lernskripte
    ├── portfolio/              ePortfolio-Vorlage
    ├── aufgabenpaket-4/        SQL-Aufbau, Dokumentation und echte Nachweise
    ├── aufgabenpaket-5/        Benutzer, Rechte und Zugriffstests
    └── LERNPLAN-DATENBANK-EXPERTE.md
```

## Nachweise richtig dokumentieren

Ein guter Nachweis enthält nicht nur den SQL-Befehl, sondern vier Teile:

1. Ziel: Was soll geprüft oder verändert werden?
2. Befehl: Welche Anweisung wurde verwendet?
3. Ergebnis: Welche Ausgabe oder Fehlermeldung erschien?
4. Erklärung: Warum ist das Ergebnis fachlich richtig?

Die vorbereiteten Dateien sind Lernmaterial. Eigene Ausgaben, Begründungen und
Reflexionen müssen selbst ergänzt werden, damit das ePortfolio die eigene
Leistung belegt.

## Git-Arbeitsablauf

```bash
git status
git add .
git commit -m "Lernnachweis ergänzen"
git push
```

Vor jedem Push prüfen, dass keine Passwörter, Tokens, privaten Schlüssel,
Datenbank-Dumps oder persönlichen Logdateien enthalten sind.
