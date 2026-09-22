# Systemübersicht

## Die vier Schichten

Das Lernsystem besteht aus vier Schichten:

1. Debian stellt Betriebssystem, Benutzer, Netzwerk und Dienste bereit.
2. MariaDB speichert Tabellen, Beziehungen, Benutzer und Rechte.
3. Clients wie `mariadb`, phpMyAdmin und Adminer senden SQL an MariaDB.
4. Apache und Cockpit stellen Weboberflächen für Datenbank und Server bereit.

## Server, Dienst, Client und Port

| Begriff | Bedeutung | Beispiel im Lernlabor |
| --- | --- | --- |
| Server | Rechner oder Programm, das einen Dienst anbietet | Debian-VM bzw. MariaDB-Serverprozess |
| Dienst | Im Hintergrund gestartetes Programm | `mariadb`, `apache2`, `cockpit.socket` |
| Client | Programm, das einen Dienst benutzt | `mariadb`, Browser, phpMyAdmin, Adminer |
| Port | Nummer eines Netzwerk-Endpunkts | 80, 3306 oder 9090 |
| DBMS | Software zum Speichern und Verwalten relationaler Daten | MariaDB |
| Datenbank | Logisch zusammengehörige Tabellen und Objekte | `schule` |

## Dienste und Ports

| Dienst | Port | Zweck | Zugriff |
| --- | ---: | --- | --- |
| SSH | 22 | entfernte Shell | nur vertrauenswürdiges Netz |
| Apache | 80 | Dashboard, phpMyAdmin und Adminer | lokales VM-Netz |
| MariaDB | 3306 | SQL-Verbindungen | im Lernlabor lokal |
| Cockpit | 9090 | Serververwaltung | HTTPS im lokalen VM-Netz |

Prüfbefehle:

```bash
systemctl --no-pager --full status mariadb apache2 cockpit.socket
ss -ltnp
ip -br address
ip route
```

## Datenfluss einer SQL-Abfrage

```mermaid
sequenceDiagram
    participant L as Lernender
    participant C as MariaDB-Client
    participant S as MariaDB-Server
    participant D as Datenbank schule
    participant G as Sitzungslog
    L->>C: SELECT ...
    C->>S: SQL über lokale Verbindung
    S->>D: Abfrage ausführen
    D-->>S: Ergebniszeilen
    S-->>C: Ergebnis oder Fehlermeldung
    C-->>L: formatierte Ausgabe
    C->>G: Eingabe und Ausgabe protokollieren
```

## MariaDB oder PostgreSQL

Beide Systeme eignen sich gut zum Lernen relationaler Datenbanken. In diesem
Lernlabor wird MariaDB verwendet, weil phpMyAdmin, Adminer und die vorhandenen
SQL-Skripte direkt darauf abgestimmt sind. Die grundlegenden Themen wie
Normalisierung, Primär- und Fremdschlüssel, JOIN, Transaktionen und Rollen sind
auf PostgreSQL übertragbar. Unterschiede bestehen unter anderem bei
Kontenverwaltung, Datentypen, Auto-Inkrementierung und Werkzeugen.

## Die Datenbank `schule`

Das Modell trennt Stammdaten und Bewegungsdaten:

- Stammdaten: `artikel`, `kategorien`, `lieferanten`, `kunden`
- Bewegungsdaten: `verkaeufe`, `verkaufspositionen`
- Importbereich: `roh_artikel`
- Auswertungsobjekt: `v_verkaufsuebersicht`

`verkaufspositionen` löst die n:m-Beziehung zwischen Verkäufen und Artikeln
auf. Der Primärschlüssel besteht aus `verkauf_id` und `positions_nr`. Dadurch
ist die Position eine schwache Entität: Ihre Nummer ist nur innerhalb eines
Verkaufs eindeutig.

## Root ist nicht gleich Datenbank-Root

- Linux-`root` verwaltet das Betriebssystem.
- MariaDB-`root` verwaltet das DBMS.
- `sqlstudent` arbeitet mit der Datenbank `schule`.

Diese Identitäten können unterschiedliche Anmeldewege und Rechte besitzen.
`sudo mariadb` nutzt auf Debian häufig die lokale Unix-Socket-Authentifizierung
für die Datenbankadministration.
