# Aufgabenpaket 3 | Meine Datenbankumgebung einrichten und prüfen

Ich habe meine eigene Lernumgebung am **22. September 2026** geprüft. Sie ergänzt die Gruppenabgabe, in der wir den vorgegebenen Weg mit UniServer Zero und MySQL beschreiben. Für meinen Teil habe ich **Debian 13 (Trixie)** mit **MariaDB 11.8.6** verwendet.

## A3.1 · Welche Umgebung ich verwendet habe

Für die Gruppenarbeit standen UniServer Zero und XAMPP zur Auswahl. UniServer Zero kann nach dem Entpacken gestartet werden. XAMPP bringt neben der Datenbank weitere Werkzeuge mit, zum Beispiel phpMyAdmin. Auf meinem Rechner war MariaDB auf Debian bereits eingerichtet. Ich konnte die vorhandene Umgebung deshalb für die Funktionsprüfung verwenden.

MariaDB speichert die Tabellen und verarbeitet die SQL-Befehle. Ich habe die Befehle in der Konsole eingegeben und dort auch die Ergebnisse gesehen. Für die Arbeit im Browser standen phpMyAdmin und Adminer bereit. Über Cockpit konnte ich sehen, ob der Datenbankdienst lief.

## A3.2 · Wie die Umgebung vorbereitet war

- **Betriebssystem:** Debian 13 (Trixie)
- **Datenbankprogramm:** MariaDB 11.8.6
- **Lokale Adresse und Port:** `127.0.0.1:3306`
- **Start des Dienstes:** `systemctl start mariadb`

Mit einer Sicherung kann ich einen vorhandenen Datenstand bei Bedarf wiederherstellen. Die [Aufbauanleitung](../../docs/02-installation-und-wiederaufbau.md) beschreibt die Einrichtung und den Wiederaufbau. Wenn die Verbindung scheitert, prüfe ich zuerst, ob MariaDB läuft und ob der Port stimmt. Danach schaue ich in das Protokoll des Datenbankdienstes.

## A3.3 · Verbindung und Testdatenbank prüfen

Ich habe die Konsole auf dem Debian-Rechner geöffnet und die Serverversion, den Port und die Liste der Datenbanken abgefragt. Für den Test habe ich die Datenbank `db_probe` angelegt und danach wieder gelöscht. Mit `tee` lässt sich festhalten, was eingegeben wurde und welche Ausgabe dazu erschien.

| Was ich geprüft habe | Dokumentiertes Ergebnis |
| --- | --- |
| Serverversion und Verbindung | Die Verbindung funktionierte. MariaDB meldete `11.8.6-MariaDB-0+deb13u1`. |
| Port | MariaDB lauschte lokal auf `127.0.0.1:3306`. |
| Testdatenbank anlegen | `db_probe` erschien in der Datenbankliste. |
| Testdatenbank löschen | Die Abfrage nach `db_probe` ergab anschließend keinen Treffer. |

<details>
<summary>Befehle der Funktionsprüfung anzeigen</summary>

```sql
SELECT VERSION() AS mariadb_version;
SELECT @@hostname AS server, @@port AS port;
SHOW DATABASES;

CREATE DATABASE db_probe;
SHOW DATABASES LIKE 'db_probe';
DROP DATABASE db_probe;
SHOW DATABASES LIKE 'db_probe';
```

Die Mitschrift der Funktionsprüfung lag auf dem Debian-Rechner in `/root/lf8-lernfeld08/logs/ap3-funktionspruefung.txt`. Die Tabelle oben gibt die protokollierten Ergebnisse zusammengefasst wieder.

</details>

## A3.4 · Was beim Anhalten und Neustarten passiert ist

Vor dem Stopp war MariaDB erreichbar. Nach dem Stopp zeigte der Dienst den Zustand `inactive`. Ein neuer Verbindungsversuch endete mit **Fehler 2002**, weil der lokale Verbindungsweg zum Server nicht erreichbar war. Das war für diesen Test das erwartete Ergebnis.

Nach dem Neustart war der Dienst wieder aktiv. Ich konnte die Verbindung erneut öffnen und dieselbe MariaDB-Version abfragen. Damit war für mich der vollständige Ablauf überprüft: Verbindung vorher, erwarteter Fehler während des Stopps und erfolgreiche Verbindung danach.

<details>
<summary>Zusammenfassung aus dem Betriebsprotokoll anzeigen</summary>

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

Das Betriebsprotokoll lag auf dem Debian-Rechner in `/root/lf8-lernfeld08/logs/ap3-start-stopp-20260922-123635.txt`.

</details>

## Verbindung zur Verkaufsaufgabe

In der separaten Datenbank `Datenbank Lernfeld08` wurden neun Verkäufe und elf Positionen geprüft. Verkauf 6 hat zwei Positionen mit zusammen 820,00 €. Verkauf 9 hat ebenfalls zwei Positionen und ergibt zusammen 60,00 €. So lässt sich am Beispiel erkennen, warum ein Verkauf mehrere Positionen haben kann.

Die Übungen zu [SQL und Datenbankaufbau](../aufgabenpaket-4/README.md) und zu [Benutzern und Rechten](../aufgabenpaket-5/README.md) enthalten weitere Befehle und Ausgaben aus meinem Lernlabor.

## Was die Prüfung zeigt

Der kurze Verbindungsversuch vor und nach dem Neustart hat mir geholfen, den Zustand des Servers zu überprüfen. Bei einer Wiederholung würde ich die Eingaben und Ausgaben direkt zusammen ablegen. Dann lässt sich jeder Schritt anhand seines Ergebnisses nachvollziehen.
