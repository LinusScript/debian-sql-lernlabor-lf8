USE schule;

-- 1. Gezielte Auswahl und Sortierung
SELECT sku, bezeichnung, preis
FROM artikel
WHERE preis >= 25.00
ORDER BY preis DESC, bezeichnung ASC;

-- 2. JOIN zwischen Artikel und Kategorie
SELECT a.sku, a.bezeichnung, k.name AS kategorie
FROM artikel AS a
JOIN kategorien AS k ON k.kategorie_id = a.kategorie_id
ORDER BY k.name, a.bezeichnung;

-- 3. Anzahl der Artikel je Kategorie mit Alias
SELECT k.name AS kategorie, COUNT(a.artikel_id) AS anzahl_artikel
FROM kategorien AS k
LEFT JOIN artikel AS a ON a.kategorie_id = k.kategorie_id
GROUP BY k.kategorie_id, k.name
ORDER BY anzahl_artikel DESC, k.name;

-- 4. Durchschnittspreis mit Alias
SELECT ROUND(AVG(preis), 2) AS durchschnittspreis_euro
FROM artikel
WHERE aktiv = 1;

-- 5. Gesamtwert je Verkauf
SELECT
    v.verkauf_id,
    k.name AS kunde,
    ROUND(SUM(vp.menge * vp.einzelpreis), 2) AS verkaufswert_euro
FROM verkaeufe AS v
LEFT JOIN kunden AS k ON k.kunde_id = v.kunde_id
JOIN verkaufspositionen AS vp ON vp.verkauf_id = v.verkauf_id
GROUP BY v.verkauf_id, k.name
ORDER BY v.verkauf_id;

-- 6. Artikel mit verkaufter Menge, auch wenn noch nichts verkauft wurde
SELECT
    a.sku,
    a.bezeichnung,
    COALESCE(SUM(vp.menge), 0) AS verkaufte_menge
FROM artikel AS a
LEFT JOIN verkaufspositionen AS vp ON vp.artikel_id = a.artikel_id
GROUP BY a.artikel_id, a.sku, a.bezeichnung
ORDER BY verkaufte_menge DESC, a.sku;
