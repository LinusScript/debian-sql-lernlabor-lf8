-- A4.2.2: Sechs eigene Fragen direkt mit SELECT beantworten.

tee /root/lf8-ap4/logs/A4_2_2_select.txt

USE dbverkauf_ap4;

-- Frage 1: Welche vollstaendigen Datensaetze sind in artikel gespeichert?
SELECT *
FROM artikel
ORDER BY artikel_id;

-- Frage 2: Wie lauten Artikelnummer, Bezeichnung und Preis aller Artikel?
SELECT artikel_id, bezeichnung, preis
FROM artikel
ORDER BY artikel_id;

-- Frage 3: Welche Artikel kosten mindestens 25 Euro (aufsteigend)?
SELECT artikel_id, bezeichnung, preis
FROM artikel
WHERE preis >= 25.00
ORDER BY preis ASC;

-- Frage 4: Welche Bezeichnungen beginnen mit USB (absteigend)?
SELECT artikel_id, bezeichnung
FROM artikel
WHERE bezeichnung LIKE 'USB%'
ORDER BY bezeichnung DESC;

-- Frage 5: Wie viele Testartikel wurden gespeichert?
SELECT COUNT(*) AS anzahl_artikel
FROM artikel;

-- Frage 6: Wie hoch ist der durchschnittliche Artikelpreis?
SELECT ROUND(AVG(preis), 2) AS durchschnittspreis_euro
FROM artikel;

notee
