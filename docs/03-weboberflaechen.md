# Weboberflächen

Die Oberflächen haben unterschiedliche Aufgaben. Keine davon ersetzt das
Verständnis der SQL-Befehle im Terminal.

## Dashboard

Adresse: <http://192.168.64.7/>

Das Dashboard ist die Startseite des Lernservers. Es bündelt Links, zeigt den
Host und erklärt die vorhandenen Werkzeuge. Es verwaltet selbst keine Daten.

Geeignet für:

- schnellen Einstieg in das Lernlabor
- Kontrolle, ob Apache erreichbar ist
- Navigation zu phpMyAdmin, Adminer und Cockpit

## phpMyAdmin

Adresse: <http://192.168.64.7/phpmyadmin/>

phpMyAdmin ist eine umfangreiche Webanwendung speziell für MySQL und MariaDB.

Damit kann man:

- Datenbanken, Tabellen, Spalten und Indizes ansehen
- SQL-Befehle ausführen
- Datensätze filtern, einfügen, ändern und löschen
- Schlüssel und Beziehungen kontrollieren
- kleine Exporte und Importe durchführen
- Benutzer und Rechte ansehen, wenn das Konto die nötigen Rechte besitzt

Für Lernnachweise ist phpMyAdmin gut zum Gegenprüfen. Schemaänderungen sollten
trotzdem als kopierbares SQL im Repository stehen.

## Adminer

Adresse: <http://192.168.64.7/adminer/>

Adminer bietet ähnliche Grundfunktionen in einer schlankeren Oberfläche. Es
eignet sich für schnelle Abfragen und zum Vergleichen unterschiedlicher
Datenbankwerkzeuge.

Geeignet für:

- schnelle Verbindungstests
- Tabellen und Datensätze ansehen
- SQL ausführen
- einfache Strukturänderungen und Exporte

## Cockpit

Adresse: <https://192.168.64.7:9090/>

Cockpit verwaltet den Debian-Server, nicht die fachlichen Datenbanktabellen.

Damit kann man:

- CPU-, Arbeitsspeicher- und Festplattenauslastung beobachten
- Dienste wie MariaDB und Apache prüfen
- Systemprotokolle ansehen
- Netzwerkdaten und Updates kontrollieren
- ein webbasiertes Terminal öffnen

Die Browserwarnung entsteht durch das lokale, selbstsignierte TLS-Zertifikat.
Vor einer Bestätigung immer kontrollieren, dass die Adresse wirklich zur
eigenen VM gehört.

## Welches Werkzeug für welche Aufgabe?

| Aufgabe | Empfohlenes Werkzeug |
| --- | --- |
| SQL lernen und Befehle belegen | MariaDB-Client im Terminal |
| Tabellenstruktur visuell prüfen | phpMyAdmin |
| schnelle zweite Kontrolle | Adminer |
| Dienststatus und Serverlogs prüfen | Cockpit oder `systemctl`/`journalctl` |
| wiederholbare Änderungen | versionierte SQL-Datei |

## Terminal zuerst

Für die Schule ist der Terminalweg besonders wertvoll, weil Ein- und Ausgaben
kopierbar, wiederholbar und protokollierbar sind:

```bash
~/sql-lab/bin/start-sql-session.sh
```

Die Weboberflächen helfen beim Verständnis, sollen aber keine unsichtbaren
Änderungen erzeugen, die später nicht erklärt werden können.
