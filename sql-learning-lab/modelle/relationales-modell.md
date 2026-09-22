# Relationales Modell

```mermaid
erDiagram
    KUNDEN o|--o{ VERKAEUFE : bestellt
    VERKAEUFE ||--|{ VERKAUFSPOSITIONEN : enthaelt
    ARTIKEL ||--o{ VERKAUFSPOSITIONEN : wird_verkauft
    KATEGORIEN ||--o{ ARTIKEL : gruppiert
    LIEFERANTEN o|--o{ ARTIKEL : liefert

    KUNDEN {
        int kunde_id PK
        varchar name
        varchar email UK
    }
    VERKAEUFE {
        int verkauf_id PK
        int kunde_id FK
        datetime verkauft_am
        varchar status
    }
    VERKAUFSPOSITIONEN {
        int verkauf_id PK,FK
        smallint positions_nr PK
        int artikel_id FK
        int menge
        decimal einzelpreis
    }
    ARTIKEL {
        int artikel_id PK
        int kategorie_id FK
        int lieferant_id FK
        varchar sku UK
        varchar bezeichnung
        decimal preis
        int bestand
    }
    KATEGORIEN {
        int kategorie_id PK
        varchar name UK
    }
    LIEFERANTEN {
        int lieferant_id PK
        varchar name UK
    }
```

## Referenzielle Aktionen

- Kategorie zu Artikel: `RESTRICT`. Eine verwendete Kategorie darf nicht gelöscht werden.
- Lieferant zu Artikel: `SET NULL`. Artikel bleiben erhalten, wenn ein Lieferant entfernt wird.
- Verkauf zu Verkaufsposition: `CASCADE`. Positionen gehören vollständig zu ihrem Verkauf.
- Artikel zu Verkaufsposition: `RESTRICT`. Verkaufshistorie darf nicht durch Artikellöschung beschädigt werden.
