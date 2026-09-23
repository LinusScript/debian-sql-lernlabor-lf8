# Bereinigte Konsolennachweise

Diese Dateien stammen aus den mit `tee` protokollierten, interaktiven
MariaDB-Sitzungen vom 23. September 2026. Sie wurden nicht als SQL-Skripte
ausgeführt. Das temporäre Kennwort und alle von MariaDB ausgegebenen
Passwort-Hashes wurden vor dem Commit durch eindeutige Platzhalter ersetzt.

| Datei | Inhalt |
| --- | --- |
| `A5_admin.txt` | Konten anlegen, Rechte vergeben, GRANTs und Systemobjekte prüfen |
| `A5_4_lf8_lesen.txt` | zwei erlaubte und zwei verbotene Befehle des Lesekontos |
| `A5_4_lf8_pflege.txt` | erlaubte Datenpflege sowie verbotene Schemaänderungen |
| `A5_4_lf8_struktur.txt` | erlaubte Schemaarbeit sowie verbotener Fachdatenzugriff |
| `A5_6_admin.txt` | DELETE entziehen und neue Rechte kontrollieren |
| `A5_6_revoke_test.txt` | praktischer Negativtest nach `REVOKE` |
| `A5_6_cleanup.txt` | Testdaten und Konten entfernen, Endzustand prüfen |

Die Fehlermeldungen `ERROR 1142` sind beabsichtigte Testergebnisse. Sie
belegen, dass nicht vergebene oder entzogene Rechte tatsächlich blockiert
werden.
