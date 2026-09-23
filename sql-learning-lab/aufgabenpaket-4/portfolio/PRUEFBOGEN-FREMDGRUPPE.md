# A4.2.5: Prüfprotokoll für die SQL-Dateien einer anderen Gruppe

Diese Vorlage wird erst mit echten, unveränderten Kopien einer anderen Gruppe
ausgefüllt. Ohne deren relationales Modell, Soll-Tabelle und drei SQL-Dateien
ist keine fachlich ehrliche Bewertung möglich.

## Metadaten

- Geprüfte Gruppe: ____________________
- Datenstand/Datum: ____________________
- Prüferinnen und Prüfer: ____________________
- Verwendete Testdatenbank: ____________________

## Prüfpunkte

| Nr. | Prüfpunkt und konkrete Stelle | Status | Beleg/Begründung | Auswirkung und Korrektur |
| ---: | --- | --- | --- | --- |
| 1 | Datenbankname, `utf8mb4`, InnoDB | offen | | |
| 2 | Tabellen und Attribute entsprechen dem Modell | offen | | |
| 3 | Geldfelder als `DECIMAL`, PLZ als Text | offen | | |
| 4 | Primärschlüssel und Fremdschlüssel vollständig | offen | | |
| 5 | `RESTRICT`, `CASCADE`, `SET NULL` fachlich passend | offen | | |
| 6 | INSERT-Reihenfolge und fünf Artikel | offen | | |
| 7 | Soll-Tabelle entspricht `03_testdaten.sql` | offen | | |

Zulässige Statuswerte: **erfüllt**, **begründeter Mangel**, **offene Frage**.
Eine andere fachlich passende Modellierungsentscheidung ist kein Fehler.

## Sichere Ausführungsprüfung

Die Originale werden nicht verändert. Nur Kopien verwenden und darin jeden
Datenbanknamen auf eine getrennte Testdatenbank umstellen. Vor der Ausführung
alle `DROP`-Anweisungen einzeln prüfen. Reihenfolge: `01`, `02`, `03`.

## Fazit

- Besonders gut umgesetzt: ____________________
- Wichtigster belegter Mangel: ____________________
- Noch mit der anderen Gruppe zu klären: ____________________
- Erkenntnis für unser eigenes Modell: ____________________
