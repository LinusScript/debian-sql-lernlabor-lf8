# Zuordnung zum Bewertungsbogen

Quelle: Bewertungsbogen „Themenwoche 1 LF8: Datenbanken und SQL“. Das
Original-Arbeitsblatt wird nicht in diesem Repository veröffentlicht.

| Bewertungsbereich | Lernlabor-Nachweis |
| --- | --- |
| 1NF bis 3NF, Abhängigkeiten und Anomalien | `modelle/normalisierung.md` |
| Chen, Kardinalitäten, Teilnahme, schwache Entität | `modelle/chen.svg` und `modelle/chen.dot` |
| Relationales Modell und Krähenfußnotation | `modelle/relationales-modell.md` |
| Datentypen, NULL, Standards, Indizes, Reihenfolge | `sql/01_schema.sql` |
| Primär-/Fremdschlüssel und n:m-Auflösung | `artikel`, `verkaeufe`, `verkaufspositionen` |
| RESTRICT, CASCADE und SET NULL | `sql/05_integritaetstests.sql` |
| DDL, DML, DQL, DCL und TCL | `sql/08_befehlsgruppen.sql` |
| DBMS, Client, Port und typische Fehler | `bin/check-lab.sh`, `sql/07_fehlerfaelle.sql` |
| WHERE, ORDER BY, COUNT und AVG | `sql/03_select_beispiele.sql` |
| Rohdaten sichern und normalisieren | `bin/backup-schule.sh`, `roh_artikel` und Normalisierungsdokument |
| DBMS prüfen und mit tee protokollieren | `lernfeld08/05_ap3_funktionspruefung.sql` und `portfolio/AUFGABENPAKET-3.md` |
| Fünf Artikel und sechs Abfragen | `sql/02_testdaten.sql`, `sql/03_select_beispiele.sql` |
| UPDATE/DELETE mit Vorher-Nachher | `sql/04_aenderungen_sicher.sql` |
| Fünf Rohskriptbefunde | `sql/00_rohskript_mit_fehlern.sql` |
| Drei Verkaufsfälle und Zeilenzahlen | `sql/02_testdaten.sql` |
| Rechtebedarf, Benutzer@Host und Systemobjekte | `aufgabenpaket-5/portfolio/AUFGABENPAKET-5.md` |
| Drei Aufgabenbereiche mit CREATE USER, GRANT, REVOKE und DROP USER | `aufgabenpaket-5/portfolio/` und `aufgabenpaket-5/nachweise/` |
| Je Aufgabenbereich zwei erlaubte und zwei verbotene Befehle | `aufgabenpaket-5/nachweise/` |
| Aufgaben, Lösungen, Wege und Herausforderungen | `portfolio/VORLAGE.md` |
| Reflexion und nächster Lernschritt | Abschnitt 9 der Portfolio-Vorlage |
| Aufgabenpaket 4: drei getrennte Aufbauskripte | `aufgabenpaket-4/sql/01_struktur.sql` bis `03_testdaten.sql` |
| Aufgabenpaket 4: SELECT, UPDATE, DELETE und Fehleranalyse | `aufgabenpaket-4/sql/04_select.sql` bis `06_fehleranalyse.sql` |
| Aufgabenpaket 4: ePortfolio und Fremdgruppenprüfung | `aufgabenpaket-4/portfolio/` |
| Aufgabenpaket 5: Benutzer, Rechte, Systemobjekte und Aufräumen | `aufgabenpaket-5/` |
| Weiterführender Lern- und Übungsplan | `LERNPLAN-DATENBANK-EXPERTE.md` |

## Persönlicher Nachweisstatus

| Bereich | Vorbereitet | Eigene Ausgabe eingefügt | Selbst erklärt |
| --- | :---: | :---: | :---: |
| Normalisierung | ja | [ ] | [ ] |
| Chen- und relationales Modell | ja | [ ] | [ ] |
| Schema und Testdaten | ja | [ ] | [ ] |
| sechs SELECT-Abfragen | ja | [ ] | [ ] |
| UPDATE und DELETE | ja | [ ] | [ ] |
| drei Fehlerfälle | ja | [ ] | [ ] |
| Integritätsregeln | ja | [ ] | [ ] |
| Rollen und Rechte | ja | ja, bereinigte Servernachweise | [ ] |
| DBMS, Ports, Clients und Logs | ja | [ ] | [ ] |
| Reflexion und eigener Beitrag | Vorlage | [ ] | [ ] |

Die Matrix zeigt, wo ein Nachweis vorbereitet ist. Für die Bewertung müssen
eigene Ausgaben, Begründungen und Reflexionen ergänzt werden. Die vollständige
Lern- und Abgabeprüfung steht in
[`docs/06-lernpfad-und-bewertung.md`](../docs/06-lernpfad-und-bewertung.md).
