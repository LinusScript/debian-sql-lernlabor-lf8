# Aufgabenpaket 4: SQL und Datenbankaufbau

Dieser Ordner setzt Aufgabenpaket 4 in einer eigenen, reproduzierbaren
MariaDB-Übungsdatenbank um. Die bestehende Datenbank
`Datenbank Lernfeld08` bleibt unverändert. Für dieses Aufgabenpaket wird
`dbverkauf_ap4` verwendet.

## Aufbau

| Datei | Aufgabe | Zweck |
| --- | --- | --- |
| `sql/00_ausfuehren.sql` | technischer Ablauf | Pflichtskripte mit `source` starten und Nachweise trennen |
| `sql/01_struktur.sql` | A4.1.2/A4.1.3 | Datenbank, Tabellen und Primärschlüssel |
| `sql/02_integritaet.sql` | A4.1.4 | benannte Fremdschlüssel und Löschregeln |
| `sql/03_testdaten.sql` | A4.2.1 | Stammdaten und fünf Testartikel |
| `sql/04_select.sql` | A4.2.2 | sechs Fragen mit SELECT, Filtern, Sortierung und Aggregation |
| `sql/05_aendern_loeschen.sql` | A4.2.3 | kontrolliertes UPDATE und DELETE mit Vorher-Nachher-Prüfung |
| `sql/06_fehleranalyse.sql` | A4.2.4 | falscher Tabellenname und ungültiger Datentyp |
| `sql/07_integritaetstests.sql` | A4.1.4 | erlaubte und unzulässige Fremdschlüsselfälle |
| `portfolio/AUFGABENPAKET-4.md` | alle | vollständige Dokumentation und Erklärungen |
| `portfolio/PRUEFBOGEN-FREMDGRUPPE.md` | A4.2.5 | Vorlage für echte Dateien einer anderen Gruppe |
| `nachweise/*.txt` | A4.1.3-A4.2.4 | echte MariaDB-`tee`-Protokolle vom Debian-Server |

## Sichere Ausführungsreihenfolge

Auf dem Debian-Server als `root`:

```bash
cd /root/lf8-ap4/sql
mariadb --force
```

Danach im interaktiven MariaDB-Client:

```sql
source /root/lf8-ap4/sql/00_ausfuehren.sql
```

`--force` wird nur bei den beiden Testskripten verwendet, weil dort erwartete
Fehler absichtlich erzeugt werden. Fremdschlüsselprüfungen werden niemals
deaktiviert.

A4.2.4 wird Zeile für Zeile aus `06_fehleranalyse.sql` eingegeben. Nur so ist
beim zunächst fehlenden Semikolon der Fortsetzungsprompt `->` sichtbar. Ein
reines `source` würde zwar dieselbe Anweisung ausführen, aber diesen
Bedienungsschritt nicht zeigen.

## Tatsächlich geprüft am 23.09.2026

- Host: `debian-vm`, MariaDB 11.8.6 auf Debian 13
- Datenbank `dbverkauf_ap4` erfolgreich erstellt
- sechs Tabellen und fünf benannte Fremdschlüssel vorhanden
- fünf Ausgangsartikel, sechs SELECT-Abfragen und Sollwerte bestätigt
- UPDATE von 24,90 Euro auf 26,50 Euro und DELETE von Artikel 105 belegt
- Fehler 1146, Fortsetzungsprompt `->` und Fehler 1366 interaktiv belegt
- Integritätstests für `RESTRICT`, `SET NULL` und `CASCADE` erfolgreich
- Endstand: vier Artikel, keine temporären Testzeilen, MariaDB aktiv

Die vollständigen Konsolenausgaben stehen im Ordner
[`nachweise/`](nachweise/).

## MariaDB interaktiv verwenden

```bash
mariadb dbverkauf_ap4
```

Im Client:

```sql
SHOW TABLES;
DESCRIBE artikel;
SHOW CREATE TABLE artikel\G
```

## Schutz vorhandener Arbeit

Die drei Aufbauskripte enthalten kein `DROP DATABASE` und kein
`DROP TABLE`. Falls `dbverkauf_ap4` bereits existiert, wird der Aufbau bewusst
mit einem Fehler beendet. Vor einem absichtlichen Neuaufbau ist zuerst eine
Sicherung anzulegen.
