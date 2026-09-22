tee /root/lf8-lernfeld08/logs/ap3-funktionspruefung.txt

SELECT VERSION() AS mariadb_version;
SELECT @@hostname AS server, @@port AS port;
SHOW DATABASES;

DROP DATABASE IF EXISTS db_probe;
CREATE DATABASE db_probe;
SHOW DATABASES LIKE 'db_probe';
DROP DATABASE db_probe;
SHOW DATABASES LIKE 'db_probe';

notee
