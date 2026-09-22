USE schule;

SET FOREIGN_KEY_CHECKS = 0;
DROP VIEW IF EXISTS v_verkaufsuebersicht;
DROP TABLE IF EXISTS verkaufspositionen;
DROP TABLE IF EXISTS verkaeufe;
DROP TABLE IF EXISTS artikel;
DROP TABLE IF EXISTS kunden;
DROP TABLE IF EXISTS lieferanten;
DROP TABLE IF EXISTS kategorien;
DROP TABLE IF EXISTS roh_artikel;
DROP TABLE IF EXISTS test;
SET FOREIGN_KEY_CHECKS = 1;

-- Staging-Tabelle fuer unveraenderte Rohdaten. Sie gehoert nicht zum 3NF-Kernmodell.
CREATE TABLE roh_artikel (
    roh_id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    sku             VARCHAR(20) NOT NULL,
    bezeichnung     VARCHAR(120) NOT NULL,
    kategorie_name  VARCHAR(80) NOT NULL,
    lieferant_name  VARCHAR(120) NULL,
    preis           DECIMAL(10,2) NOT NULL,
    bestand         INT UNSIGNED NOT NULL DEFAULT 0,
    importiert_am   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE kategorien (
    kategorie_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(80) NOT NULL,
    beschreibung VARCHAR(255) NULL,
    CONSTRAINT uq_kategorien_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE lieferanten (
    lieferant_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(120) NOT NULL,
    kontakt      VARCHAR(120) NULL,
    CONSTRAINT uq_lieferanten_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE kunden (
    kunde_id    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(120) NOT NULL,
    email       VARCHAR(190) NULL,
    angelegt_am TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_kunden_email UNIQUE (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE artikel (
    artikel_id    INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    kategorie_id  INT UNSIGNED NOT NULL,
    lieferant_id  INT UNSIGNED NULL,
    sku            VARCHAR(20) NOT NULL,
    bezeichnung    VARCHAR(120) NOT NULL,
    preis           DECIMAL(10,2) NOT NULL,
    bestand         INT UNSIGNED NOT NULL DEFAULT 0,
    aktiv           TINYINT(1) NOT NULL DEFAULT 1,
    angelegt_am     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_artikel_sku UNIQUE (sku),
    CONSTRAINT chk_artikel_preis CHECK (preis > 0),
    CONSTRAINT fk_artikel_kategorie
        FOREIGN KEY (kategorie_id) REFERENCES kategorien(kategorie_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_artikel_lieferant
        FOREIGN KEY (lieferant_id) REFERENCES lieferanten(lieferant_id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX idx_artikel_kategorie (kategorie_id),
    INDEX idx_artikel_lieferant (lieferant_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE verkaeufe (
    verkauf_id  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    kunde_id    INT UNSIGNED NULL,
    verkauft_am DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      ENUM('offen','bezahlt','storniert') NOT NULL DEFAULT 'offen',
    CONSTRAINT fk_verkaeufe_kunde
        FOREIGN KEY (kunde_id) REFERENCES kunden(kunde_id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX idx_verkaeufe_kunde_datum (kunde_id, verkauft_am)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Schwache Entitaet: positions_nr ist nur zusammen mit verkauf_id eindeutig.
CREATE TABLE verkaufspositionen (
    verkauf_id  INT UNSIGNED NOT NULL,
    positions_nr SMALLINT UNSIGNED NOT NULL,
    artikel_id  INT UNSIGNED NOT NULL,
    menge       SMALLINT UNSIGNED NOT NULL,
    einzelpreis DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (verkauf_id, positions_nr),
    CONSTRAINT chk_position_menge CHECK (menge > 0),
    CONSTRAINT chk_position_preis CHECK (einzelpreis > 0),
    CONSTRAINT fk_position_verkauf
        FOREIGN KEY (verkauf_id) REFERENCES verkaeufe(verkauf_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_position_artikel
        FOREIGN KEY (artikel_id) REFERENCES artikel(artikel_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_position_artikel (artikel_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE VIEW v_verkaufsuebersicht AS
SELECT
    v.verkauf_id,
    v.verkauft_am,
    v.status,
    k.name AS kunde,
    vp.positions_nr,
    a.sku,
    a.bezeichnung,
    vp.menge,
    vp.einzelpreis,
    vp.menge * vp.einzelpreis AS positionswert
FROM verkaeufe AS v
LEFT JOIN kunden AS k ON k.kunde_id = v.kunde_id
JOIN verkaufspositionen AS vp ON vp.verkauf_id = v.verkauf_id
JOIN artikel AS a ON a.artikel_id = vp.artikel_id;
