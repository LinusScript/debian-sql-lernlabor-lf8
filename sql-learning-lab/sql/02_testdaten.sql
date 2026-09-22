USE schule;

INSERT INTO roh_artikel (sku, bezeichnung, kategorie_name, lieferant_name, preis, bestand) VALUES
('SKU-1001', 'USB-Tastatur',              'Hardware', 'Lerntechnik GmbH', 24.90, 20),
('SKU-1002', 'Ergonomische Maus',         'Hardware', 'Lerntechnik GmbH', 29.50, 15),
('SKU-2001', 'Gigabit-Switch 8-Port',     'Netzwerk', 'Campus IT KG',     59.90,  8),
('SKU-2002', 'Netzwerkkabel Cat6, 5 m',  'Netzwerk', 'Campus IT KG',      8.90, 40),
('SKU-3001', 'USB-SSD 1 TB',              'Speicher', 'Lerntechnik GmbH', 84.00,  6);

-- Geordneter Import: zuerst Eltern, danach abhaengige Datensaetze.
INSERT INTO kategorien (name)
SELECT DISTINCT kategorie_name FROM roh_artikel ORDER BY kategorie_name;

INSERT INTO lieferanten (name)
SELECT DISTINCT lieferant_name
FROM roh_artikel
WHERE lieferant_name IS NOT NULL
ORDER BY lieferant_name;

INSERT INTO artikel (kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
SELECT
    k.kategorie_id,
    l.lieferant_id,
    r.sku,
    r.bezeichnung,
    r.preis,
    r.bestand
FROM roh_artikel AS r
JOIN kategorien AS k ON k.name = r.kategorie_name
LEFT JOIN lieferanten AS l ON l.name = r.lieferant_name
ORDER BY r.roh_id;

INSERT INTO kunden (name, email) VALUES
('Alice Beispiel', 'alice@example.test'),
('Bob Beispiel',   'bob@example.test'),
('Carla Beispiel', 'carla@example.test');

INSERT INTO verkaeufe (kunde_id, verkauft_am, status) VALUES
(1, '2026-09-01 09:15:00', 'bezahlt'),
(2, '2026-09-02 13:30:00', 'bezahlt'),
(3, '2026-09-03 16:45:00', 'offen');

INSERT INTO verkaufspositionen (verkauf_id, positions_nr, artikel_id, menge, einzelpreis) VALUES
(1, 1, (SELECT artikel_id FROM artikel WHERE sku='SKU-1001'), 1, 24.90),
(1, 2, (SELECT artikel_id FROM artikel WHERE sku='SKU-2002'), 2,  8.90),
(2, 1, (SELECT artikel_id FROM artikel WHERE sku='SKU-2001'), 1, 59.90),
(2, 2, (SELECT artikel_id FROM artikel WHERE sku='SKU-3001'), 1, 84.00),
(3, 1, (SELECT artikel_id FROM artikel WHERE sku='SKU-2002'), 3,  8.90),
(3, 2, (SELECT artikel_id FROM artikel WHERE sku='SKU-1002'), 1, 29.50);

SELECT 'roh_artikel' AS tabelle, COUNT(*) AS zeilen FROM roh_artikel
UNION ALL SELECT 'kategorien', COUNT(*) FROM kategorien
UNION ALL SELECT 'lieferanten', COUNT(*) FROM lieferanten
UNION ALL SELECT 'artikel', COUNT(*) FROM artikel
UNION ALL SELECT 'kunden', COUNT(*) FROM kunden
UNION ALL SELECT 'verkaeufe', COUNT(*) FROM verkaeufe
UNION ALL SELECT 'verkaufspositionen', COUNT(*) FROM verkaufspositionen;
