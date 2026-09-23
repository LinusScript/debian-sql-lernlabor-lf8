-- A4.1.2/A4.1.3: Datenbank, Tabellen und Primaerschluessel anlegen.
-- Fremdschluessel folgen bewusst erst in 02_integritaet.sql.
-- Dieses Skript ueberschreibt keine vorhandene Datenbank.

CREATE DATABASE dbverkauf_ap4
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE dbverkauf_ap4;

-- Namen sind unterschiedlich lang; VARCHAR vermeidet unnoetige Leerzeichen.
CREATE TABLE kategorie (
    kategorie_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name         VARCHAR(80) NOT NULL,
    beschreibung VARCHAR(255) NULL,
    CONSTRAINT pk_kategorie PRIMARY KEY (kategorie_id),
    CONSTRAINT uq_kategorie_name UNIQUE (name)
) ENGINE=InnoDB;

CREATE TABLE lieferant (
    lieferant_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name         VARCHAR(120) NOT NULL,
    kontakt      VARCHAR(120) NULL,
    CONSTRAINT pk_lieferant PRIMARY KEY (lieferant_id),
    CONSTRAINT uq_lieferant_name UNIQUE (name)
) ENGINE=InnoDB;

CREATE TABLE kunde (
    kunde_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name     VARCHAR(120) NOT NULL,
    email    VARCHAR(190) NULL,
    strasse  VARCHAR(120) NOT NULL,
    -- Postleitzahlen sind Text: fuehrende Nullen bleiben erhalten.
    plz      VARCHAR(10) NOT NULL,
    ort      VARCHAR(80) NOT NULL,
    CONSTRAINT pk_kunde PRIMARY KEY (kunde_id),
    CONSTRAINT uq_kunde_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE artikel (
    artikel_id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
    kategorie_id INT UNSIGNED NOT NULL,
    lieferant_id INT UNSIGNED NULL,
    sku          VARCHAR(20) NOT NULL,
    bezeichnung  VARCHAR(120) NOT NULL,
    -- DECIMAL speichert Geldwerte exakt mit zwei Nachkommastellen.
    preis        DECIMAL(10,2) NOT NULL,
    bestand      INT UNSIGNED NOT NULL DEFAULT 0,
    aktiv        BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT pk_artikel PRIMARY KEY (artikel_id),
    CONSTRAINT uq_artikel_sku UNIQUE (sku),
    CONSTRAINT chk_artikel_preis CHECK (preis > 0)
) ENGINE=InnoDB;

CREATE TABLE verkauf (
    verkauf_id  INT UNSIGNED NOT NULL AUTO_INCREMENT,
    kunde_id    INT UNSIGNED NULL,
    verkauft_am DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      ENUM('offen', 'bezahlt', 'storniert') NOT NULL DEFAULT 'offen',
    CONSTRAINT pk_verkauf PRIMARY KEY (verkauf_id)
) ENGINE=InnoDB;

-- Schwache Entitaet: positions_nr ist nur innerhalb eines Verkaufs eindeutig.
CREATE TABLE position (
    verkauf_id   INT UNSIGNED NOT NULL,
    positions_nr SMALLINT UNSIGNED NOT NULL,
    artikel_id   INT UNSIGNED NOT NULL,
    menge        SMALLINT UNSIGNED NOT NULL,
    einzelpreis  DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_position PRIMARY KEY (verkauf_id, positions_nr),
    CONSTRAINT chk_position_menge CHECK (menge > 0),
    CONSTRAINT chk_position_preis CHECK (einzelpreis > 0)
) ENGINE=InnoDB;
