# Normalisierung des Verkaufsmodells

## Rohrelation

`ROHVERKAUF(BelegNr, Datum, KundenNr, KundenName, KundenEmail, ArtikelNr, ArtikelName, Kategorie, Lieferant, Menge, Einzelpreis)`

Ein Verkaufsbeleg kann mehrere Artikel enthalten. Der fachliche Schlüssel der Rohrelation ist daher `(BelegNr, ArtikelNr)`.

## Funktionale Abhängigkeiten

- `BelegNr -> Datum, KundenNr`
- `KundenNr -> KundenName, KundenEmail`
- `ArtikelNr -> ArtikelName, Kategorie, Lieferant, Einzelpreis`
- `(BelegNr, ArtikelNr) -> Menge`

## Anomalien der Rohrelation

- Einfügeanomalie: Ein neuer Artikel kann ohne Verkauf nicht vollständig erfasst werden.
- Änderungsanomalie: Eine geänderte Kunden-E-Mail müsste in mehreren Verkaufszeilen angepasst werden.
- Löschanomalie: Beim Löschen des letzten Verkaufs eines Artikels gingen auch dessen Stammdaten verloren.

## Erste Normalform

Alle Werte sind atomar. Wiederholungsgruppen werden als einzelne Verkaufspositionen gespeichert. Der zusammengesetzte Schlüssel lautet `(BelegNr, ArtikelNr)`.

## Zweite Normalform

Attribute, die nur von einem Teil des zusammengesetzten Schlüssels abhängen, werden getrennt:

- `VERKAUF(BelegNr, Datum, KundenNr)`
- `ARTIKEL(ArtikelNr, ArtikelName, Kategorie, Lieferant, Einzelpreis)`
- `VERKAUFSPOSITION(BelegNr, ArtikelNr, Menge)`

## Dritte Normalform

Transitive Abhängigkeiten werden entfernt:

- Kundendaten wandern nach `KUNDEN`.
- Kategorien wandern nach `KATEGORIEN`.
- Lieferanten wandern nach `LIEFERANTEN`.
- `ARTIKEL` speichert nur deren Fremdschlüssel.

Das resultierende Schema liegt in `sql/01_schema.sql`.

## Annahmen

- Eine SKU identifiziert einen Artikel eindeutig.
- Eine Kunden-E-Mail ist eindeutig, darf aber für Testzwecke fehlen.
- Eine Verkaufsposition wird innerhalb eines Verkaufs durch `positions_nr` identifiziert.
- Der tatsächlich berechnete Verkaufspreis wird in der Position gespeichert, damit spätere Preisänderungen alte Belege nicht verändern.
