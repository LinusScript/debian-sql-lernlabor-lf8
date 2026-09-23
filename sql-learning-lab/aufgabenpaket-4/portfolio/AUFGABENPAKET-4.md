# Aufgabenpaket 4: SQL und Datenbankaufbau

Name: ____________________

Klasse: ____________________

Lerngruppe: ____________________

Durchgeführt am 23.09.2026 auf der Debian-VM `debian-vm`.

## Ziel und Abgrenzung

Ich setze mein normalisiertes Verkaufsmodell in MariaDB um, ergänze
Integritätsregeln, füge Testdaten ein und prüfe SELECT, UPDATE, DELETE sowie
typische Fehlerfälle. Die vorhandene Datenbank `Datenbank Lernfeld08` wird
nicht überschrieben. Aufgabenpaket 4 verwendet die getrennte Übungsdatenbank
`dbverkauf_ap4`.

Die Aufgabenstellung stammt aus
„LF8 · Themenwoche 1 · Aufgabenpaket 4 – SQL und Datenbankaufbau“. Die
folgenden Lösungen und Begründungen wurden für das eigene Projektmodell
ausgearbeitet; Muster aus dem Arbeitsblatt wurden nicht ungeprüft übernommen.

## A4.1.1: SQL-Befehlsaufbau und Befehlsgruppen

### Struktur, Daten und Rechte unterscheiden

- **Datenbankstruktur** beschreibt Tabellen, Spalten, Datentypen, Schlüssel
  und Beziehungen. Sie ist das Gerüst der Datenbank.
- **Datensätze** sind die konkreten Inhalte in den Tabellen, zum Beispiel ein
  Artikel mit Bezeichnung und Preis.
- **Zugriffsrechte** bestimmen, welcher Benutzer welche Strukturen oder Daten
  lesen und verändern darf.

### Befehlsgruppen

| Gruppe | Bedeutung | Befehle | Eigenes Beispiel |
| --- | --- | --- | --- |
| DDL | Strukturen definieren oder verändern | `CREATE`, `ALTER`, `DROP` | `ALTER TABLE artikel ADD COLUMN aktiv BOOLEAN;` |
| DML | Datensätze einfügen, ändern oder löschen | `INSERT`, `UPDATE`, `DELETE` | `UPDATE artikel SET preis = 26.50 WHERE artikel_id = 101;` |
| DQL | Daten gezielt lesen | `SELECT` | `SELECT bezeichnung, preis FROM artikel;` |
| DCL | Zugriffsrechte steuern | `GRANT`, `REVOKE` | `GRANT SELECT ON dbverkauf_ap4.* TO 'sql_leser'@'localhost';` |
| TCL | Transaktionen bestätigen oder verwerfen | `COMMIT`, `ROLLBACK` | `START TRANSACTION; ... ROLLBACK;` |

### Kommentiertes Syntaxbeispiel

```sql
CREATE TABLE beispiel (                 -- CREATE TABLE: DDL-Schlüsselwörter
    id INT PRIMARY KEY,                 -- Definitionen in Klammern
    bezeichnung VARCHAR(80) NOT NULL    -- Spaltenname, Datentyp, NULL-Regel
);                                      -- Semikolon beendet die Anweisung
```

`beispiel` ist der Objektname. Kommas trennen Definitionen. Zeilenumbrüche und
Einrückungen verändern die Bedeutung hier nicht, machen Schlüssel,
Spaltendefinitionen und spätere Fehler aber schneller erkennbar.

## A4.1.2: `01_struktur.sql` erstellen

Die Datei [`../sql/01_struktur.sql`](../sql/01_struktur.sql) enthält
`CREATE DATABASE`, `USE` und sechs Tabellen. Referenzierte Tabellen stehen vor
abhängigen Tabellen. Fremdschlüsselspalten sind schon vorhanden, die Regeln
folgen getrennt in `02_integritaet.sql`.

### Begründete Datentypen

| Inhalt | Entscheidung | Begründung |
| --- | --- | --- |
| technische IDs | `INT UNSIGNED AUTO_INCREMENT` | positive, automatisch erzeugte Schlüssel |
| Namen/Bezeichnungen | `VARCHAR` | variable Länge ohne Auffüllen mit Leerzeichen |
| Geldbeträge | `DECIMAL(10,2)` | exakte Dezimalwerte statt Rundungsfehler von `FLOAT` |
| Postleitzahlen | `VARCHAR(10)` | führende Null bleibt erhalten, keine Rechenoperation |
| Mengen | `SMALLINT UNSIGNED` | nur positive, kleine ganze Werte erforderlich |
| optionale Lieferantenzuordnung | `NULL` erlaubt | Artikel darf nach Lieferantenlöschung bestehen bleiben |
| Pflichtfelder | `NOT NULL` | unvollständige fachliche Datensätze werden verhindert |

Als Speicher-Engine wird InnoDB verwendet, weil Transaktionen und
Fremdschlüssel benötigt werden. `utf8mb4` speichert auch Umlaute und weitere
Unicode-Zeichen vollständig.

## A4.1.3: Datenbank und Tabellen anlegen

### Ausführung im MariaDB-Client

```sql
tee /root/lf8-ap4/logs/A4_1_3_struktur.txt
source /root/lf8-ap4/sql/01_struktur.sql
USE dbverkauf_ap4;
SHOW TABLES;
DESCRIBE artikel;
SHOW CREATE TABLE kategorie;
SHOW CREATE TABLE lieferant;
SHOW CREATE TABLE kunde;
SHOW CREATE TABLE artikel;
SHOW CREATE TABLE verkauf;
SHOW CREATE TABLE position;
notee
```

Die Strukturprüfung muss sechs Tabellen zeigen: `artikel`, `kategorie`,
`kunde`, `lieferant`, `position` und `verkauf`. Vorhandene Arbeit bleibt
geschützt, weil das Skript weder `DROP DATABASE` noch `DROP TABLE` enthält.

**Tatsächliches Ergebnis:** Alle sechs Tabellen wurden auf `debian-vm`
angelegt. `DESCRIBE artikel` bestätigt unter anderem `INT UNSIGNED`,
`VARCHAR`, `DECIMAL(10,2)`, NULL-Regeln, Standardwerte und Primärschlüssel.
Der vollständige Nachweis steht in
[`../nachweise/A4_1_3_struktur.txt`](../nachweise/A4_1_3_struktur.txt).

## A4.1.4: Fremdschlüssel und Integritätsregeln

Die Datei [`../sql/02_integritaet.sql`](../sql/02_integritaet.sql) ergänzt fünf
benannte Regeln mit `ALTER TABLE`.

| Regel | Beziehung | `ON UPDATE` | `ON DELETE` | Fachliche Begründung |
| --- | --- | --- | --- | --- |
| `fk_artikel_kategorie` | Artikel → Kategorie | `CASCADE` | `RESTRICT` | verwendete Kategorien dürfen nicht verschwinden |
| `fk_artikel_lieferant` | Artikel → Lieferant | `CASCADE` | `SET NULL` | Artikel bleibt ohne ehemaligen Lieferanten erhalten |
| `fk_verkauf_kunde` | Verkauf → Kunde | `CASCADE` | `SET NULL` | Verkaufshistorie bleibt ohne Kundenstammsatz erhalten |
| `fk_position_verkauf` | Position → Verkauf | `CASCADE` | `CASCADE` | Position ist ohne ihren Verkauf bedeutungslos |
| `fk_position_artikel` | Position → Artikel | `CASCADE` | `RESTRICT` | bestehende Verkaufshistorie schützt referenzierte Artikel |

`SET NULL` wird nur bei NULL-fähigen Spalten eingesetzt. Die Tests in
[`../sql/07_integritaetstests.sql`](../sql/07_integritaetstests.sql) verwenden
Transaktionen und `ROLLBACK`, damit erlaubte Testfälle den Lernstand nicht
verändern.

**Tatsächliches Ergebnis:** MariaDB zeigt alle fünf Regeln mit den geplanten
Aktionen. Die gespeicherten Definitionen stehen in
[`../nachweise/A4_1_4_integritaet.txt`](../nachweise/A4_1_4_integritaet.txt),
die erlaubten und absichtlich abgelehnten Fälle in
[`../nachweise/A4_1_4_integritaetstests.txt`](../nachweise/A4_1_4_integritaetstests.txt).

### Geplante und ausgeführte Testfälle

| Regelverhalten | Erlaubter Fall | Unzulässiger/prüfender Fall | Erwartung |
| --- | --- | --- | --- |
| gültiger Fremdschlüssel | Artikel mit Kategorie 1 einfügen | Kategorie 999999 verwenden | zweiter INSERT wird abgelehnt |
| `RESTRICT` Kategorie | Kategorie lesen/ändern | verwendete Kategorie 1 löschen | DELETE wird abgelehnt |
| `SET NULL` Lieferant | Testlieferant mit Artikel löschen | – | Artikel bleibt, `lieferant_id` wird `NULL` |
| `CASCADE` Verkauf | Testverkauf und Position anlegen | Verkauf löschen | zugehörige Position wird gelöscht |
| `RESTRICT` Artikel | Artikel abfragen | Artikel 101 mit Position löschen | DELETE wird abgelehnt |

## A4.2.1: Eigene Testdaten

[`../sql/03_testdaten.sql`](../sql/03_testdaten.sql) fügt zuerst Kategorien,
Lieferanten und Kunden ein. Danach folgen Artikel, Verkäufe und Positionen.
Alle INSERT-Anweisungen besitzen ausdrückliche Spaltenlisten.

### Soll-Tabelle vor Änderungen

| ID | SKU | Bezeichnung | Preis | Bestand |
| ---: | --- | --- | ---: | ---: |
| 101 | AP4-1001 | USB-Tastatur | 24,90 € | 20 |
| 102 | AP4-1002 | Ergonomische Maus | 29,50 € | 15 |
| 103 | AP4-2001 | Gigabit-Switch 8-Port | 59,90 € | 8 |
| 104 | AP4-2002 | Netzwerkkabel Cat6, 5 m | 8,90 € | 40 |
| 105 | AP4-3001 | USB-SSD 1 TB | 84,00 € | 6 |

Die IDs und das Präfix `AP4-` kennzeichnen die eigenen Testdaten eindeutig.
Artikel 105 wird absichtlich nicht in einer Verkaufsposition verwendet, damit
seine kontrollierte Löschung in A4.2.3 nicht gegen einen Fremdschlüssel
verstößt.

**Tatsächliches Ergebnis:** Die Soll-Tabelle wurde mit fünf Artikeln bestätigt.
Zusätzlich waren drei Kategorien, zwei Lieferanten, zwei Kunden, zwei Verkäufe
und drei Positionen vorhanden. Siehe
[`../nachweise/A4_2_1_testdaten.txt`](../nachweise/A4_2_1_testdaten.txt).

## A4.2.2: Daten mit SELECT auswählen

[`../sql/04_select.sql`](../sql/04_select.sql) beantwortet diese sechs Fragen:

1. Welche vollständigen Artikeldatensätze sind gespeichert?
2. Wie lauten ID, Bezeichnung und Preis aller Artikel?
3. Welche Artikel kosten mindestens 25 Euro, aufsteigend sortiert?
4. Welche Bezeichnungen beginnen mit `USB`, absteigend sortiert?
5. Wie viele Artikel sind gespeichert?
6. Wie hoch ist der durchschnittliche Artikelpreis?

### Kontrollierte Ergebnisse

- Der Preisfilter liefert Maus (29,50 €), Switch (59,90 €) und SSD (84,00 €)
  in aufsteigender Reihenfolge.
- Das Textmuster `USB%` liefert `USB-Tastatur` und `USB-SSD 1 TB`; `DESC`
  sortiert die Tastatur vor der SSD.
- `COUNT(*) AS anzahl_artikel` ergibt `5`.
- `ROUND(AVG(preis), 2) AS durchschnittspreis_euro` ergibt `41,44`.

Der Alias erklärt den Inhalt einer berechneten Spalte. `WHERE` begrenzt die
Zeilen, während `ORDER BY` nur ihre Ausgabereihenfolge bestimmt.

**Tatsächliches Ergebnis:** Alle sechs Abfragen lieferten die erwarteten
Werte, insbesondere `5` Artikel und einen Durchschnittspreis von `41.44`.
Siehe [`../nachweise/A4_2_2_select.txt`](../nachweise/A4_2_2_select.txt).

## A4.2.3: Daten kontrolliert ändern und löschen

[`../sql/05_aendern_loeschen.sql`](../sql/05_aendern_loeschen.sql) prüft vor
jeder Änderung mit einem `SELECT` und exakt derselben WHERE-Bedingung den
Zieldatensatz.

1. Artikel 101 wird von 24,90 € auf 26,50 € geändert.
2. Artikel 105 wird gelöscht; er besitzt keine Verkaufsposition.
3. Nach beiden Befehlen belegt ein erneutes `SELECT` das Ergebnis.
4. `COMMIT` bestätigt die beabsichtigten Änderungen gemeinsam.

### Aktualisierte Soll-Tabelle

| ID | SKU | Bezeichnung | Preis | Bestand | Änderung |
| ---: | --- | --- | ---: | ---: | --- |
| 101 | AP4-1001 | USB-Tastatur | 26,50 € | 20 | Preis geändert |
| 102 | AP4-1002 | Ergonomische Maus | 29,50 € | 15 | unverändert |
| 103 | AP4-2001 | Gigabit-Switch 8-Port | 59,90 € | 8 | unverändert |
| 104 | AP4-2002 | Netzwerkkabel Cat6, 5 m | 8,90 € | 40 | unverändert |
| 105 | AP4-3001 | USB-SSD 1 TB | – | – | gelöscht |

Ohne `WHERE` könnten UPDATE oder DELETE alle Tabellenzeilen betreffen. Die
Vorabprüfung ist deshalb nicht nur Dokumentation, sondern eine wichtige
Sicherheitsregel.

**Tatsächliches Ergebnis:** MariaDB meldete für beide DML-Befehle genau eine
betroffene Zeile. Der abschließende SELECT zeigt vier Artikel und den neuen
Preis `26.50` für Artikel 101. Siehe
[`../nachweise/A4_2_3_aendern_loeschen.txt`](../nachweise/A4_2_3_aendern_loeschen.txt).

## A4.2.4: Fehler analysieren und verbessern

| Fall | Gruppe | Beobachtung/Ursache | Korrektur |
| --- | --- | --- | --- |
| `SELECT * FROM artikell;` | DQL | Server meldet unbekannte Tabelle; Name ist falsch | `SHOW TABLES;`, danach `SELECT ... FROM artikel;` |
| Semikolon zunächst weggelassen | DQL | Client zeigt `->`; Anweisung wurde noch nicht gesendet | Anweisung mit `;` abschließen oder mit `\c` verwerfen |
| `'kein-preis'` für `DECIMAL` | DML | strikter SQL-Modus lehnt den Textwert ab | SQL-Modus/Warnungen prüfen und `9.99` verwenden |

Es wird pro Versuch nur eine Ursache verändert. Der SQL-Modus wird mit
`SELECT @@SESSION.sql_mode;` gelesen, aber nicht für den Test abgeschwächt.
Der korrigierte Testdatensatz wird anschließend gezielt entfernt.

**Tatsächliches Ergebnis:** Der falsche Tabellenname erzeugte Fehler 1146,
das fehlende Semikolon den sichtbaren Fortsetzungsprompt `->` und der Text im
Geldfeld im strikten SQL-Modus Fehler 1366. Der korrigierte Wert `9.99` wurde
gespeichert und der Testdatensatz danach entfernt. Siehe
[`../nachweise/A4_2_4_fehleranalyse.txt`](../nachweise/A4_2_4_fehleranalyse.txt).

## A4.2.5: SQL-Dateien einer anderen Gruppe prüfen

Diese Aufgabe benötigt vier echte Fremdartefakte: relationales Modell,
Soll-Tabelle sowie `01_struktur.sql`, `02_integritaet.sql` und
`03_testdaten.sql` einer anderen Gruppe. Sie werden nicht erfunden. Der
[`PRUEFBOGEN-FREMDGRUPPE.md`](PRUEFBOGEN-FREMDGRUPPE.md) enthält sieben
konkrete Prüfpunkte und trennt **erfüllt**, **begründeter Mangel** und
**offene Frage**.

Die Prüfung erfolgt ausschließlich mit unveränderten Originalen und separaten
Arbeitskopien. Für eine Ausführung erhalten alle Kopien einen neuen
Testdatenbanknamen. Jede `DROP`-Anweisung wird vorher kontrolliert.

## Reproduzierbarkeit und Nachweise

Serverordner:

```text
/root/lf8-ap4/
├── sql/
└── logs/
```

Erwartete Protokolle:

```text
A4_1_3_struktur.txt
A4_1_4_integritaet.txt
A4_1_4_integritaetstests.txt
A4_2_1_testdaten.txt
A4_2_2_select.txt
A4_2_3_aendern_loeschen.txt
A4_2_4_fehleranalyse.txt
```

Alle sieben Protokolle wurden am 23.09.2026 tatsächlich auf `debian-vm` mit
dem MariaDB-Clientbefehl `tee` erzeugt und anschließend unverändert in den
Ordner [`../nachweise/`](../nachweise/) übernommen.

Kennwörter werden weder in SQL-Dateien noch in Protokollen oder Git
gespeichert. Die bestehende Datenbank `Datenbank Lernfeld08` und ihre
Lernkonten bleiben unangetastet.

## Eigene Reflexion

Diese Punkte vor der Abgabe in eigenen Worten ergänzen:

1. Welche Datentypentscheidung kann ich besonders gut begründen?
2. Welche Fremdschlüsselaktion war zuerst schwer zu unterscheiden und wie
   habe ich sie geprüft?
3. Welcher Fehlerfall war für mich am lehrreichsten?
4. Woran erkenne ich vor einem UPDATE oder DELETE, dass meine WHERE-Bedingung
   sicher ist?
5. Welche konkrete SQL-Fertigkeit möchte ich als Nächstes üben?

Die Reflexion bleibt bewusst persönlich. Eine erfundene Erfahrung wäre im
Fachgespräch nicht glaubwürdig und hilft beim Lernen nicht.
