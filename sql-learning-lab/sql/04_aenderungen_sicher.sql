USE schule;

-- UPDATE mit Vorher-Nachher-Vergleich. ROLLBACK stellt den Ausgangszustand wieder her.
SELECT 'VORHER' AS stand, artikel_id, sku, preis
FROM artikel WHERE sku = 'SKU-1001';

START TRANSACTION;
UPDATE artikel
SET preis = 26.50
WHERE sku = 'SKU-1001';

SELECT 'NACHHER_VOR_ROLLBACK' AS stand, artikel_id, sku, preis
FROM artikel WHERE sku = 'SKU-1001';
ROLLBACK;

SELECT 'NACH_ROLLBACK' AS stand, artikel_id, sku, preis
FROM artikel WHERE sku = 'SKU-1001';

-- DELETE eines eigens angelegten Testartikels.
START TRANSACTION;
INSERT INTO artikel (kategorie_id, sku, bezeichnung, preis, bestand)
SELECT kategorie_id, 'TEST-DEL', 'Artikel zum Loeschen', 1.00, 0
FROM kategorien WHERE name = 'Hardware';

SELECT 'VOR_DELETE' AS stand, artikel_id, sku, bezeichnung
FROM artikel WHERE sku = 'TEST-DEL';

DELETE FROM artikel WHERE sku = 'TEST-DEL';

SELECT 'NACH_DELETE' AS stand, COUNT(*) AS verbleibende_testartikel
FROM artikel WHERE sku = 'TEST-DEL';
ROLLBACK;

SELECT 'NACH_ROLLBACK' AS stand, COUNT(*) AS verbleibende_testartikel
FROM artikel WHERE sku = 'TEST-DEL';
