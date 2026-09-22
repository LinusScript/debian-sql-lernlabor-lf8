# Sicherheit im Lernlabor

Dieses Repository beschreibt eine lokale, isolierte Schulungs-VM. Die
Konfiguration ist nicht als Vorlage für einen öffentlich erreichbaren
Produktivserver gedacht.

## Regeln

- Passwörter, GitHub-Tokens und private SSH-Schlüssel nie committen.
- Passwörter verdeckt eingeben. Keine Kennwörter als Befehlsargument verwenden.
- MariaDB-Port `3306` nur lokal erreichbar lassen, solange kein begründeter
  Fernzugriff benötigt wird.
- phpMyAdmin, Adminer und Cockpit nicht ungeprüft aus dem Internet erreichbar
  machen.
- Das bekannte Lernkennwort der VM nach der Übung ändern.
- Rollen nach dem Prinzip der kleinsten notwendigen Rechte vergeben.
- Vor Schemaänderungen ein Backup erstellen.
- Logs vor dem Teilen auf Benutzernamen, IP-Adressen und sensible Inhalte
  prüfen.

## Kennwort ändern

Linux-Benutzer:

```bash
passwd
```

MariaDB-Benutzer als Datenbankadministrator:

```sql
ALTER USER 'sqlstudent'@'localhost' IDENTIFIED BY 'NEUES_LANGES_KENNWORT';
```

Das neue Kennwort gehört in einen Passwortmanager, nicht in dieses Repository.

## Dateien, die nicht in Git gehören

- `.env` und andere Dateien mit Geheimnissen
- `*.sql`-Datenbank-Dumps mit echten oder personenbezogenen Daten
- `*.log` mit vollständigen Sitzungsverläufen
- `id_rsa`, `id_ed25519` und andere private Schlüssel
- GitHub-Tokens und Session-Cookies

Die `.gitignore`-Datei schließt typische Log-, Backup- und Geheimnisdateien
aus. Vor dem Commit bleibt trotzdem eine manuelle Kontrolle notwendig.
