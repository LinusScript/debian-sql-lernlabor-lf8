-- A4.2.4: Mit --force ausfuehren, weil zwei Serverfehler erwartet werden.

tee /root/lf8-ap4/logs/A4_2_4_fehleranalyse.txt

USE dbverkauf_ap4;

-- Fall 1, DQL: falscher Tabellenname. Erwartung: Tabelle existiert nicht.
SELECT * FROM artikell;
-- Korrektur nach SHOW TABLES:
SHOW TABLES;
SELECT artikel_id, bezeichnung FROM artikel ORDER BY artikel_id;

-- Fall 2, DQL: Das Semikolon fehlt zunaechst nach der ersten Zeile.
-- Der interaktive Client zeigt deshalb den Fortsetzungsprompt -> an.
-- Erst das Semikolon nach ORDER BY sendet die vollstaendige Anweisung.
SELECT artikel_id, bezeichnung
FROM artikel
ORDER BY artikel_id;

-- Fall 3, DML: Text ist fuer DECIMAL ungueltig.
SELECT @@SESSION.sql_mode AS sql_modus;
INSERT INTO artikel
    (artikel_id, kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
VALUES
    (199, 1, 1, 'AP4-FEHLER', 'Ungueltiger Preis', 'kein-preis', 1);
SHOW WARNINGS;

-- Korrektur: gueltiger Dezimalwert; danach Testdatensatz gezielt entfernen.
INSERT INTO artikel
    (artikel_id, kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
VALUES
    (199, 1, 1, 'AP4-FEHLER', 'Korrigierter Preis', 9.99, 1);
SELECT artikel_id, sku, bezeichnung, preis
FROM artikel
WHERE artikel_id = 199;
DELETE FROM artikel WHERE artikel_id = 199;

notee
