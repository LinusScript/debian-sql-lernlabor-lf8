-- A4.1.4: Erlaubte und unzulaessige Fremdschluesselfaelle.
-- Mit --force ausfuehren, damit erwartete Fehler die Pruefung nicht abbrechen.

tee /root/lf8-ap4/logs/A4_1_4_integritaetstests.txt

USE dbverkauf_ap4;

-- Erlaubt: Artikel mit vorhandener Kategorie und vorhandenem Lieferanten.
START TRANSACTION;
INSERT INTO artikel
    (artikel_id, kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
VALUES
    (190, 1, 1, 'AP4-FK-OK', 'Gueltiger FK-Test', 10.00, 1);
SELECT artikel_id, kategorie_id, lieferant_id FROM artikel WHERE artikel_id = 190;
ROLLBACK;

-- Unzulaessig: Kategorie 999999 existiert nicht.
INSERT INTO artikel
    (artikel_id, kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
VALUES
    (191, 999999, 1, 'AP4-FK-ERR', 'Ungueltiger FK-Test', 10.00, 1);

-- RESTRICT: verwendete Kategorie Hardware darf nicht geloescht werden.
DELETE FROM kategorie WHERE kategorie_id = 1;

-- SET NULL: Testlieferant wird geloescht, Artikel bleibt mit NULL bestehen.
START TRANSACTION;
INSERT INTO lieferant (lieferant_id, name) VALUES (190, 'AP4 Testlieferant');
INSERT INTO artikel
    (artikel_id, kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
VALUES
    (192, 1, 190, 'AP4-SET-NULL', 'SET-NULL-Test', 10.00, 1);
DELETE FROM lieferant WHERE lieferant_id = 190;
SELECT artikel_id, lieferant_id FROM artikel WHERE artikel_id = 192;
ROLLBACK;

-- CASCADE: Positionen eines temporaeren Verkaufs werden mitgeloescht.
START TRANSACTION;
INSERT INTO verkauf (verkauf_id, kunde_id, status) VALUES (190, 1, 'offen');
INSERT INTO position
    (verkauf_id, positions_nr, artikel_id, menge, einzelpreis)
VALUES
    (190, 1, 101, 1, 26.50);
SELECT COUNT(*) AS positionen_vorher FROM position WHERE verkauf_id = 190;
DELETE FROM verkauf WHERE verkauf_id = 190;
SELECT COUNT(*) AS positionen_nachher FROM position WHERE verkauf_id = 190;
ROLLBACK;

-- RESTRICT: Artikel 101 bleibt wegen vorhandener Position geschuetzt.
DELETE FROM artikel WHERE artikel_id = 101;

notee
