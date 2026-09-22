-- Mit --force ausfuehren, damit erwartete Fehler die weiteren Tests nicht stoppen:
-- mariadb --force -u sqlstudent -p schule < 05_integritaetstests.sql

USE schule;

-- Gueltiger Fall
START TRANSACTION;
INSERT INTO verkaeufe (kunde_id, status) VALUES (1, 'offen');
SET @neuer_verkauf = LAST_INSERT_ID();
INSERT INTO verkaufspositionen
    (verkauf_id, positions_nr, artikel_id, menge, einzelpreis)
SELECT @neuer_verkauf, 1, artikel_id, 1, preis
FROM artikel WHERE sku = 'SKU-1001';
SELECT * FROM v_verkaufsuebersicht WHERE verkauf_id = @neuer_verkauf;
ROLLBACK;

-- Ungueltig 1: Kategorie 999999 existiert nicht.
INSERT INTO artikel (kategorie_id, sku, bezeichnung, preis, bestand)
VALUES (999999, 'FEHLER-FK', 'Ungueltiger Fremdschluessel', 10.00, 1);

-- Ungueltig 2: SKU ist eindeutig und darf nicht doppelt vorkommen.
INSERT INTO artikel (kategorie_id, sku, bezeichnung, preis, bestand)
SELECT kategorie_id, 'SKU-1001', 'Doppelte SKU', 10.00, 1
FROM kategorien WHERE name = 'Hardware';

-- RESTRICT: Eine verwendete Kategorie darf nicht geloescht werden.
DELETE FROM kategorien WHERE name = 'Hardware';

-- SET NULL: Artikel bleibt erhalten, wenn sein Testlieferant geloescht wird.
START TRANSACTION;
INSERT INTO lieferanten (name) VALUES ('Temporärer Lieferant');
SET @lieferant = LAST_INSERT_ID();
INSERT INTO artikel (kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
SELECT kategorie_id, @lieferant, 'TEST-NULL', 'SET-NULL-Test', 2.00, 1
FROM kategorien WHERE name = 'Hardware';
DELETE FROM lieferanten WHERE lieferant_id = @lieferant;
SELECT sku, lieferant_id FROM artikel WHERE sku = 'TEST-NULL';
ROLLBACK;

-- CASCADE: Positionen werden mit ihrem Testverkauf geloescht.
START TRANSACTION;
SELECT COUNT(*) AS positionen_vorher
FROM verkaufspositionen WHERE verkauf_id = 1;
DELETE FROM verkaeufe WHERE verkauf_id = 1;
SELECT COUNT(*) AS positionen_nachher
FROM verkaufspositionen WHERE verkauf_id = 1;
ROLLBACK;
