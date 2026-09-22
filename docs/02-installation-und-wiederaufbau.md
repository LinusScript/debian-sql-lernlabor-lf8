# Installation und Wiederaufbau

Diese Anleitung beschreibt einen reproduzierbaren Aufbau des Lernservers. Sie
ist zugleich eine Erklärung der bereits eingerichteten Komponenten.

## 1. System prüfen und aktualisieren

Als normaler Benutzer mit `sudo`:

```bash
sudo apt update
sudo apt full-upgrade
```

Als bereits angemeldeter Linux-`root` wird `sudo` weggelassen:

```bash
apt update
apt full-upgrade
```

Wichtig: Bei `sudo apt update && apt upgrade` gilt `sudo` nur für den ersten
Befehl. Der zweite Befehl läuft ohne Rootrechte und kann deshalb
`/var/lib/dpkg/lock-frontend` nicht öffnen. Richtig ist:

```bash
sudo apt update && sudo apt full-upgrade
```

## 2. Grundpakete installieren

```bash
sudo apt install ca-certificates wget git vim nano tmux tree unzip \
  dnsutils iproute2 net-tools openssh-server
```

`curl` ist nützlich, aber nicht zwingend. Downloads und HTTP-Prüfungen sind
auch mit `wget` möglich.

## 3. Grafische Debian-Oberfläche installieren

XFCE ist für eine VM übersichtlich und ressourcenschonend:

```bash
sudo apt install task-xfce-desktop lightdm
sudo systemctl set-default graphical.target
sudo systemctl enable --now lightdm
```

Danach entweder neu starten oder den Displaymanager starten. Während der
Installation kann Debian nach dem gewünschten Displaymanager fragen. Für
diese Konfiguration wird LightDM verwendet.

Prüfung:

```bash
systemctl get-default
systemctl status lightdm --no-pager
```

## 4. MariaDB installieren

```bash
sudo apt install mariadb-server mariadb-client
sudo systemctl enable --now mariadb
sudo mariadb-secure-installation
```

Prüfung:

```bash
mariadb --version
sudo mariadb -e "SELECT VERSION();"
sudo ss -ltnp | grep 3306
```

## 5. Apache, PHP und Datenbankoberflächen

```bash
sudo apt install apache2 php libapache2-mod-php php-mysql \
  phpmyadmin adminer
sudo systemctl enable --now apache2
```

Je nach Paketkonfiguration werden Aliase für phpMyAdmin und Adminer automatisch
angelegt. Die mitgelieferte Dashboard-Datei liegt in
`debian-server-config/index.html`.

## 6. Cockpit installieren

```bash
sudo apt install cockpit
sudo systemctl enable --now cockpit.socket
```

Cockpit nutzt Port `9090` und ein HTTPS-Zertifikat. Bei einem lokalen,
selbstsignierten Zertifikat zeigt der Browser zunächst eine Warnung.

## 7. Datenbank neu aufbauen

Vorher sichern:

```bash
cd ~/sql-lab
./bin/backup-schule.sh
```

Dann als Datenbankadministrator:

```bash
sudo mariadb -e "DROP DATABASE IF EXISTS schule; CREATE DATABASE schule CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
sudo mariadb schule < ~/sql-lab/sql/01_schema.sql
sudo mariadb schule < ~/sql-lab/sql/02_testdaten.sql
sudo mariadb < ~/sql-lab/sql/06_rollen_und_rechte.sql
```

Das Löschen der Datenbank entfernt alle enthaltenen Tabellen und Daten. Dieser
Schritt gehört nur in die isolierte Lern-VM und verlangt vorher eine Sicherung.

## 8. Lernmaterial installieren

Den Ordner `sql-learning-lab` nach `~/sql-lab` kopieren und Skripte ausführbar
machen:

```bash
chmod 700 ~/sql-lab/bin/*.sh
~/sql-lab/bin/check-lab.sh
```

## 9. Abschlussprüfung

```bash
systemctl is-active mariadb apache2 cockpit.socket lightdm
ip -br address
ss -ltn | grep -E ':(80|3306|9090)[[:space:]]'
sudo mariadb -NBe "SHOW DATABASES;"
sudo mariadb -NBe "SELECT COUNT(*) FROM schule.artikel;"
```

Erwartet werden aktive Dienste und fünf Artikel.
