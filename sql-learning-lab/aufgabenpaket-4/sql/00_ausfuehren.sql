-- Technischer Ablauf fuer die nachweisbare Serverausfuehrung.
-- Interaktiver Start, damit der Clientbefehl tee aktiv ist:
--   mariadb --force
--   source /root/lf8-ap4/sql/00_ausfuehren.sql

tee /root/lf8-ap4/logs/A4_1_3_struktur.txt
source /root/lf8-ap4/sql/01_struktur.sql
USE dbverkauf_ap4;
SHOW TABLES;
DESCRIBE artikel;
SHOW CREATE TABLE kategorie;
SHOW CREATE TABLE lieferant;
SHOW CREATE TABLE kunde;
SHOW CREATE TABLE artikel;
SHOW CREATE TABLE verkauf;
SHOW CREATE TABLE position;
notee

tee /root/lf8-ap4/logs/A4_1_4_integritaet.txt
source /root/lf8-ap4/sql/02_integritaet.sql
SELECT
    table_name,
    constraint_name,
    referenced_table_name,
    update_rule,
    delete_rule
FROM information_schema.referential_constraints
WHERE constraint_schema = 'dbverkauf_ap4'
ORDER BY table_name, constraint_name;
notee

tee /root/lf8-ap4/logs/A4_2_1_testdaten.txt
source /root/lf8-ap4/sql/03_testdaten.sql
SELECT 'kategorie' AS tabelle, COUNT(*) AS zeilen FROM kategorie
UNION ALL SELECT 'lieferant', COUNT(*) FROM lieferant
UNION ALL SELECT 'kunde', COUNT(*) FROM kunde
UNION ALL SELECT 'artikel', COUNT(*) FROM artikel
UNION ALL SELECT 'verkauf', COUNT(*) FROM verkauf
UNION ALL SELECT 'position', COUNT(*) FROM position;
notee

source /root/lf8-ap4/sql/04_select.sql
source /root/lf8-ap4/sql/05_aendern_loeschen.sql
source /root/lf8-ap4/sql/07_integritaetstests.sql
