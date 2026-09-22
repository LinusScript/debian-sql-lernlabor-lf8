# Fehlerbehebung

## APT meldet „Verbindung fehlgeschlagen“

Die Meldung mit einer aufgelösten IP-Adresse zeigt: DNS hat funktioniert, aber
die TCP-Verbindung zum Repository auf Port 80 kam nicht zustande.

Prüfreihenfolge ohne `curl`:

```bash
ip -br address
ip route
ping -c 3 192.168.64.1
getent hosts deb.debian.org
ping -c 3 deb.debian.org
wget --spider https://deb.debian.org/debian/
```

Interpretation:

| Ergebnis | Wahrscheinlicher Bereich |
| --- | --- |
| keine VM-IP | virtuelle Netzwerkkarte oder DHCP |
| keine Standardroute | Gateway-/VM-Netzkonfiguration |
| Hostname nicht auflösbar | DNS |
| IP vorhanden, Port 80 scheitert | Firewall, Proxy oder HTTP-Sperre |
| HTTPS funktioniert | Paketquellen auf HTTPS umstellen |

Debian-Quellen können im Deb822-Format unter
`/etc/apt/sources.list.d/debian.sources` liegen. Für Debian 13 lauten die
wichtigen Suites `trixie`, `trixie-updates` und `trixie-security`. Vor einer
Änderung immer zuerst die aktuelle Datei anzeigen:

```bash
sudo sed -n '1,200p' /etc/apt/sources.list.d/debian.sources
```

Danach `URIs: http://...` kontrolliert auf `URIs: https://...` ändern und
erneut testen. Nicht blind Dateien aus dem Internet übernehmen.

## „lock-frontend konnte nicht geöffnet werden – keine Berechtigung“

Ursache im ursprünglichen Befehl:

```bash
sudo apt update && apt upgrade
```

Die Shell führt zwei Befehle aus. `sudo` gehört nur zum ersten. Lösung:

```bash
sudo apt update && sudo apt full-upgrade
```

In einer echten Root-Shell:

```bash
apt update && apt full-upgrade
```

Die Lockdatei nicht löschen, solange möglicherweise ein anderer Paketprozess
läuft. Zuerst prüfen:

```bash
ps aux | grep -E '[a]pt|[d]pkg'
```

## `curl` ist nicht installiert

Für die Diagnose sind Bordmittel ausreichend:

```bash
wget --spider https://deb.debian.org/
getent hosts deb.debian.org
ping -c 3 deb.debian.org
```

Nach funktionierendem APT kann `curl` optional installiert werden:

```bash
sudo apt install curl
```

## Webserver unter falscher IP geöffnet

Die dokumentierte VM-Adresse ist `192.168.64.7`. `192.168.65.7` liegt in einem
anderen Netz und ist nicht dieselbe Adresse.

Aktuelle Adresse prüfen:

```bash
ip -br address
```

Apache lokal prüfen:

```bash
wget -qO- http://127.0.0.1/ | head
systemctl status apache2 --no-pager
ss -ltnp | grep ':80 '
```

## MariaDB-Verbindung scheitert

```bash
systemctl status mariadb --no-pager
sudo journalctl -u mariadb -n 100 --no-pager
sudo mariadb -e "SELECT VERSION();"
mariadb -u sqlstudent -p schule
```

Typische Ursachen:

- Dienst ist nicht aktiv.
- Benutzername, Hostanteil oder Kennwort stimmen nicht.
- Die Datenbank `schule` existiert nicht.
- Das Konto besitzt keine Rechte auf `schule.*`.

Konten und Rechte als Administrator prüfen:

```sql
SELECT User, Host FROM mysql.user ORDER BY User, Host;
SHOW CREATE USER 'sqlstudent'@'localhost';
SHOW GRANTS FOR 'sqlstudent'@'localhost';
```

Systemtabellen wie `mysql.user` werden nicht direkt geändert. Konten und Rechte
werden mit `CREATE USER`, `ALTER USER`, `GRANT`, `REVOKE` und `DROP USER`
verwaltet.

## Cockpit zeigt eine Zertifikatswarnung

Cockpit verwendet HTTPS. In einer lokalen Lern-VM ist das Zertifikat häufig
selbstsigniert. Erst VM-IP und Zertifikatsziel prüfen, dann die Ausnahme nur
für die eigene VM bestätigen. Eine Warnung auf einem unbekannten öffentlichen
Server darf nicht einfach übergangen werden.

## Systematisch diagnostizieren

Bei jedem Fehler vier Fragen beantworten:

1. Auf welcher Schicht tritt er auf: Netzwerk, Dienst, Anmeldung oder SQL?
2. Wie lautet die vollständige Fehlermeldung?
3. Welcher kleinste Test grenzt die Ursache ein?
4. Welche Änderung löst genau diese Ursache und wie wird sie danach geprüft?
