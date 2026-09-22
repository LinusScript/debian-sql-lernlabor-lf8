USE `Datenbank Lernfeld08`;

SELECT
    VERSION() AS mariadb_version,
    @@hostname AS server,
    @@port AS port,
    DATABASE() AS aktuelle_datenbank;

SHOW TABLES;

SELECT 'kunde' AS tabelle, COUNT(*) AS zeilen FROM kunde
UNION ALL SELECT 'mitarbeiter', COUNT(*) FROM mitarbeiter
UNION ALL SELECT 'hersteller', COUNT(*) FROM hersteller
UNION ALL SELECT 'artikel', COUNT(*) FROM artikel
UNION ALL SELECT 'verkauf', COUNT(*) FROM verkauf
UNION ALL SELECT 'position', COUNT(*) FROM position;

SELECT
    v.verkaufs_id,
    CONCAT(k.vorname, ' ', k.nachname) AS kunde,
    CONCAT(m.vorname, ' ', m.nachname) AS mitarbeiter,
    p.positions_nr,
    a.bezeichnung AS artikel,
    h.name AS hersteller,
    p.menge,
    p.einzelpreis,
    p.menge * p.einzelpreis AS positionsbetrag
FROM verkauf AS v
JOIN kunde AS k ON k.kunden_id = v.kunden_id
JOIN mitarbeiter AS m ON m.mitarbeiter_id = v.mitarbeiter_id
JOIN position AS p ON p.verkaufs_id = v.verkaufs_id
JOIN artikel AS a ON a.artikel_id = p.artikel_id
JOIN hersteller AS h ON h.hersteller_id = a.hersteller_id
ORDER BY v.verkaufs_id, p.positions_nr;

SELECT
    v.verkaufs_id,
    COUNT(p.positions_nr) AS anzahl_positionen,
    SUM(p.menge * p.einzelpreis) AS verkaufswert
FROM verkauf AS v
JOIN position AS p ON p.verkaufs_id = v.verkaufs_id
GROUP BY v.verkaufs_id
ORDER BY v.verkaufs_id;

SELECT
    table_name,
    constraint_name,
    referenced_table_name,
    delete_rule,
    update_rule
FROM information_schema.referential_constraints
WHERE constraint_schema = 'Datenbank Lernfeld08'
ORDER BY table_name, constraint_name;
