# Präsentationsleitfaden

## Möglicher Aufbau in acht Minuten

1. Ziel und Architektur des Lernservers
2. Ausgangsproblem der unnormalisierten Daten
3. Normalisierung bis zur 3NF
4. Chen-Modell und relationales Schema
5. Umsetzung in MariaDB
6. Abfragen, sichere Änderungen und Integrität
7. Rollen und Rechte
8. Fehler, Lernergebnis und nächster Schritt

## Kurzer roter Faden

„Ich habe aus unstrukturierten Verkaufsdaten ein relationales Modell
entwickelt. Zuerst habe ich funktionale Abhängigkeiten und Anomalien untersucht
und die Daten bis zur dritten Normalform zerlegt. Danach habe ich ein
Chen-Modell und daraus das relationale MariaDB-Schema abgeleitet. Mit
Testdaten, Abfragen, Transaktionen und Integritätstests habe ich die Umsetzung
geprüft. Drei Rollen zeigen das Prinzip der kleinsten Rechte. Terminal- und
Shell-Logs machen meinen Lösungsweg nachvollziehbar.“

## Typische Rückfragen mit Kernantworten

### Warum ist `verkaufspositionen` eine eigene Tabelle?

Ein Verkauf kann mehrere Artikel enthalten und ein Artikel kann in mehreren
Verkäufen vorkommen. Die n:m-Beziehung wird durch die Detailtabelle aufgelöst.
Sie speichert zusätzlich Menge und tatsächlich verwendeten Einzelpreis.

### Warum wird `einzelpreis` in der Position gespeichert?

Der Verkaufspreis eines abgeschlossenen Vorgangs soll unverändert bleiben,
auch wenn sich der aktuelle Artikelpreis später ändert.

### Warum `DECIMAL` statt `FLOAT` für Geld?

`DECIMAL` speichert Dezimalwerte mit festgelegter Genauigkeit. Binäre
Gleitkommazahlen können Rundungsabweichungen erzeugen.

### Was unterscheidet Primär- und Fremdschlüssel?

Der Primärschlüssel identifiziert eine Zeile innerhalb ihrer Tabelle eindeutig.
Ein Fremdschlüssel verweist auf einen Schlüssel einer anderen Tabelle und
sichert Beziehungen ab.

### Wann verwendet man RESTRICT, CASCADE oder SET NULL?

- `RESTRICT`: Löschen verhindern, wenn abhängige fachliche Daten bestehen.
- `CASCADE`: vollständig abhängige Detaildaten gemeinsam löschen.
- `SET NULL`: abhängige Zeile behalten, aber optionale Zuordnung entfernen.

### Was ist eine schwache Entität?

Sie besitzt keinen vollständigen unabhängigen Schlüssel. Eine
`verkaufsposition` wird erst zusammen aus `verkauf_id` und `positions_nr`
eindeutig. `positions_nr` ist der partielle Schlüssel.

### Was ist der Unterschied zwischen DDL, DML, DQL, DCL und TCL?

- DDL definiert Strukturen: `CREATE`, `ALTER`, `DROP`.
- DML verändert Daten: `INSERT`, `UPDATE`, `DELETE`.
- DQL fragt Daten ab: `SELECT`.
- DCL verwaltet Rechte: `GRANT`, `REVOKE`.
- TCL steuert Transaktionen: `START TRANSACTION`, `COMMIT`, `ROLLBACK`.

### Warum vor UPDATE oder DELETE zuerst SELECT?

Der identische `WHERE`-Filter zeigt vor der Änderung die betroffenen Zeilen.
So werden zu breite oder falsche Änderungen früh erkannt. Eine Transaktion
ermöglicht zusätzlich `ROLLBACK`.

### Warum Benutzer als `Benutzer@Host` betrachten?

MariaDB unterscheidet nicht nur den Namen, sondern auch den erlaubten
Verbindungsursprung. `'sqlstudent'@'localhost'` ist ein anderes Konto als
`'sqlstudent'@'%'`.

### Warum nicht direkt `mysql.user` ändern?

Die Systemtabellen sind interne DBMS-Strukturen. Unterstützte Befehle wie
`CREATE USER`, `ALTER USER`, `GRANT` und `REVOKE` halten Metadaten und
Berechtigungslogik konsistent.

### Was beweist ein Log?

Ein Log beweist den ausgeführten Befehl und seine Ausgabe. Das Verständnis wird
erst durch die eigene Erklärung von Ziel, Ursache und Ergebnis sichtbar.

## Live-Demo mit geringem Risiko

```sql
USE schule;
SHOW TABLES;
SELECT k.name AS kategorie, COUNT(a.artikel_id) AS anzahl_artikel
FROM kategorien AS k
LEFT JOIN artikel AS a ON a.kategorie_id = k.kategorie_id
GROUP BY k.kategorie_id, k.name
ORDER BY anzahl_artikel DESC;
```

Für eine Änderung eine Transaktion mit anschließendem `ROLLBACK` verwenden.
Keine ungesicherte Löschoperation während der Präsentation durchführen.

## Vor der Präsentation

- VM starten und IP-Adresse prüfen.
- `check-lab.sh` ausführen.
- Datenbank und Testdaten kontrollieren.
- Browserlinks in separaten Tabs öffnen.
- Terminalschrift vergrößern.
- ein Backup erstellen.
- eine Offline-Variante mit Screenshots oder gespeicherten Ausgaben bereithalten.
- drei eigene Schwierigkeiten und Entscheidungen frei erklären können.
