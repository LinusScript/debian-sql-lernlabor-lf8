-- Jeden Fehler einzeln ausfuehren, Meldung dokumentieren und danach korrigieren.

-- Fehler 1: Syntaxfehler
SELEKT sku, bezeichnung FROM artikel;
-- Korrektur:
SELECT sku, bezeichnung FROM artikel;

-- Fehler 2: unbekannte Spalte
SELECT artikelnummer, bezeichnung FROM artikel;
-- Korrektur:
SELECT artikel_id, bezeichnung FROM artikel;

-- Fehler 3: Fremdschluessel verletzt
INSERT INTO verkaufspositionen
    (verkauf_id, positions_nr, artikel_id, menge, einzelpreis)
VALUES (1, 99, 999999, 1, 10.00);
-- Korrektur: eine vorhandene artikel_id gezielt ermitteln.
INSERT INTO verkaufspositionen
    (verkauf_id, positions_nr, artikel_id, menge, einzelpreis)
SELECT 1, 99, artikel_id, 1, preis
FROM artikel WHERE sku = 'SKU-1001';
DELETE FROM verkaufspositionen WHERE verkauf_id = 1 AND positions_nr = 99;

-- Berechtigungsfehler separat testen:
-- mariadb -u sql_leser -p schule
-- UPDATE artikel SET preis = preis + 1 WHERE sku = 'SKU-1001';
