# Lernplan: Vom LF8-Lernlabor zum Datenbankexperten

Dieser Lernplan verbindet die Bewertungskriterien der Themenwoche mit
praktischen Aufgaben im Debian- und MariaDB-Lernlabor. Ziel ist nicht das
Auswendiglernen einzelner Befehle. Jeder Abschnitt endet mit einem
beobachtbaren Nachweis, den du selbst erklären kannst.

## Lernmethode

### Wöchentlicher Rhythmus

| Einheit | Dauer | Inhalt |
| --- | ---: | --- |
| Verstehen | 30 Minuten | Konzept lesen und in eigenen Worten erklären |
| Nachbauen | 45 Minuten | Beispiel ohne Kopieren selbst ausführen |
| Variieren | 30 Minuten | Namen, Daten oder Randbedingungen verändern |
| Fehleranalyse | 30 Minuten | einen Fehler erzeugen, Meldung lesen und korrigieren |
| Abrufen | 20 Minuten | ohne Unterlagen Befehle und Zusammenhänge erklären |
| Dokumentieren | 25 Minuten | Ziel, Befehl, Ergebnis und Begründung festhalten |

Nach jedem Thema gilt die 3-2-1-Prüfung:

- drei Fachbegriffe korrekt erklären,
- zwei praktische Aufgaben ohne Vorlage lösen,
- einen typischen Fehler diagnostizieren.

Wiederhole neue Inhalte nach einem Tag, nach einer Woche und nach vier
Wochen. Nutze nicht dieselben Beispieldaten bei jeder Wiederholung.

## Woche 1: Linux, Server und Werkzeuge

### Wissen

- Unterschied zwischen Betriebssystem, DBMS, Serverprozess und Client
- Dienststeuerung mit `systemctl`
- Port, Socket, Bind-Adresse und Netzwerkzugriff
- Unterschied zwischen SSH, MariaDB-Konsole, phpMyAdmin, Adminer und Cockpit

### Praxis

1. Version, Dienststatus, Port und Bind-Adresse ermitteln.
2. MariaDB kontrolliert stoppen und starten.
3. Einen erwarteten Verbindungsfehler erklären.
4. Relevante Einträge mit `journalctl -u mariadb` finden.

### Beherrschungsnachweis

Du kannst ohne Vorlage erklären, welcher Prozess auf welchem Port lauscht,
welcher Client sich verbindet und wo du bei einem Startfehler nachsiehst.

## Woche 2: Relationales Denken und Normalisierung

### Wissen

- Entität, Attribut, Tupel, Relation und Domäne
- Kandidatenschlüssel, Primärschlüssel und Fremdschlüssel
- funktionale Abhängigkeit
- Einfüge-, Änderungs- und Löschanomalie
- 1NF, 2NF und 3NF

### Praxis

1. Eine Verkaufs-Rohrelation analysieren.
2. Funktionale Abhängigkeiten notieren.
3. Die Relation schrittweise bis zur 3NF zerlegen.
4. Für jede Zerlegung eine beseitigte Anomalie erklären.

### Beherrschungsnachweis

Du normalisierst ein neues Beispiel und begründest jede Tabelle anhand einer
Abhängigkeit statt nur anhand eines bekannten Musters.

## Woche 3: ER-, EER- und relationales Modell

### Wissen

- Chen-Notation, Kardinalität und Teilnahmebedingung
- starke und schwache Entität
- partieller Schlüssel und identifizierende Beziehung
- Unterschied zwischen fachlichem Modell und relationalem Schema
- Auflösung einer n:m-Beziehung

### Praxis

1. Ein Chen-Modell für einen neuen Geschäftsfall zeichnen.
2. Eine schwache Entität mit partiellem Schlüssel begründen.
3. Das Modell in Tabellen mit Primär- und Fremdschlüsseln überführen.
4. Drei Übereinstimmungen oder Abweichungen zu einer Vorlage dokumentieren.

### Beherrschungsnachweis

Du kannst jede Beziehung laut erklären und aus ihr die erforderlichen
Tabellen und Schlüssel ableiten.

## Woche 4: DDL und Datenbankstruktur

### Wissen

- `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE`, `DROP`
- Datentypen, Längen, NULL-Regeln und Standardwerte
- `DECIMAL` für Geld und Text für Postleitzahlen
- InnoDB, `utf8mb4`, Indizes und Erstellreihenfolge

### Praxis

1. Ein Schema ohne Fremdschlüssel aufbauen.
2. Fremdschlüssel anschließend mit `ALTER TABLE` ergänzen.
3. Struktur mit `DESCRIBE` und `SHOW CREATE TABLE` prüfen.
4. Fünf Fehler in einem fehlerhaften Rohskript finden und begründen.

### Beherrschungsnachweis

Du baust eine leere Datenbank aus deinem Modell auf und kannst jeden Datentyp,
jede NULL-Regel und die Tabellenreihenfolge begründen.

## Woche 5: Daten, Abfragen und sichere Änderungen

### Wissen

- DML und DQL
- `INSERT`, `SELECT`, `WHERE`, `LIKE` und `ORDER BY`
- `COUNT`, `AVG`, Aliase und einfache Joins
- sichere `UPDATE`- und `DELETE`-Abläufe

### Praxis

1. Referenzierte Daten vor abhängigen Daten importieren.
2. Sechs eigene Fragen als SELECT-Abfragen formulieren.
3. Vor UPDATE und DELETE dieselbe WHERE-Bedingung mit SELECT prüfen.
4. Soll- und Ist-Ergebnis vergleichen.

### Beherrschungsnachweis

Du formulierst eine fachliche Frage zuerst in Worten, übersetzt sie in SQL
und erklärst jede Klausel sowie das Ergebnis.

## Woche 6: Integrität und Transaktionen

### Wissen

- referenzielle Integrität
- `RESTRICT`, `CASCADE` und `SET NULL`
- `START TRANSACTION`, `COMMIT` und `ROLLBACK`
- Unterschied zwischen erwarteter Ablehnung und fehlerhafter Lösung

### Praxis

1. Für jede Fremdschlüsselregel einen gültigen und ungültigen Fall testen.
2. Änderungen innerhalb einer Transaktion zurückrollen.
3. Ein CASCADE-Ergebnis vor und nach dem Löschen zählen.
4. Prüfen, warum `SET NULL` eine NULL-fähige Spalte benötigt.

### Beherrschungsnachweis

Du wählst für eine neue Beziehung eine Löschregel, begründest die fachliche
Folge und belegst sie mit einem Test.

## Woche 7: Benutzer, Rechte und minimale Berechtigungen

### Wissen

- Konto als Kombination `Benutzer@Host`
- DCL mit `CREATE USER`, `GRANT`, `REVOKE` und `DROP USER`
- Prinzip der minimalen Rechte
- `SHOW GRANTS`, `SHOW CREATE USER`, `mysql.global_priv`, `mysql.user`,
  `mysql.db`

### Praxis

1. Rechtematrix für Lesen, Datenpflege und Schemaentwicklung erstellen.
2. Drei lokale Konten anlegen und Rechte vergeben.
3. Je Konto zwei erlaubte und zwei verbotene Befehle testen.
4. Ein Recht entziehen und die Ablehnung erneut praktisch prüfen.
5. Konten entfernen, ohne Datenbank oder Administrator zu löschen.

### Beherrschungsnachweis

Du kannst aus einer Tätigkeitsbeschreibung die minimalen Rechte ableiten und
mit Positiv- und Negativtests beweisen, dass kein unnötiger Zugriff besteht.

## Woche 8: Fehlerdiagnose und Protokollierung

### Wissen

- Unterschied zwischen Clientprompt, Warnung und Serverfehler
- typische Fehlerklassen: Syntax, Objektname, Datentyp, Fremdschlüssel,
  Berechtigung und Verbindung
- `tee`, `SHOW WARNINGS`, SQL-Modus und Serverprotokoll

### Praxis

1. Einen falschen Tabellennamen diagnostizieren.
2. Einen fehlenden Anweisungsabschluss erkennen.
3. Datentyp- und Fremdschlüsselfehler unterscheiden.
4. Einen Berechtigungsfehler anhand von Konto und GRANT erklären.

### Beherrschungsnachweis

Du änderst pro Versuch nur eine vermutete Ursache und kannst aus der Meldung
einen sinnvollen nächsten Prüfbefehl ableiten.

## Woche 9: Backup, Wiederherstellung und Betrieb

### Wissen

- logisches Backup mit `mariadb-dump`
- Unterschied zwischen Backup, Skript und Protokoll
- Wiederherstellungsreihenfolge und Restore-Test
- Dienst-, Daten- und Zugriffsprotokolle

### Praxis

1. Eine Übungsdatenbank sichern.
2. Sicherung in eine getrennte Testdatenbank einspielen.
3. Tabellen und Zeilenzahlen mit dem Original vergleichen.
4. Rückfallweg für einen fehlgeschlagenen Aufbau dokumentieren.

### Beherrschungsnachweis

Ein Backup gilt erst als belegt, wenn du es in einer getrennten Umgebung
wiederhergestellt und geprüft hast.

## Woche 10: Abfragepläne und Performance

### Wissen

- Zweck eines Indexes
- Selektivität und Kosten zusätzlicher Indizes
- `EXPLAIN`, vollständiger Tabellenscan und Indexzugriff
- Unterschied zwischen korrekter und schneller Abfrage

### Praxis

1. Eine Abfrage mit `EXPLAIN` untersuchen.
2. Einen fachlich passenden Index ergänzen.
3. Plan vor und nach dem Index vergleichen.
4. Einen unnötigen Index erkennen und begründet entfernen.

### Beherrschungsnachweis

Du schlägst einen Index nicht nur wegen einer langsamen Abfrage vor, sondern
begründest ihn anhand von Filter, Join, Datenverteilung und Schreibkosten.

## Woche 11: Sicherheit und Zusammenarbeit

### Wissen

- lokale Bindung, Firewall und SSH-Tunnel
- keine öffentlichen Administratoroberflächen
- persönliche Konten statt geteilter Zugangsdaten
- Geheimnisse nicht in Shell-Historie, Logs oder Git
- Migrationen und Review statt unkoordinierter Schemaänderungen

### Praxis

1. Einen sicheren Teamzugriff entwerfen.
2. Leser-, Pflege- und Entwicklerkonten pro Person planen.
3. Eine nummerierte Schemaänderung mit Review beschreiben.
4. Zugang einer Person gezielt entziehen, ohne andere zu stören.

### Beherrschungsnachweis

Du kannst erklären, warum ein öffentlich geöffneter Port 3306 keine gute
Standardlösung für Zusammenarbeit ist und einen sicheren Ersatz skizzieren.

## Woche 12: Abschlussprojekt und Fachgespräch

### Projekt

Entwirf einen neuen kleinen Geschäftsfall und liefere:

1. Rohdaten und dokumentierte Annahmen.
2. Normalisierung bis zur 3NF.
3. Chen- und relationales Modell.
4. reproduzierbaren Datenbankaufbau.
5. Testdaten und mindestens sechs fachliche Abfragen.
6. Integritäts-, Transaktions- und Fehlerfälle.
7. Rechtematrix und praktische Kontentests.
8. Backup mit geprüftem Restore.
9. ePortfolio mit Ziel, Befehl, Ergebnis, Erklärung und Reflexion.

### Fachgespräch

Beantworte ohne Unterlagen:

- Warum ist diese Zerlegung in 3NF?
- Welche Beziehung erzeugt welchen Fremdschlüssel?
- Warum wurde dieser Datentyp gewählt?
- Was schützt diese Löschregel?
- Warum darf dieses Konto genau diese Befehle ausführen?
- Welche Meldung erwartest du beim verbotenen Test?
- Wie stellst du den Server nach einem Fehler wieder her?

### Beherrschungsnachweis

Du baust die Lösung live teilweise nach, erklärst Entscheidungen und kannst
eine Rückfrage mit einem zusätzlichen Test beantworten.

## Zuordnung zum Bewertungsbogen

| Bewertungsbereich | Lernwochen | Hauptnachweis |
| --- | --- | --- |
| Fachliches Wissen | 1 bis 8 | eigene Erklärungen und Fehlerdiagnosen |
| Anwendung von Fachwissen | 2 bis 9 | Modelle, SQL, Tests und Konsolenprotokolle |
| Methoden und Medien | alle | nachvollziehbares ePortfolio und Präsentation |
| Metareflexion und Selbststeuerung | jede Woche | kurzer Rückblick und nächster Lernschritt |
| Lernverhalten | jede Woche | Termine, eigener Beitrag und verantwortliche Ablage |

## Persönliche Fortschrittskontrolle

Markiere ein Thema erst als beherrscht, wenn alle vier Nachweise erfüllt sind:

- [ ] Ich kann es ohne Unterlagen erklären.
- [ ] Ich kann eine passende Aufgabe praktisch lösen.
- [ ] Ich kann einen typischen Fehler erkennen und korrigieren.
- [ ] Ich kann meine Entscheidung mit einem Ergebnis belegen.

Ein kopierter Befehl ohne Erklärung ist noch kein Lernnachweis. Eine gute
Dokumentation verbindet immer Ziel, Befehl, Ergebnis und Begründung.
