-- Aufgabenpakete 1 und 2: 3NF- und EER-Modell technisch umsetzen.
-- Der Datenbankname enthält ein Leerzeichen und wird deshalb mit Backticks
-- begrenzt.

CREATE DATABASE IF NOT EXISTS `Datenbank Lernfeld08`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `Datenbank Lernfeld08`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS position;
DROP TABLE IF EXISTS verkauf;
DROP TABLE IF EXISTS artikel;
DROP TABLE IF EXISTS hersteller;
DROP TABLE IF EXISTS mitarbeiter;
DROP TABLE IF EXISTS kunde;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE kunde (
    kunden_id    INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nachname     VARCHAR(80) NOT NULL,
    vorname      VARCHAR(80) NOT NULL,
    strasse      VARCHAR(120) NOT NULL,
    plz          VARCHAR(10) NOT NULL,
    ort          VARCHAR(80) NOT NULL,
    land         VARCHAR(80) NOT NULL,
    geburtsdatum DATE NOT NULL,
    CONSTRAINT pk_kunde PRIMARY KEY (kunden_id),
    INDEX idx_kunde_name (nachname, vorname)
) ENGINE=InnoDB;

CREATE TABLE mitarbeiter (
    mitarbeiter_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nachname       VARCHAR(80) NOT NULL,
    vorname        VARCHAR(80) NOT NULL,
    land           VARCHAR(80) NOT NULL,
    CONSTRAINT pk_mitarbeiter PRIMARY KEY (mitarbeiter_id),
    CONSTRAINT uq_mitarbeiter_name_land
        UNIQUE (nachname, vorname, land)
) ENGINE=InnoDB;

CREATE TABLE hersteller (
    hersteller_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name          VARCHAR(120) NOT NULL,
    land          VARCHAR(80) NOT NULL,
    CONSTRAINT pk_hersteller PRIMARY KEY (hersteller_id),
    CONSTRAINT uq_hersteller_name UNIQUE (name)
) ENGINE=InnoDB;

CREATE TABLE artikel (
    artikel_id    INT UNSIGNED NOT NULL AUTO_INCREMENT,
    hersteller_id INT UNSIGNED NOT NULL,
    bezeichnung   VARCHAR(120) NOT NULL,
    CONSTRAINT pk_artikel PRIMARY KEY (artikel_id),
    CONSTRAINT uq_artikel_bezeichnung_hersteller
        UNIQUE (bezeichnung, hersteller_id),
    CONSTRAINT fk_artikel_hersteller
        FOREIGN KEY (hersteller_id)
        REFERENCES hersteller (hersteller_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    INDEX idx_artikel_hersteller (hersteller_id)
) ENGINE=InnoDB;

CREATE TABLE verkauf (
    verkaufs_id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
    kunden_id     INT UNSIGNED NOT NULL,
    mitarbeiter_id INT UNSIGNED NOT NULL,
    CONSTRAINT pk_verkauf PRIMARY KEY (verkaufs_id),
    CONSTRAINT fk_verkauf_kunde
        FOREIGN KEY (kunden_id)
        REFERENCES kunde (kunden_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_verkauf_mitarbeiter
        FOREIGN KEY (mitarbeiter_id)
        REFERENCES mitarbeiter (mitarbeiter_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    INDEX idx_verkauf_kunde (kunden_id),
    INDEX idx_verkauf_mitarbeiter (mitarbeiter_id)
) ENGINE=InnoDB;

-- Schwache Entität: positions_nr ist nur innerhalb eines Verkaufs eindeutig.
CREATE TABLE position (
    verkaufs_id  INT UNSIGNED NOT NULL,
    positions_nr SMALLINT UNSIGNED NOT NULL,
    artikel_id   INT UNSIGNED NOT NULL,
    menge        SMALLINT UNSIGNED NOT NULL,
    einzelpreis  DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_position PRIMARY KEY (verkaufs_id, positions_nr),
    CONSTRAINT chk_position_menge CHECK (menge > 0),
    CONSTRAINT chk_position_einzelpreis CHECK (einzelpreis > 0),
    CONSTRAINT fk_position_verkauf
        FOREIGN KEY (verkaufs_id)
        REFERENCES verkauf (verkaufs_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_position_artikel
        FOREIGN KEY (artikel_id)
        REFERENCES artikel (artikel_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    INDEX idx_position_artikel (artikel_id)
) ENGINE=InnoDB;
