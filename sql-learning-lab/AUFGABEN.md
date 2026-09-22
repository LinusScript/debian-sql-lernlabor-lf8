# Aufgaben und Nachweise

## 1. DBMS und Verbindung

1. Ermittle MariaDB-Version, Serverstatus, Port und Bind-Adresse.
2. Verbinde dich als `sqlstudent` mit `schule`.
3. Starte die Sitzung mit `./bin/start-sql-session.sh` und weise die Logdatei nach.
4. Stoppe und starte MariaDB kontrolliert. Notiere den Rückfallweg bei einem Startfehler.
5. Prüfe das Dienstprotokoll mit `journalctl`.

## 2. Rohdaten und Normalisierung

1. Sichere den aktuellen Stand.
2. Bestimme den zusammengesetzten Schlüssel der Rohrelation.
3. Dokumentiere Einfüge-, Änderungs- und Löschanomalie.
4. Zerlege die Rohrelation schrittweise bis zur 3NF.
5. Begründe Schlüssel, Korrekturen und offene Annahmen.

## 3. Modellierung

1. Erkläre jede Kardinalität und Teilnahmebedingung im Chen-Modell.
2. Begründe `verkaufspositionen` als schwache Entität mit partiellem Schlüssel `positions_nr`.
3. Leite das relationale Schema ab.
4. Dokumentiere mindestens drei Übereinstimmungen oder Abweichungen zu deiner Unterrichtsvorlage.

## 4. Schema und Import

1. Finde mindestens fünf Fehler in `00_rohskript_mit_fehlern.sql`.
2. Begründe die Erstellreihenfolge in `01_schema.sql`.
3. Prüfe Datentypen, Längen, NULL-Regeln, Standardwerte und Indizes.
4. Importiere Schema und Testdaten geordnet.
5. Prüfe die Zeilenzahlen jeder Tabelle.

## 5. Abfragen und Datenänderungen

1. Führe alle sechs Abfragen aus `03_select_beispiele.sql` aus.
2. Erkläre WHERE, ORDER BY, JOIN, GROUP BY, COUNT, AVG und Aliasnamen.
3. Belege UPDATE und DELETE jeweils durch Vorher-Nachher-Ausgaben.
4. Nutze Transaktionen und ROLLBACK, bevor du Änderungen dauerhaft bestätigst.

## 6. Integrität

1. Prüfe einen gültigen Verkaufsfall.
2. Erzeuge kontrolliert einen ungültigen Fremdschlüssel.
3. Prüfe das Löschen einer verwendeten Kategorie mit RESTRICT.
4. Prüfe Lieferantenlöschung mit SET NULL.
5. Prüfe Verkaufslöschung mit CASCADE.

## 7. Benutzer und Rechte

1. Vergleiche die drei Lernkonten mit `SHOW GRANTS` und `SHOW CREATE USER`.
2. Teste je Konto zwei erlaubte und zwei verbotene Befehle.
3. Entziehe `sql_pflege` vorübergehend DELETE und erteile es anschließend erneut.
4. Erstelle und lösche ein temporäres Konto ausschließlich mit SQL-Anweisungen.
5. Begründe, warum `mysql.user` nicht direkt verändert wird.

## 8. Fehleranalyse

1. Reproduziere drei Fehler aus `07_fehlerfaelle.sql` einzeln.
2. Notiere Fehlermeldung, Ursache und korrigierte Anweisung.
3. Ordne jeden Fehler einer Kategorie zu: Syntax, Berechtigung oder Integrität.

## 9. ePortfolio und Reflexion

1. Füge Aufgabenstellung, SQL-Anweisung, Ergebnis und Erklärung zusammen.
2. Halte eine gelungene fachliche Entscheidung fest.
3. Beschreibe eine Schwierigkeit, Ursache und Lösung.
4. Begründe eine Arbeitsweise, die du erneut einsetzen würdest.
5. Formuliere einen konkreten nächsten Lernschritt.
