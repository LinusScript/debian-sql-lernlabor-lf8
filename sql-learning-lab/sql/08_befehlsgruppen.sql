-- DDL: Struktur definieren
CREATE TABLE IF NOT EXISTS ddl_demo (id INT PRIMARY KEY, hinweis VARCHAR(100));
ALTER TABLE ddl_demo ADD COLUMN erstellt_am TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
DROP TABLE ddl_demo;

-- DML: Daten einfuegen, aendern und loeschen
INSERT INTO kunden (name, email) VALUES ('DML Test', 'dml@example.test');
UPDATE kunden SET name = 'DML Test geändert' WHERE email = 'dml@example.test';
DELETE FROM kunden WHERE email = 'dml@example.test';

-- DQL: Daten abfragen
SELECT sku, bezeichnung, preis FROM artikel ORDER BY preis DESC;

-- DCL: Konten und Rechte verwalten. Nur mit ausreichenden Adminrechten ausfuehren.
-- CREATE USER 'dcl_demo'@'localhost' IDENTIFIED BY 'Demo123!';
-- GRANT SELECT ON schule.* TO 'dcl_demo'@'localhost';
-- REVOKE SELECT ON schule.* FROM 'dcl_demo'@'localhost';
-- DROP USER 'dcl_demo'@'localhost';

-- TCL: Transaktion steuern
START TRANSACTION;
UPDATE artikel SET bestand = bestand + 1 WHERE sku = 'SKU-1001';
ROLLBACK;
