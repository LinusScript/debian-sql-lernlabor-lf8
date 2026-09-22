-- Dieses Skript als MariaDB-root ausfuehren: sudo mariadb < 06_rollen_und_rechte.sql

DROP USER IF EXISTS 'sql_leser'@'localhost';
DROP USER IF EXISTS 'sql_pflege'@'localhost';
DROP USER IF EXISTS 'sql_entwicklung'@'localhost';

CREATE USER 'sql_leser'@'localhost' IDENTIFIED BY 'Lesen123!';
CREATE USER 'sql_pflege'@'localhost' IDENTIFIED BY 'Pflege123!';
CREATE USER 'sql_entwicklung'@'localhost' IDENTIFIED BY 'Schema123!';

GRANT SELECT ON schule.* TO 'sql_leser'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON schule.* TO 'sql_pflege'@'localhost';
GRANT ALL PRIVILEGES ON schule.* TO 'sql_entwicklung'@'localhost';

SHOW CREATE USER 'sql_leser'@'localhost';
SHOW CREATE USER 'sql_pflege'@'localhost';
SHOW CREATE USER 'sql_entwicklung'@'localhost';
SHOW GRANTS FOR 'sql_leser'@'localhost';
SHOW GRANTS FOR 'sql_pflege'@'localhost';
SHOW GRANTS FOR 'sql_entwicklung'@'localhost';

-- REVOKE demonstrieren und den Lernzustand anschliessend wiederherstellen.
REVOKE DELETE ON schule.* FROM 'sql_pflege'@'localhost';
SHOW GRANTS FOR 'sql_pflege'@'localhost';
GRANT DELETE ON schule.* TO 'sql_pflege'@'localhost';

-- CREATE USER und DROP USER ohne direkte Aenderung von mysql.user.
DROP USER IF EXISTS 'sql_temp'@'localhost';
CREATE USER 'sql_temp'@'localhost' IDENTIFIED BY 'Temp123!';
DROP USER 'sql_temp'@'localhost';

-- Tests pro Rolle, jeweils nach Anmeldung einzeln ausfuehren:
-- sql_leser erlaubt: SELECT, SHOW TABLES
-- sql_leser verboten: INSERT, CREATE TABLE
-- sql_pflege erlaubt: SELECT, INSERT/UPDATE/DELETE
-- sql_pflege verboten: CREATE TABLE, ALTER TABLE
-- sql_entwicklung erlaubt: CREATE/ALTER TABLE, SELECT/INSERT/UPDATE/DELETE
-- sql_entwicklung verboten: CREATE USER, globale GRANT-Anweisungen
