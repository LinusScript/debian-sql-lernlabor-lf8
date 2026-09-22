# Lernpfad und Bewertung

Diese Zuordnung basiert auf dem Bewertungsbogen
`BBK_TW_1_LF8 - Lernende (1).xlsx`. Das Original wird nicht in diesem
Repository veröffentlicht. Die Tabelle zeigt, was gelernt, ausgeführt und mit
eigenen Ergebnissen belegt werden muss.

## Bewertungsstufen verstehen

Der Bogen unterscheidet vier Stufen:

| Punkte | Bedeutung | Konsequenz für den Nachweis |
| ---: | --- | --- |
| 0 | nicht erkennbar | Es fehlt ein verwertbarer Beleg. |
| 1 | in Ansätzen erkennbar | Ein Teil ist vorhanden, aber lückenhaft oder kaum erklärt. |
| 2 | häufig bzw. ansprechend erkennbar | Der Inhalt ist überwiegend richtig und nachvollziehbar. |
| 3 | vollständig erkennbar | Aufgabe, Ergebnis, Begründung und eigener Anteil sind vollständig belegt. |

Für die höchste Stufe genügt deshalb keine Sammlung fertiger Skripte. Der
eigene Lösungsweg, ausgeführte Ergebnisse, Begründungen und Reflexionen müssen
sichtbar sein.

## Fachliches Wissen

| Kriterium | Lernquelle | Eigener Nachweis |
| --- | --- | --- |
| 1NF bis 3NF, Abhängigkeiten, Schlüssel, Anomalien | `sql-learning-lab/modelle/normalisierung.md` | Rohrelation selbst zerlegen und drei Anomalien erklären |
| Chen, Kardinalitäten, Teilnahme, ER/EER, schwache Entität | `sql-learning-lab/modelle/chen.svg` und `chen.dot` | Modell zeigen und partiellen Schlüssel erklären |
| Struktur, Datentypen, Längen, NULL, Defaults, Indizes, Reihenfolge | `sql/01_schema.sql` | drei Entwurfsentscheidungen begründen |
| Rechtebedarf, Benutzer@Host, Systemobjekte | `sql/06_rollen_und_rechte.sql` | Konten und `SHOW GRANTS` dokumentieren |
| PK, FK, n:m und Integrität | `sql/01_schema.sql` und `05_integritaetstests.sql` | RESTRICT, CASCADE und SET NULL zeigen |
| DDL, DML, DQL, DCL, TCL | `sql/08_befehlsgruppen.sql` | jede Gruppe mit Zweck und Beispiel erklären |
| DBMS, Werkzeuge, Server, Client, Port, Verbindung | `docs/01-systemuebersicht.md` | Architektur und Ports ohne Ablesen erklären |
| WHERE, ORDER BY, COUNT/AVG und Alias | `sql/03_select_beispiele.sql` | sechs Abfragen ausführen und Ergebnisse erklären |

## Anwendung von Fachwissen

| Aufgabe | Vorgehen | Fertig, wenn |
| --- | --- | --- |
| Rohdaten sichern und bis 3NF normalisieren | Backup, Rohrelation, Abhängigkeiten, Zerlegung | Schlüssel, Korrekturen und Annahmen sind begründet |
| Chen-Modell erstellen und relationales Schema ableiten | Chen mit relationalem Modell vergleichen | drei Übereinstimmungen oder Abweichungen dokumentiert |
| DBMS einrichten und prüfen | Version, Port, Verbindung, Start/Stopp, `tee`, Logs | Rückfallweg und typische Fehler erklärt |
| Fünf Artikel und sechs SELECTs | `02_testdaten.sql`, `03_select_beispiele.sql` | COUNT/AVG, UPDATE/DELETE und drei Fehlerfälle belegt |
| Schema, Rohskriptbefunde und Import | `00`, `01`, `02`, `05` ausführen | fünf Befunde, Zeilenzahlen, drei Verkäufe und Integrität belegt |
| Drei Rollen umsetzen und testen | `06_rollen_und_rechte.sql` | je Rolle zwei erlaubte und zwei verbotene Befehle belegt |

## Methoden und Medien

- Lösungsweg von Rohdaten über Modell und Schema bis zur Datenbank erzählen.
- Normalisierung und Chen-Modell lesbar darstellen.
- Attribute, Schlüssel, Datentypen und Krähenfußbeziehungen zeigen.
- Im ePortfolio Aufgaben, Lösungen, Lösungswege und Schwierigkeiten verbinden.
- SQL und aussagekräftige Ausgaben kopierbar einfügen.
- Ergebnisse frei erklären und Rückfragen begründet beantworten.

## Reflexion und Selbststeuerung

Die Reflexion braucht konkrete Beispiele:

1. Was ist fachlich gut gelungen? Beispiel und Beleg nennen.
2. Welche Schwierigkeit trat auf? Ursache und Umgang erklären.
3. Welche Arbeitsweise würde erneut eingesetzt? Wirkung begründen.
4. Welcher nächste Lernschritt folgt daraus? Termin und prüfbares Ergebnis nennen.

Schwach: „SQL war schwierig, aber ich habe es geschafft.“

Stärker: „Der Fremdschlüsseltest schlug fehl, weil ich eine nicht vorhandene
`artikel_id` verwendete. Mit einer SELECT-Unterabfrage ermittelte ich zuerst
eine gültige ID. Als Nächstes übe ich zwei weitere Integritätsfehler und
dokumentiere Fehlermeldung, Ursache und Korrektur.“

## Arbeits- und Lernverhalten

- vereinbarte Arbeits- und Präsentationstermine einhalten
- eigenes ePortfolio auch bei Gruppenarbeit vollständig abgeben
- eigenen Beitrag und übernommene Aufgaben konkret benennen
- offene Punkte früh sichtbar machen und bearbeiten

## Empfohlener Sieben-Schritte-Lernzyklus

1. Thema in der Dokumentation lesen.
2. Beispiel ohne Änderung ausführen.
3. Ergebnis in eigenen Worten erklären.
4. Eine kontrollierte Variante bilden.
5. Einen Fehler absichtlich auslösen und analysieren.
6. Befehl, Ausgabe, Erklärung und Reflexion dokumentieren.
7. Bewertungsmatrix abhaken und einen nächsten Schritt festlegen.

## Abgabecheck

- [ ] Normalisierung von Rohrelation bis 3NF erklärt
- [ ] Chen- und relationales Modell eingefügt
- [ ] mindestens drei Modellvergleiche begründet
- [ ] Version, Ports, Dienste und Verbindung dokumentiert
- [ ] fünf Artikel und sechs SELECT-Abfragen belegt
- [ ] UPDATE und DELETE mit Vorher-Nachher-Nachweis gezeigt
- [ ] drei Fehlerfälle mit Meldung, Ursache und Korrektur dokumentiert
- [ ] fünf Rohskriptbefunde erklärt
- [ ] Zeilenzahlen und drei Verkaufsfälle geprüft
- [ ] gültige und ungültige Integritätsfälle dokumentiert
- [ ] drei Rollen und Rechteprüfungen belegt
- [ ] je Rolle zwei erlaubte und zwei verbotene Befehle getestet
- [ ] persönliche Schwierigkeit und konkreter nächster Schritt reflektiert
- [ ] eigener Beitrag und Termine dokumentiert
