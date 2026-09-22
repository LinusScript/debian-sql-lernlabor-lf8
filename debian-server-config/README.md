# Debian-Serverkonfiguration

Dieser Ordner enthält die nachvollziehbaren Konfigurationsdateien des
Lernservers. Er enthält keine Kennwörter oder privaten Schlüssel.

## Dashboard

- `index.html`: Startseite für Apache
- `servername.conf`: unterdrückt die Apache-Warnung zum Servernamen

Beispielinstallation:

```bash
sudo install -o root -g root -m 0644 index.html /var/www/html/index.html
sudo install -o root -g root -m 0644 servername.conf \
  /etc/apache2/conf-available/servername.conf
sudo a2enconf servername
sudo apache2ctl configtest
sudo systemctl reload apache2
```

## Shell-Audit

- `shell-audit.sh`: erfasst neue interaktive Bash-Befehle über
  `PROMPT_COMMAND`
- `30-shell-audit.conf`: leitet `local6.notice` in eine eigene Logdatei
- `shell-audit.logrotate`: rotiert und schützt ältere Auditlogs

Beispielinstallation:

```bash
sudo install -o root -g root -m 0644 shell-audit.sh \
  /etc/profile.d/shell-audit.sh
sudo install -o root -g root -m 0644 30-shell-audit.conf \
  /etc/rsyslog.d/30-shell-audit.conf
sudo install -o root -g root -m 0644 shell-audit.logrotate \
  /etc/logrotate.d/shell-audit
sudo systemctl restart rsyslog
```

Danach in einer neuen interaktiven Bash-Sitzung testen:

```bash
printf 'Audit-Test\n'
sudo tail -n 5 /var/log/shell-audit/commands.log
```

Ein Befehl mit führendem Leerzeichen wird wegen `HISTCONTROL=ignorespace`
nicht aufgezeichnet. Das ist für versehentlich eingegebene Geheimnisse
vorgesehen, darf aber nicht als vollständiger Geheimnisschutz verstanden
werden.

## Datenschutz

Shell-Auditlogs können Benutzernamen, Arbeitsverzeichnisse, IP-Adressen und
Befehlsargumente enthalten. Zugriff, Aufbewahrung und Weitergabe müssen deshalb
begrenzt werden. Die Logs gehören nicht in Git.
