-- A4.1.4: Beziehungen aus dem relationalen Modell ergaenzen.

USE dbverkauf_ap4;

-- Eine verwendete Kategorie darf nicht geloescht werden.
ALTER TABLE artikel
    ADD CONSTRAINT fk_artikel_kategorie
        FOREIGN KEY (kategorie_id)
        REFERENCES kategorie (kategorie_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT;

-- Ein Artikel bleibt erhalten, wenn ein optionaler Lieferant entfernt wird.
ALTER TABLE artikel
    ADD CONSTRAINT fk_artikel_lieferant
        FOREIGN KEY (lieferant_id)
        REFERENCES lieferant (lieferant_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL;

-- Historische Verkaeufe bleiben beim Entfernen eines Kunden erhalten.
ALTER TABLE verkauf
    ADD CONSTRAINT fk_verkauf_kunde
        FOREIGN KEY (kunde_id)
        REFERENCES kunde (kunde_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL;

-- Positionen sind existenzabhaengig und folgen ihrem Verkauf.
ALTER TABLE position
    ADD CONSTRAINT fk_position_verkauf
        FOREIGN KEY (verkauf_id)
        REFERENCES verkauf (verkauf_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE;

-- Verkaufshistorie darf nicht durch Artikelloeschungen beschaedigt werden.
ALTER TABLE position
    ADD CONSTRAINT fk_position_artikel
        FOREIGN KEY (artikel_id)
        REFERENCES artikel (artikel_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT;

SHOW CREATE TABLE artikel;
SHOW CREATE TABLE verkauf;
SHOW CREATE TABLE position;
