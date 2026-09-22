USE `Datenbank Lernfeld08`;

START TRANSACTION;

INSERT INTO kunde
    (kunden_id, nachname, vorname, strasse, plz, ort, land, geburtsdatum)
VALUES
    (1, 'Blotzek', 'Ulrich', 'Großkopf 4', '59823', 'Arnsberg', 'Deutschland', '1960-10-05'),
    (2, 'Schatter', 'Peter', 'Försterstrasse 56', '89176', 'Augsburg', 'Deutschland', '1980-01-01'),
    (3, 'Wojack', 'Albert', 'Westendstrasse 92', '12234', 'Berlin', 'Deutschland', '1955-06-15'),
    (4, 'Virtanen', 'Veera', 'Oyi Keilasatama 21', '2150', 'Espoo', 'Finnland', '1992-12-30'),
    (5, 'Hämäläinen', 'Ahvo', 'Tapulikuja 56', '30100', 'Forssa', 'Finnland', '1977-04-23'),
    (6, 'Huisman', 'Fenna', 'Spoordreef 87', '1315', 'Almere', 'Niederlande', '1971-08-17'),
    (7, 'Prins', 'Lieke', 'Noordgeest 21', '4600', 'Bergen op Zoom', 'Niederlande', '1987-05-08'),
    (8, 'David', 'Paula', 'Murielstrasse 47', '9020', 'Klagenfurt', 'Österreich', '1970-01-21'),
    (9, 'Hardiff', 'Joseph', 'Bahnhofstrasse 139', '9020', 'Klagenfurt', 'Österreich', '1962-08-09');

INSERT INTO mitarbeiter (mitarbeiter_id, nachname, vorname, land) VALUES
    (1, 'Kramer', 'Lars', 'Deutschland'),
    (2, 'Hellberg', 'Sabine', 'Deutschland'),
    (3, 'Sommer', 'Alwin', 'Finnland'),
    (4, 'Kaufhold', 'Sabine', 'Niederlande'),
    (5, 'Michel', 'Peter', 'Niederlande'),
    (6, 'Pranzner', 'Alois', 'Österreich'),
    (7, 'Lesser', 'Martin', 'Österreich');

INSERT INTO hersteller (hersteller_id, name, land) VALUES
    (1, 'Logitech', 'Schweiz'),
    (2, 'Hewlett Packard', 'USA'),
    (3, 'Sony', 'Japan'),
    (4, 'Maxtor', 'USA'),
    (5, 'Medion', 'Deutschland');

INSERT INTO artikel (artikel_id, hersteller_id, bezeichnung) VALUES
    (1, 1, 'Tastatur'),
    (2, 1, 'Maus'),
    (3, 2, 'Drucker'),
    (4, 3, 'Monitor'),
    (5, 4, 'Festplatte'),
    (6, 5, 'Notebook');

INSERT INTO verkauf (verkaufs_id, kunden_id, mitarbeiter_id) VALUES
    (1, 1, 1),
    (2, 2, 2),
    (3, 3, 1),
    (4, 4, 3),
    (5, 5, 3),
    (6, 6, 4),
    (7, 7, 5),
    (8, 8, 6),
    (9, 9, 7);

INSERT INTO position
    (verkaufs_id, positions_nr, artikel_id, menge, einzelpreis)
VALUES
    (1, 1, 1, 1,   20.00),
    (2, 1, 2, 3,   10.00),
    (3, 1, 3, 1,  300.00),
    (4, 1, 2, 2,   10.00),
    (5, 1, 4, 2,  500.00),
    (6, 1, 5, 2,  400.00),
    (6, 2, 1, 1,   20.00),
    (7, 1, 6, 1, 2500.00),
    (8, 1, 4, 5,  500.00),
    (9, 1, 2, 2,   10.00),
    (9, 2, 1, 2,   20.00);

COMMIT;
