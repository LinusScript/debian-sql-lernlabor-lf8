# Linux-Kurs: Einheit 1

## Linux verstehen und das eigene System erkunden

Wir arbeiten ab jetzt direkt auf deiner Debian-Trixie-VM. In dieser ersten Einheit verändern wir noch keine kritischen Einstellungen. Wir lesen hauptsächlich Systeminformationen aus und bewegen uns sicher durch das Dateisystem.

Das Ziel ist nicht, Befehle nur auswendig zu lernen. Du sollst verstehen:

* auf welcher Ebene ein Befehl arbeitet,
* welche Informationen er liefert,
* wie Linux seine Dateien organisiert,
* mit welchem Benutzer du arbeitest,
* wie du dich sicher durch das System bewegst.

⸻

1. Was ist Linux?

Im Alltag sagt man oft:

„Auf dem Server läuft Linux.“

Technisch ist das etwas ungenau. Linux ist zunächst der Kernel des Betriebssystems.

Der Kernel bildet die zentrale Verbindung zwischen Software und Hardware. Er verwaltet unter anderem:

* Prozessorzeit,
* Arbeitsspeicher,
* Datenträger,
* Netzwerkgeräte,
* Prozesse,
* Benutzerrechte,
* Gerätetreiber.

Ein Anwendungsprogramm greift normalerweise nicht direkt auf die Hardware zu. Es fordert Funktionen beim Kernel an.

Ein stark vereinfachter Aufbau sieht so aus:

Benutzer
   ↓
Programme und Befehle
   ↓
Shell und Systembibliotheken
   ↓
Linux-Kernel
   ↓
Hardware beziehungsweise virtuelle Hardware

Da du eine VM verwendest, sieht Linux keine direkt eingebauten physischen Komponenten. Es sieht die durch den Hypervisor bereitgestellte virtuelle Hardware:

* virtuelle CPU,
* virtuellen Arbeitsspeicher,
* virtuelle Netzwerkkarte,
* virtuelle Festplatte.

Was ist Debian?

Debian ist eine Linux-Distribution. Eine Distribution kombiniert den Linux-Kernel mit weiteren Komponenten:

* Systemprogrammen,
* Paketverwaltung,
* Bibliotheken,
* Shells,
* Diensten,
* Installationswerkzeugen,
* Konfigurationsstandards.

Debian verwendet unter anderem:

* apt zur Paketverwaltung,
* dpkg als Paketbasis,
* systemd als Init- und Dienstverwaltung,
* häufig Bash als Kommandozeilen-Shell.

Merksatz

Linux ist der Kernel. Debian ist eine vollständige Linux-Distribution, die den Kernel zusammen mit Programmen, Bibliotheken und Verwaltungswerkzeugen bereitstellt.

⸻

2. Kernel, Distribution, Shell und Terminal

Diese vier Begriffe musst du klar voneinander unterscheiden können.

Kernel

Der Kernel ist der zentrale Kern des Betriebssystems.

Er kümmert sich beispielsweise darum:

* welcher Prozess CPU-Zeit bekommt,
* welcher Prozess auf welche Speicherbereiche zugreifen darf,
* wie Daten auf einen Datenträger geschrieben werden,
* wie Netzwerkpakete verarbeitet werden,
* wie Benutzerrechte kontrolliert werden.

Den laufenden Kernel kannst du später mit uname untersuchen.

⸻

Distribution

Die Distribution ist das gesamte Betriebssystempaket um den Linux-Kernel herum.

Beispiele:

* Debian
* Ubuntu
* Fedora
* Red Hat Enterprise Linux
* Rocky Linux
* AlmaLinux
* Arch Linux
* openSUSE

Distributionen unterscheiden sich unter anderem bei:

* Paketverwaltung,
* Release-Modell,
* Supportdauer,
* Standardkonfiguration,
* Softwareversionen,
* Zielgruppe.

⸻

Shell

Die Shell ist ein Programm, das deine Befehle entgegennimmt und verarbeitet.

Beispiel:

ls -lah /etc

Die Shell zerlegt diesen Befehl vereinfacht in:

Programm:   ls
Option:     -lah
Argument:   /etc

Danach startet sie das Programm ls mit den angegebenen Optionen und dem Pfad /etc.

Häufige Shells sind:

* Bash
* Zsh
* Fish
* Dash
* KornShell

Auf Debian arbeitest du interaktiv sehr wahrscheinlich mit Bash.

⸻

Terminal

Das Terminal ist die Umgebung, in der du die Shell verwendest.

Beispiele:

* lokale Linux-Konsole,
* Terminalfenster einer grafischen Oberfläche,
* SSH-Sitzung,
* Web-Konsole von Proxmox oder VMware.

Wichtiger Unterschied

Das Terminal zeigt die Sitzung an. Die Shell interpretiert deine Befehle.

⸻

3. Root und normale Benutzer

Linux ist ein Mehrbenutzersystem. Jeder Prozess läuft im Kontext eines Benutzers.

Normaler Benutzer

Ein normaler Benutzer darf hauptsächlich:

* eigene Dateien bearbeiten,
* Programme ausführen,
* auf freigegebene Ressourcen zugreifen,
* erlaubte Systeminformationen lesen.

Er darf normalerweise nicht:

* fremde Benutzerkonten verändern,
* Systemdateien bearbeiten,
* Dienste verwalten,
* Pakete installieren,
* Netzwerkparameter dauerhaft ändern.

⸻

Root

root ist das administrative Superuser-Konto.

Die numerische Benutzer-ID von Root lautet:

UID 0

Root kann nahezu alle Schutzmechanismen auf Dateisystemebene umgehen und das gesamte System verändern.

Deshalb gilt:

Arbeite nur dann mit Root-Rechten, wenn sie für die konkrete Aufgabe erforderlich sind.

Ein falscher Befehl als normaler Benutzer beschädigt häufig nur eigene Dateien. Derselbe Fehler als Root kann das gesamte System unbrauchbar machen.

⸻

sudo und su

Mit sudo wird normalerweise ein einzelner Befehl mit erhöhten Rechten ausgeführt:

sudo systemctl restart ssh

Mit folgendem Befehl wird eine Root-Login-Shell geöffnet:

sudo -i

Mit su - wechselst du ebenfalls in eine Login-Shell eines anderen Benutzers, normalerweise Root:

su -

Dafür wird meist das Passwort des Zielbenutzers benötigt.

In dieser ersten Einheit brauchen wir für die meisten Aufgaben keine Root-Rechte.

⸻

4. Das Linux-Dateisystem

Unter Windows kennst du verschiedene Laufwerksbuchstaben:

C:\
D:\
E:\

Linux verwendet stattdessen einen gemeinsamen Verzeichnisbaum. Sein Ausgangspunkt ist:

/

Dieses Zeichen bezeichnet das Root-Verzeichnis des Dateisystems.

Es ist nicht dasselbe wie der Benutzer root.

* / = oberstes Verzeichnis
* root = administrativer Benutzer
* /root = Home-Verzeichnis des Benutzers root

Wichtige Verzeichnisse

Verzeichnis	Bedeutung
/	Ausgangspunkt des gesamten Dateisystems
/home	Home-Verzeichnisse normaler Benutzer
/root	Home-Verzeichnis des Root-Benutzers
/etc	systemweite Konfigurationsdateien
/var	veränderliche Daten wie Logs, Caches und Webdaten
/var/log	viele klassische Protokolldateien
/usr	installierte Programme, Bibliotheken und gemeinsame Daten
/bin	wichtige Benutzerprogramme; auf modernen Systemen häufig mit /usr/bin verbunden
/sbin	wichtige Systemverwaltungsprogramme
/tmp	temporäre Dateien
/dev	Gerätedateien
/proc	virtuelle Informationen über Prozesse und Kernel
/sys	Informationen und Schnittstellen zu Geräten und Kernelobjekten
/run	Laufzeitinformationen seit dem Systemstart
/mnt	temporäre manuelle Einhängepunkte
/media	häufig automatisch eingehängte Wechselmedien
/opt	optionale oder zusätzliche Software
/boot	Dateien für den Systemstart und den Kernel

Besonderheit von /proc, /sys und /dev

Diese Verzeichnisse enthalten nicht einfach nur normale Dateien.

/proc

/proc ist ein virtuelles Dateisystem. Es stellt Informationen des laufenden Kernels und der Prozesse bereit.

Beispiel:

cat /proc/cpuinfo

/sys

/sys bildet Geräte, Treiber und Kernelobjekte ab.

/dev

Unter /dev werden Geräte über spezielle Dateien dargestellt.

Beispiele:

/dev/sda
/dev/vda
/dev/null
/dev/random

Das folgt einem zentralen Unix-Prinzip:

Viele Ressourcen werden über dateiähnliche Schnittstellen angesprochen.

⸻

5. Erste Systeminformationen

Öffne jetzt das Terminal deiner Debian-VM und führe die folgenden Befehle einzeln aus.

Aktuellen Benutzer anzeigen

whoami

Beispielausgabe:

max

Der Befehl zeigt den Namen des Benutzers, unter dem die aktuelle Shell läuft.

⸻

Benutzer- und Gruppeninformationen anzeigen

id

Beispiel:

uid=1000(max) gid=1000(max) groups=1000(max),27(sudo)

Bedeutung:

* uid = User ID
* gid = primäre Group ID
* groups = alle Gruppenmitgliedschaften

Ist dein Benutzer Mitglied der Gruppe sudo, kann er wahrscheinlich über sudo administrative Befehle ausführen.

⸻

Hostnamen anzeigen

hostname

Ausführlichere Informationen:

hostnamectl

hostnamectl zeigt typischerweise:

* Hostnamen,
* Betriebssystem,
* Kernelversion,
* Architektur,
* Virtualisierung.

⸻

Debian-Version anzeigen

cat /etc/os-release

Die Datei enthält Informationen über die installierte Distribution.

Achte besonders auf:

PRETTY_NAME=
VERSION=
VERSION_CODENAME=
ID=

⸻

Kernelversion anzeigen

uname -r

Nur die Architektur:

uname -m

Alle wichtigen uname-Informationen:

uname -a

Bei der Architektur wirst du wahrscheinlich etwas wie Folgendes sehen:

x86_64

oder auf einer ARM-VM:

aarch64

⸻

Aktuelle Laufzeit anzeigen

uptime

Der Befehl zeigt unter anderem:

* aktuelle Uhrzeit,
* Laufzeit seit dem Systemstart,
* Anzahl angemeldeter Benutzer,
* Load Average.

Die drei Load-Average-Werte beziehen sich ungefähr auf:

* letzte Minute,
* letzte fünf Minuten,
* letzte 15 Minuten.

Die genaue Interpretation behandeln wir später bei den Prozessen und der Systemauslastung.

⸻

Virtualisierung erkennen

systemd-detect-virt

Mögliche Ergebnisse sind beispielsweise:

kvm
vmware
oracle
microsoft
none

Damit kannst du feststellen, welche Virtualisierungsumgebung Linux erkennt.

⸻

Aktuelle Shell anzeigen

echo "$SHELL"

Das zeigt die konfigurierte Login-Shell.

Zusätzlich:

ps -p $$ -o pid,ppid,comm,args

Wichtig dabei:

* $$ enthält die Prozess-ID der aktuellen Shell.
* ps zeigt Informationen über diesen Prozess.
* PID ist die Prozess-ID.
* PPID ist die Prozess-ID des Elternprozesses.

⸻

6. Navigation mit pwd, ls und cd

Diese drei Befehle gehören zu den wichtigsten Grundlagen.

pwd – aktuelles Verzeichnis anzeigen

pwd

pwd bedeutet:

print working directory

Beispiel:

/home/max

Das ist dein aktuelles Arbeitsverzeichnis.

⸻

ls – Inhalte anzeigen

Einfach:

ls

Ausführlich:

ls -l

Mit versteckten Dateien:

ls -la

Menschenlesbare Größen:

ls -lah

Die Optionen bedeuten:

* -l = lange Detailansicht
* -a = alle Dateien einschließlich versteckter Dateien
* -h = Größen menschenlesbar darstellen

Unter Linux sind Dateien normalerweise versteckt, wenn ihr Name mit einem Punkt beginnt:

.bashrc
.profile
.ssh

⸻

Ausgabe von ls -l verstehen

Beispiel:

-rw-r--r-- 1 max max 1240 Aug 2 20:15 notizen.txt

Grob bedeutet das:

-rw-r--r--   Dateityp und Berechtigungen
1            Anzahl der Hardlinks
max          Besitzer
max          Gruppe
1240         Größe in Byte
Aug 2 20:15  Änderungszeitpunkt
notizen.txt  Dateiname

Die Berechtigungen behandeln wir später ausführlich.

⸻

cd – Verzeichnis wechseln

In ein bestimmtes Verzeichnis:

cd /etc

Ins eigene Home-Verzeichnis:

cd

oder:

cd ~

Eine Ebene nach oben:

cd ..

Zum vorherigen Verzeichnis:

cd -

Zum Root-Verzeichnis:

cd /

⸻

7. Absolute und relative Pfade

Absoluter Pfad

Ein absoluter Pfad beginnt immer bei /.

Beispiel:

/home/max/dokumente/notizen.txt

Er funktioniert unabhängig davon, in welchem Verzeichnis du dich gerade befindest.

Beispiel:

cd /var/log

⸻

Relativer Pfad

Ein relativer Pfad wird ausgehend vom aktuellen Arbeitsverzeichnis interpretiert.

Angenommen, du befindest dich hier:

/home/max

Dann verweist:

dokumente/notizen.txt

auf:

/home/max/dokumente/notizen.txt

⸻

Besondere Pfadangaben

Zeichen	Bedeutung
.	aktuelles Verzeichnis
..	übergeordnetes Verzeichnis
~	Home-Verzeichnis des aktuellen Benutzers
/	Wurzel des Dateisystems
- bei cd -	vorheriges Arbeitsverzeichnis

Beispiele:

cd .
cd ..
cd ../..
cd ~
cd ~/linux-kurs

⸻

8. Praktische Übung 1 – Dein System erfassen

Führe diesen Block aus:

echo "=== Benutzer ==="
whoami
id
echo
echo "=== Betriebssystem ==="
cat /etc/os-release
echo
echo "=== Kernel und Architektur ==="
uname -r
uname -m
echo
echo "=== Host und Virtualisierung ==="
hostnamectl
systemd-detect-virt
echo
echo "=== Laufzeit ==="
uptime
echo
echo "=== Shell ==="
echo "$SHELL"
ps -p $$ -o pid,ppid,comm,args

Deine Aufgabe

Beantworte anschließend:

1. Wie lautet dein Benutzername?
2. Welche UID hat dein Benutzer?
3. Was ist seine primäre Gruppe?
4. Ist er Mitglied der Gruppe sudo?
5. Wie lautet der Hostname?
6. Welche Debian-Version ist installiert?
7. Wie lautet der Codename?
8. Welche Kernelversion läuft?
9. Welche Architektur wird verwendet?
10. Welche Virtualisierung wird erkannt?
11. Welche Shell verwendest du?
12. Wie lange läuft die VM bereits?

⸻

9. Praktische Übung 2 – Navigation

Führe die Schritte nacheinander aus und beobachte nach jedem Wechsel das Ergebnis von pwd.

Schritt 1

cd
pwd

Du solltest dich in deinem Home-Verzeichnis befinden.

Schritt 2

ls -lah

Suche nach versteckten Dateien wie:

.bashrc
.profile

Schritt 3

cd /
pwd
ls

Du befindest dich jetzt an der Wurzel des Dateisystems.

Schritt 4

Wechsle mit einem absoluten Pfad nach /etc:

cd /etc
pwd

Schritt 5

Wechsle relativ eine Ebene nach oben:

cd ..
pwd

Du solltest wieder in / landen.

Schritt 6

Wechsle relativ nach var/log:

cd var/log
pwd

Da du dich vorher in / befunden hast, ergibt sich:

/var/log

Schritt 7

Springe ins vorherige Verzeichnis:

cd -
pwd

Schritt 8

Kehre ins Home-Verzeichnis zurück:

cd ~
pwd

⸻

10. Praxisaufgabe – Eigene Kursstruktur erstellen

Jetzt darfst du erstmals neue Verzeichnisse und Dateien in deinem Home-Verzeichnis anlegen.

Zielstruktur

linux-kurs/
├── einheit-01/
│   ├── notizen/
│   ├── aufgaben/
│   └── systeminformationen.txt
└── README.txt

Führe dazu Folgendes aus:

cd ~
mkdir linux-kurs
cd linux-kurs
mkdir einheit-01
mkdir einheit-01/notizen
mkdir einheit-01/aufgaben
touch einheit-01/systeminformationen.txt
touch README.txt

Kontrolliere das Ergebnis:

ls -la
ls -la einheit-01

Falls tree bereits installiert ist:

tree

Falls folgende Meldung erscheint:

bash: tree: command not found

ist das kein schwerer Fehler. Das Programm ist dann lediglich noch nicht installiert. Wir behandeln die Paketinstallation später.

Systeminformationen in eine Datei schreiben

{
    echo "Benutzer: $(whoami)"
    echo "Hostname: $(hostname)"
    echo "Kernel: $(uname -r)"
    echo "Architektur: $(uname -m)"
    echo "Distribution:"
    grep PRETTY_NAME /etc/os-release
} > einheit-01/systeminformationen.txt

Datei anzeigen:

cat einheit-01/systeminformationen.txt

Hier begegnen dir bereits drei wichtige Konzepte:

* $(...) führt einen Befehl aus und setzt dessen Ausgabe ein.
* { ...; } gruppiert mehrere Befehle.
* > leitet die Ausgabe in eine Datei um.

Diese Konzepte behandeln wir später systematisch.

⸻

11. Erste Troubleshooting-Aufgabe

Du befindest dich im Verzeichnis:

/home/dein-benutzer/linux-kurs/einheit-01/notizen

Du möchtest mit folgendem relativen Pfad in das Verzeichnis /var/log wechseln:

cd var/log

Du erhältst wahrscheinlich:

bash: cd: var/log: No such file or directory

Deine Analyse

Der eingegebene Pfad ist relativ. Die Shell sucht daher nach:

/home/dein-benutzer/linux-kurs/einheit-01/notizen/var/log

Dieses Verzeichnis existiert nicht.

Lösung mit absolutem Pfad

cd /var/log

Denkbare Lösung mit relativem Pfad

Ausgehend von:

/home/dein-benutzer/linux-kurs/einheit-01/notizen

könntest du theoretisch schreiben:

cd ../../../../../../var/log

Das ist aber unübersichtlich und fehleranfällig. In diesem Fall ist der absolute Pfad deutlich geeigneter.

Zentrale Diagnosefrage

Beginnt der Pfad mit /?

* Ja: absoluter Pfad
* Nein: relativer Pfad

⸻

12. Kleine Administrator-Challenge

Versuche diese Aufgabe zunächst ohne die Lösung zu lesen.

Ausgangslage

Du befindest dich irgendwo im Dateisystem und weißt nicht mehr genau, wo.

Du sollst:

1. dein aktuelles Verzeichnis feststellen,
2. in dein Home-Verzeichnis wechseln,
3. das Verzeichnis linux-kurs/einheit-01 öffnen,
4. alle Dateien einschließlich versteckter Dateien ausführlich anzeigen,
5. anschließend nach /etc wechseln,
6. danach mit nur einem Befehl ins vorherige Verzeichnis zurückkehren.

Musterlösung

pwd
cd ~
cd linux-kurs/einheit-01
ls -lah
cd /etc
cd -

⸻

13. Lexikoneintrag für deine Notizen

Linux-Grundlagen

Linux:
Linux ist der Kernel eines Betriebssystems. Der Kernel verwaltet Prozesse, Arbeitsspeicher, Geräte, Dateisysteme, Netzwerke und Zugriffsrechte.

Linux-Distribution:
Eine Distribution kombiniert den Linux-Kernel mit Systemprogrammen, Bibliotheken, Paketverwaltung und vorkonfigurierten Werkzeugen. Debian ist eine Linux-Distribution.

Shell:
Die Shell nimmt Befehle entgegen, interpretiert sie und startet Programme. Eine häufig verwendete Shell ist Bash.

Terminal:
Das Terminal stellt die Ein- und Ausgabe einer Shell-Sitzung bereit. Es kann lokal, grafisch oder über SSH verwendet werden.

Root:
Root ist der administrative Superuser mit der UID 0. Root besitzt nahezu uneingeschränkte Rechte und sollte nur gezielt verwendet werden.

Linux-Dateisystem:
Linux verwendet einen gemeinsamen Verzeichnisbaum, der beim Root-Verzeichnis / beginnt. Konfigurationen liegen meist in /etc, Benutzerdaten in /home, Logs häufig in /var/log.

Absolute Pfade:
Absolute Pfade beginnen mit / und beschreiben einen vollständigen Weg vom Root-Verzeichnis aus.

/etc/ssh/sshd_config

Relative Pfade:
Relative Pfade werden vom aktuellen Arbeitsverzeichnis aus ausgewertet.

linux-kurs/einheit-01

Grundbefehle:

pwd       # Aktuelles Arbeitsverzeichnis anzeigen
ls        # Verzeichnisinhalt anzeigen
ls -lah   # Detailliert, einschließlich versteckter Dateien
cd        # Ins Home-Verzeichnis wechseln
cd /etc   # Mit absolutem Pfad nach /etc wechseln
cd ..     # Eine Ebene nach oben wechseln
cd -      # Zum vorherigen Verzeichnis zurückkehren
whoami    # Aktuellen Benutzernamen anzeigen
id        # UID, GID und Gruppen anzeigen
uname -r  # Kernelversion anzeigen

⸻

Deine erste Abgabe

Schicke mir die Ausgabe dieser Befehle:

whoami
id
hostnamectl
cat /etc/os-release
uname -r
uname -m
systemd-detect-virt
echo "$SHELL"
pwd

Zusätzlich beantwortest du kurz:

1. Was ist der Unterschied zwischen Linux und Debian?
2. Was ist der Unterschied zwischen Terminal und Shell?
3. Was unterscheidet /, /root und den Benutzer root?
4. Ist /var/log ein absoluter oder relativer Pfad?
5. Was bedeutet ..?
6. Warum sollte man nicht dauerhaft als Root arbeiten?

Danach werte ich dein konkretes Debian-System aus, korrigiere deine Antworten und gebe dir die nächste praktische Aufgabe dieser Einheit.
