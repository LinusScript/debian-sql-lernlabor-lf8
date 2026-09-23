-- A4.2.3: UPDATE und DELETE immer mit derselben WHERE-Bedingung pruefen.

tee /root/lf8-ap4/logs/A4_2_3_aendern_loeschen.txt

USE dbverkauf_ap4;
START TRANSACTION;

-- Genau Artikel 101 wird von 24,90 Euro auf 26,50 Euro geaendert.
SELECT artikel_id, sku, bezeichnung, preis
FROM artikel
WHERE artikel_id = 101;

UPDATE artikel
SET preis = 26.50
WHERE artikel_id = 101;

SELECT artikel_id, sku, bezeichnung, preis
FROM artikel
WHERE artikel_id = 101;

-- Artikel 105 wird geloescht. Er wird von keiner Verkaufsposition referenziert.
SELECT artikel_id, sku, bezeichnung, preis
FROM artikel
WHERE artikel_id = 105;

DELETE FROM artikel
WHERE artikel_id = 105;

SELECT artikel_id, sku, bezeichnung, preis
FROM artikel
WHERE artikel_id = 105;

COMMIT;

-- Aktualisierte Soll-Tabelle nach UPDATE und DELETE.
SELECT artikel_id, sku, bezeichnung, preis, bestand
FROM artikel
ORDER BY artikel_id;

notee
