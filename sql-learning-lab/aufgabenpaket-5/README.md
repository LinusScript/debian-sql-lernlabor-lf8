# Aufgabenpaket 5: Benutzer und Rechte verwalten

Dieses Aufgabenpaket setzt die Benutzer- und Rechteverwaltung praktisch auf
der Datenbank `dbverkauf_ap4` um. Die Datenbank stammt aus Aufgabenpaket 4.
Ihre Tabellen und Projektdaten bleiben erhalten.

## Vorgabe der Aufgabenstellung

Alle SQL-Anweisungen werden direkt in interaktiven MariaDB-Konsolen
eingegeben und mit dem Clientbefehl `tee` protokolliert. Deshalb enthält
dieser Ordner bewusst keine zusätzlichen SQL-Skripte.

## Inhalte

| Bereich | Nachweis |
| --- | --- |
| A5.1 Rechte planen | Rechtematrix im ePortfolio |
| A5.2 Konten anlegen | drei lokale Konten mit `Benutzer@localhost` |
| A5.3 Rechte vergeben | `GRANT` und `SHOW GRANTS FOR` |
| A5.4 Rechte testen | je Konto mindestens zwei erlaubte und zwei verbotene Befehle |
| A5.5 Speicherung untersuchen | `SHOW CREATE USER`, `mysql.user`, `mysql.global_priv`, `mysql.db` |
| A5.6 Aufräumen | `REVOKE`, erneuter Negativtest und `DROP USER` |

## Dateien

| Pfad | Zweck |
| --- | --- |
| `portfolio/AUFGABENPAKET-5.md` | vollständiger Lösungsweg und ePortfolio-Nachweis |
| `nachweise/` | bereinigte Konsolenprotokolle ohne Passwörter oder Hashes |

## Durchführungsstatus

Die praktische Durchführung wurde am 23. September 2026 auf `debian-vm`
mit MariaDB 11.8.6 abgeschlossen. Alle Positiv- und Negativtests entsprachen
der Rechtematrix. Der REVOKE-Test war erfolgreich. Anschließend wurden die
drei temporären Konten, der Testdatensatz und die Testtabelle entfernt. Die
Projektdatenbank blieb unverändert mit sechs Tabellen und vier Artikeln
erhalten.

## Sicherheitsregeln

- Die drei Konten gelten ausschließlich für die lokale Übung.
- Der Hostteil ist immer `localhost`.
- Rechte gelten nur für `dbverkauf_ap4.*`, niemals global für `*.*`.
- Die Übungskonten erhalten keine Rechte auf die Datenbank `mysql`.
- Grant-Tabellen und Systemansichten werden nur gelesen, nie direkt geändert.
- Passwörter und Passwort-Hashes werden nicht in Git gespeichert.
- Am Ende werden ausschließlich die drei neu angelegten Konten entfernt.
- Das MariaDB-Administrationskonto und die Projektdatenbank bleiben erhalten.

## Rechtematrix

| Aufgabenbereich | Erlaubt | Bewusst nicht vergeben | Begründung |
| --- | --- | --- | --- |
| Lesen | `SELECT` | `INSERT`, `UPDATE`, `DELETE`, `CREATE`, `ALTER`, `DROP`, globale Rechte | Daten auswerten, aber weder Daten noch Struktur verändern |
| Datenpflege | `SELECT`, `INSERT`, `UPDATE`, `DELETE` | `CREATE`, `ALTER`, `DROP`, Benutzer- und globale Rechte | Datensätze pflegen, aber das Schema und Konten nicht verwalten |
| Schemaentwicklung | `CREATE`, `ALTER`, `DROP`, `INDEX` | `SELECT`, `INSERT`, `UPDATE`, `DELETE`, Benutzer- und globale Rechte | Tabellenstruktur bearbeiten, ohne Fachdaten zu lesen oder zu ändern |

Die Trennung folgt dem Prinzip der minimalen Rechte: Jedes Konto erhält nur
die Befehle, die es für seinen Aufgabenbereich tatsächlich benötigt.
