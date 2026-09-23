# Aufgabenpaket 5: Benutzer und Rechte verwalten

Name: ____________________

Klasse: ____________________

Lerngruppe: ____________________

Durchgeführt auf der Debian-VM `debian-vm` mit MariaDB 11.8.6.

## Ziel und Abgrenzung

Ich plane Rechte für drei Aufgabenbereiche und setze sie mit lokalen
MariaDB-Konten praktisch um. Ich kontrolliere die Konten, Rechte und internen
Speicherorte, belege erlaubte und verbotene Zugriffe und räume die
Übungsumgebung anschließend vollständig auf.

Die Aufgabenstellung verlangt direkte Konsoleneingaben. Deshalb wurden für
Aufgabenpaket 5 keine zusätzlichen SQL-Skripte erstellt. Kennwörter und
Passwort-Hashes werden in den Nachweisen redigiert.

Als Zieldatenbank verwende ich `dbverkauf_ap4`. Sie ist die getrennte und
erfolgreich geprüfte Datenbank aus Aufgabenpaket 4. Die ältere Datenbank
`Datenbank Lernfeld08` bleibt ebenfalls unverändert.

## A5.1: Rollen und Rechte planen

Die Aufgabenstellung verwendet den Begriff „Rolle“ für einen
Aufgabenbereich. Es werden keine MariaDB-Rollen mit `CREATE ROLE` benötigt.

### Rechtematrix

| Aufgabenbereich | Konto | Benötigte Rechte auf `dbverkauf_ap4.*` | Bewusst nicht vergeben | Begründung |
| --- | --- | --- | --- | --- |
| Lesen | `lf8_lesen@localhost` | `SELECT` | DML außer `SELECT`, DDL, DCL und globale Rechte | Abfragen sind erlaubt, Änderungen nicht |
| Datenpflege | `lf8_pflege@localhost` | `SELECT`, `INSERT`, `UPDATE`, `DELETE` | `CREATE`, `ALTER`, `DROP`, DCL und globale Rechte | Daten dürfen gepflegt werden, das Schema bleibt geschützt |
| Schemaentwicklung | `lf8_struktur@localhost` | `CREATE`, `ALTER`, `DROP`, `INDEX` | `SELECT`, `INSERT`, `UPDATE`, `DELETE`, DCL und globale Rechte | Tabellen dürfen entwickelt werden, Fachdaten bleiben unzugänglich |

Keines der Konten erhält `GRANT OPTION`, globale Rechte auf `*.*` oder
Zugriff auf die Systemdatenbank `mysql`. Das Administrationskonto bleibt vom
Test getrennt.

## A5.2: Lokale Benutzerkonten anlegen

Die Administrationssitzung wird als lokaler Linux-Benutzer `root` über den
Unix-Socket geöffnet. Die drei Konten werden ausdrücklich mit dem Hostteil
`localhost` angelegt.

Dokumentationsmuster ohne echtes Kennwort:

```sql
CREATE USER 'lf8_lesen'@'localhost'
    IDENTIFIED BY '[TEMPORÄRES ÜBUNGSKENNWORT]';
CREATE USER 'lf8_pflege'@'localhost'
    IDENTIFIED BY '[TEMPORÄRES ÜBUNGSKENNWORT]';
CREATE USER 'lf8_struktur'@'localhost'
    IDENTIFIED BY '[TEMPORÄRES ÜBUNGSKENNWORT]';
```

Kontenprüfung:

```sql
SELECT User, Host
FROM mysql.user
WHERE User IN ('lf8_lesen', 'lf8_pflege', 'lf8_struktur')
ORDER BY User, Host;
```

Tatsächliches Ergebnis: Die Abfrage lieferte genau drei Zeilen. Alle drei
Konten waren an `localhost` gebunden. Der bereinigte Originaldialog steht in
[`A5_admin.txt`](../nachweise/A5_admin.txt).

## A5.3: Rechte vergeben und anzeigen

Die geplanten Datenbankrechte werden getrennt von `CREATE USER` vergeben.
`FLUSH PRIVILEGES` ist nach `GRANT` nicht erforderlich.

```sql
GRANT SELECT ON dbverkauf_ap4.*
    TO 'lf8_lesen'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON dbverkauf_ap4.*
    TO 'lf8_pflege'@'localhost';

GRANT CREATE, ALTER, DROP, INDEX ON dbverkauf_ap4.*
    TO 'lf8_struktur'@'localhost';
```

Kontrolle als Administrator:

```sql
SHOW GRANTS FOR 'lf8_lesen'@'localhost';
SHOW GRANTS FOR 'lf8_pflege'@'localhost';
SHOW GRANTS FOR 'lf8_struktur'@'localhost';
```

Die tatsächlichen Ausgaben passten exakt zur Rechtematrix. Ein Eintrag
`USAGE ON *.*` bedeutet nicht, dass das Konto globale Fachrechte besitzt. Er
beschreibt die Existenz des Kontos ohne zusätzliche globale Privilegien.

## A5.4: Berechtigungen praktisch testen

Jede Testsitzung beginnt mit diesen Kontrollen:

```sql
tee /root/lf8-ap5/raw/A5_4_KONTONAME.txt
SELECT CURRENT_USER();
SHOW GRANTS;
USE dbverkauf_ap4;
```

### Testmatrix

| Konto | Test | Erwartung | Begründung |
| --- | --- | --- | --- |
| `lf8_lesen` | `SELECT ... FROM artikel` | erlaubt | `SELECT` wurde vergeben |
| `lf8_lesen` | `SELECT COUNT(*) ...` | erlaubt | Aggregation benötigt nur `SELECT` |
| `lf8_lesen` | `UPDATE artikel ...` | abgelehnt | `UPDATE` fehlt |
| `lf8_lesen` | `INSERT INTO artikel ...` | abgelehnt | `INSERT` fehlt |
| `lf8_pflege` | `SELECT ... FROM artikel` | erlaubt | `SELECT` wurde vergeben |
| `lf8_pflege` | Testartikel einfügen, ändern und löschen | erlaubt | alle vier DML-Rechte wurden vergeben |
| `lf8_pflege` | `CREATE TABLE ...` | abgelehnt | `CREATE` fehlt |
| `lf8_pflege` | `ALTER TABLE artikel ...` | abgelehnt | `ALTER` fehlt |
| `lf8_struktur` | Testtabelle erstellen | erlaubt | `CREATE` wurde vergeben |
| `lf8_struktur` | Testtabelle ändern und entfernen | erlaubt | `ALTER` und `DROP` wurden vergeben |
| `lf8_struktur` | `SELECT ... FROM artikel` | abgelehnt | `SELECT` fehlt bewusst |
| `lf8_struktur` | `INSERT INTO artikel ...` | abgelehnt | `INSERT` fehlt bewusst |

Erwartete Ablehnungen sind erfolgreiche Nachweise der Rechtebegrenzung. Die
Fehlermeldung muss das betroffene Konto, die Operation oder das fehlende Recht
erkennen lassen.

### Tatsächliches Testergebnis

Alle geplanten Tests wurden am 23. September 2026 direkt in getrennten
MariaDB-Sitzungen durchgeführt:

- `lf8_lesen`: zwei SELECT-Abfragen erfolgreich; UPDATE und INSERT jeweils
  mit `ERROR 1142` abgewiesen.
- `lf8_pflege`: SELECT, INSERT, UPDATE und DELETE erfolgreich; CREATE und
  ALTER jeweils mit `ERROR 1142` abgewiesen. Der Testartikel wurde wieder
  gelöscht.
- `lf8_struktur`: CREATE TABLE, ALTER TABLE, CREATE INDEX und DROP TABLE
  erfolgreich; SELECT und INSERT jeweils mit `ERROR 1142` abgewiesen. Die
  Testtabelle wurde wieder gelöscht.

Damit sind für jeden Aufgabenbereich mindestens zwei erlaubte und zwei
verbotene Befehle praktisch belegt. Die Serverantworten stehen in
[`A5_4_lf8_lesen.txt`](../nachweise/A5_4_lf8_lesen.txt),
[`A5_4_lf8_pflege.txt`](../nachweise/A5_4_lf8_pflege.txt) und
[`A5_4_lf8_struktur.txt`](../nachweise/A5_4_lf8_struktur.txt).

## A5.5: Speicherorte der Rechte untersuchen

### Anzeige und Speicherung

| Objekt/Befehl | Bedeutung | Verwendung |
| --- | --- | --- |
| `SHOW GRANTS` | wirksame Rechte des angemeldeten Kontos | bevorzugte Kontrolle in der Kontositzung |
| `SHOW GRANTS FOR` | wirksame Rechte eines benannten Kontos | Kontrolle durch den Administrator |
| `SHOW CREATE USER` | Kontodefinition und Authentifizierungsverfahren | Kennworthash im Nachweis redigieren |
| `mysql.global_priv` | globale Kontodaten in MariaDB ab 10.4 | nur lesend und nur ausgewählte Felder untersuchen |
| `mysql.user` | Kompatibilitätsansicht für Konten und globale Rechte | Benutzer und Host kontrollieren |
| `mysql.db` | datenbankbezogene Rechte | mit `SHOW GRANTS FOR` abgleichen |

Sichere Abfragen zeigen nur notwendige Felder. Das JSON-Feld `Priv` aus
`mysql.global_priv` wird nicht vollständig ausgegeben, weil es einen
Kennwort-Hash enthalten kann.

```sql
SELECT User, Host,
       JSON_VALUE(Priv, '$.access') AS global_access,
       JSON_VALUE(Priv, '$.plugin') AS plugin
FROM mysql.global_priv
WHERE User IN ('lf8_lesen', 'lf8_pflege', 'lf8_struktur');

SELECT Host, Db, User,
       Select_priv, Insert_priv, Update_priv, Delete_priv,
       Create_priv, Drop_priv, Alter_priv, Index_priv,
       Grant_priv
FROM mysql.db
WHERE Db = 'dbverkauf_ap4'
  AND User IN ('lf8_lesen', 'lf8_pflege', 'lf8_struktur')
ORDER BY User;
```

Direkte Änderungen an `mysql.user`, `mysql.db` oder `mysql.global_priv` sind
ungeeignet, weil sie interne Strukturen umgehen, inkonsistente Zustände
erzeugen können und zwischen Produkten oder Versionen unterschiedlich
aufgebaut sind. Für Änderungen werden ausschließlich `CREATE USER`, `ALTER
USER`, `GRANT`, `REVOKE` und `DROP USER` verwendet.

### Tatsächliche Beobachtung auf MariaDB 11.8.6

- `mysql.global_priv` meldete für alle drei Konten `global_access = 0` und
  das Authentifizierungs-Plugin `mysql_native_password`.
- Die Kompatibilitätsansicht `mysql.user` zeigte bei allen untersuchten
  globalen Rechtefeldern `N`.
- Erst `mysql.db` zeigte die datenbankbezogenen Rechte passend zur
  Rechtematrix.
- `SHOW CREATE USER` enthielt einen Passwort-Hash; er wurde deshalb vor der
  Aufnahme in Git redigiert.

Diese Ergebnisse sind im bereinigten
[`A5_admin.txt`](../nachweise/A5_admin.txt) nachvollziehbar.

## A5.6: Recht entziehen und Umgebung aufräumen

Dem Datenpflegekonto wird beispielhaft `DELETE` entzogen:

```sql
REVOKE DELETE ON dbverkauf_ap4.*
FROM 'lf8_pflege'@'localhost';

SHOW GRANTS FOR 'lf8_pflege'@'localhost';
```

Anschließend wird eine neue Sitzung als `lf8_pflege@localhost` geöffnet.
`SELECT CURRENT_USER()` bestätigt das Konto. Ein DELETE auf einen eigens
angelegten Testdatensatz muss nun abgewiesen werden. Der Administrator entfernt
den Testdatensatz danach kontrolliert.

Zum Abschluss werden nur die drei Übungskonten entfernt:

```sql
DROP USER 'lf8_lesen'@'localhost';
DROP USER 'lf8_pflege'@'localhost';
DROP USER 'lf8_struktur'@'localhost';
```

Die abschließende Kontenabfrage muss leer bleiben. `dbverkauf_ap4`, ihre
Tabellen, ihre Fachdaten und das Administrationskonto bleiben erhalten.

### Tatsächliches Abschlussresultat

Nach `REVOKE` enthielt `SHOW GRANTS` für `lf8_pflege@localhost` nur noch
`SELECT`, `INSERT` und `UPDATE`. Der erneute DELETE-Versuch wurde mit
`ERROR 1142` abgewiesen, der Testdatensatz blieb also bestehen. Danach hat
der Administrator den Testdatensatz und die drei Übungskonten entfernt.

Die Abschlusskontrolle ergab:

- keine Zeile mehr für die drei Konten,
- Datenbank `dbverkauf_ap4` weiterhin vorhanden,
- weiterhin sechs Tabellen,
- wieder genau vier ursprüngliche Artikel,
- keine temporäre Tabelle mit dem Präfix `lf8_`.

Nachweise:
[`A5_6_admin.txt`](../nachweise/A5_6_admin.txt),
[`A5_6_revoke_test.txt`](../nachweise/A5_6_revoke_test.txt) und
[`A5_6_cleanup.txt`](../nachweise/A5_6_cleanup.txt).

## Nachweise und Datenschutz

Die vollständigen Rohprotokolle lagen nur temporär im root-geschützten
Serverordner `/root/lf8-ap5/raw/`. Für Git wurden ausschließlich bereinigte
Auszüge ohne Kennwort und Kennworthash in `../nachweise/` gespeichert. Die
Rohprotokolle wurden nach erfolgreicher Bereinigung vom Server entfernt.

Jeder Nachweis enthält:

1. Konto und erwartetes Ergebnis.
2. ausgeführten Befehl.
3. tatsächliche Serverantwort.
4. fachliche Erklärung.

## Bezug zum Bewertungsbogen

Die Lösung belegt insbesondere:

- Rechtebedarf, `Benutzer@Host` und Systemobjekte für Rechte,
- drei Aufgabenbereiche mit minimalen Rechten,
- `CREATE USER`, `GRANT`, `REVOKE` und `DROP USER`,
- `SHOW GRANTS`, `SHOW CREATE USER` und Systemabfragen,
- je Aufgabenbereich mindestens zwei erlaubte und zwei verbotene Tests,
- einen nachvollziehbaren Lösungsweg mit kopierbaren SQL-Ausgaben.

## Herausforderungen und Lösungen

### Datenbankrechte erscheinen nicht als globale Rechte

In `mysql.user` standen die untersuchten globalen Rechtefelder auf `N`.
Das war kein Fehler: Die Rechte wurden bewusst auf `dbverkauf_ap4.*`
begrenzt und waren deshalb in `mysql.db` sichtbar. Der Abgleich mit
`SHOW GRANTS FOR` machte die Rechteebene eindeutig.

### Ein Fehler kann ein erfolgreicher Test sein

`ERROR 1142` trat bei allen bewusst verbotenen Befehlen auf. Entscheidend
war, Konto, Operation und Objekt in der Meldung zu prüfen. Dadurch ließ sich
eine korrekte Rechtebegrenzung von einem unbeabsichtigten SQL-Fehler
unterscheiden.

### Nachweise dürfen keine Geheimnisse enthalten

MariaDB gibt bei `SHOW GRANTS` und `SHOW CREATE USER` einen Kennworthash aus.
Darum wurden Rohprotokolle geschützt zwischengespeichert, Kennwort und Hash
vor dem Commit redigiert und die sensiblen Rohdateien anschließend entfernt.

## Abgabecheck

- [x] Rechtematrix mit Begründung
- [x] drei Konten mit `Benutzer@localhost`
- [x] `CREATE USER`, `GRANT`, `REVOKE` und `DROP USER`
- [x] `SHOW GRANTS`, `SHOW CREATE USER` und Systemobjekte erklärt
- [x] je Aufgabenbereich mindestens zwei erlaubte und zwei verbotene Tests
- [x] bereinigte Originalausgaben verlinkt
- [x] temporäre Konten, Testdaten und Testtabelle entfernt
- [x] Projektdatenbank und Administrationskonto erhalten
- [ ] eigene Reflexion in persönlichen Worten ergänzen
- [ ] zentrale Entscheidungen ohne Unterlagen im Fachgespräch erklären

## Eigene Reflexion

Diese Fragen vor der Abgabe in eigenen Worten beantworten:

1. Welche Rechteabgrenzung kann ich besonders gut begründen?
2. Welche erwartete Ablehnung war für mich am lehrreichsten?
3. Worin unterscheiden sich `SHOW GRANTS`, `mysql.global_priv` und
   `mysql.db`?
4. Warum würde ich Grant-Tabellen niemals direkt bearbeiten?
5. Welche Arbeitsweise aus dieser Aufgabe verwende ich zukünftig erneut?
6. Welchen konkreten nächsten Lernschritt leite ich daraus ab?

Die persönliche Reflexion wird nicht vorformuliert. Sie muss im Fachgespräch
mit einem eigenen Beispiel erklärt werden können.
