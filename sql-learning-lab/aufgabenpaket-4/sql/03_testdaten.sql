-- A4.2.1: Stammdaten vor abhaengigen Daten einfuegen.
-- Explizite IDs machen die Soll-Tabelle und Folgeaufgaben nachvollziehbar.

USE dbverkauf_ap4;

START TRANSACTION;

INSERT INTO kategorie (kategorie_id, name, beschreibung) VALUES
    (1, 'Hardware', 'Eingabegeraete und Arbeitsplatztechnik'),
    (2, 'Netzwerk', 'Komponenten fuer lokale Netzwerke'),
    (3, 'Speicher', 'Mobile und interne Datenspeicher');

INSERT INTO lieferant (lieferant_id, name, kontakt) VALUES
    (1, 'Lerntechnik GmbH', 'service@lerntechnik.example'),
    (2, 'Campus IT KG', 'kontakt@campus-it.example');

INSERT INTO kunde (kunde_id, name, email, strasse, plz, ort) VALUES
    (1, 'Alice Beispiel', 'alice@example.test', 'Schulweg 1', '01234', 'Lernstadt'),
    (2, 'Bob Beispiel', 'bob@example.test', 'Laborstrasse 8', '59823', 'Arnsberg');

INSERT INTO artikel
    (artikel_id, kategorie_id, lieferant_id, sku, bezeichnung, preis, bestand)
VALUES
    (101, 1, 1, 'AP4-1001', 'USB-Tastatur',             24.90, 20),
    (102, 1, 1, 'AP4-1002', 'Ergonomische Maus',        29.50, 15),
    (103, 2, 2, 'AP4-2001', 'Gigabit-Switch 8-Port',    59.90,  8),
    (104, 2, 2, 'AP4-2002', 'Netzwerkkabel Cat6, 5 m',   8.90, 40),
    (105, 3, 1, 'AP4-3001', 'USB-SSD 1 TB',             84.00,  6);

INSERT INTO verkauf (verkauf_id, kunde_id, verkauft_am, status) VALUES
    (1, 1, '2026-09-23 09:15:00', 'bezahlt'),
    (2, 2, '2026-09-23 10:30:00', 'offen');

-- Artikel 105 bleibt absichtlich ohne Position und kann in A4.2.3 geloescht werden.
INSERT INTO position
    (verkauf_id, positions_nr, artikel_id, menge, einzelpreis)
VALUES
    (1, 1, 101, 1, 24.90),
    (1, 2, 104, 2,  8.90),
    (2, 1, 103, 1, 59.90);

COMMIT;

SELECT artikel_id, sku, bezeichnung, preis, bestand
FROM artikel
ORDER BY artikel_id;
