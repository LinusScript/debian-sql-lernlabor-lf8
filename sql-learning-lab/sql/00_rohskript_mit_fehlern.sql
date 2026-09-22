-- UEBUNG: Dieses Skript nicht ungeprueft ausfuehren.
-- Finde mindestens fuenf fachliche oder technische Probleme und begruende sie.

CREATE TABLE artikel_falsch (
    artikel_id INT,
    sku VARCHAR(5),
    bezeichnung VARCHAR(20) NULL,
    preis FLOAT,
    bestand VARCHAR(10) DEFAULT 'nichts',
    kategorie_id BIGINT NOT NULL,
    CONSTRAINT fk_falsch_kategorie
        FOREIGN KEY (kategorie_id) REFERENCES kategorien_falsch(kategorie_id)
);

CREATE TABLE kategorien_falsch (
    kategorie_id INT,
    name VARCHAR(30)
);

-- Prueffragen:
-- 1. Stimmt die Erstellreihenfolge fuer den Fremdschluessel?
-- 2. Welche Primaer- und Eindeutigkeitsschluessel fehlen?
-- 3. Passen Datentypen und Laengen zum fachlichen Inhalt?
-- 4. Sind NULL-Regeln und Standardwerte sinnvoll?
-- 5. Sind die Datentypen von Fremd- und Primaerschluessel kompatibel?
-- 6. Welcher Datentyp ist fuer Geld besser geeignet als FLOAT?
