-- Die Lernkonten wurden bereits im bisherigen SQL-Lernlabor angelegt.
-- Dieses Skript erweitert nur ihre Rechte auf die neue Datenbank.

GRANT ALL PRIVILEGES ON `Datenbank Lernfeld08`.*
    TO 'sqlstudent'@'localhost';

GRANT SELECT ON `Datenbank Lernfeld08`.*
    TO 'sql_leser'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON `Datenbank Lernfeld08`.*
    TO 'sql_pflege'@'localhost';

GRANT ALL PRIVILEGES ON `Datenbank Lernfeld08`.*
    TO 'sql_entwicklung'@'localhost';

SHOW GRANTS FOR 'sqlstudent'@'localhost';
SHOW GRANTS FOR 'sql_leser'@'localhost';
SHOW GRANTS FOR 'sql_pflege'@'localhost';
SHOW GRANTS FOR 'sql_entwicklung'@'localhost';
