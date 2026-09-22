# Linux-Kurs: Einheit 2

## Benutzer, Gruppen und Berechtigungen

Heute wechseln wir von der reinen Orientierung im System zur eigentlichen Administration.

Dieses Thema gehört zu den wichtigsten Grundlagen unter Linux, weil fast jede Aktion davon abhängt:

* Wer führt den Befehl aus?
* Wem gehört eine Datei?
* Welche Gruppe darf zugreifen?
* Darf gelesen, geschrieben oder ausgeführt werden?
* Welche Standardrechte entstehen bei neuen Dateien?
* Wann braucht man Root-Rechte?

Dein Benutzer linus ist aktuell ein normaler Benutzer mit der UID 1000. Er gehört mehreren Gruppen an, aber nicht der Gruppe sudo. Deshalb werden wir die Grundlagen zunächst in deinem Home-Verzeichnis üben. Administrative Benutzeränderungen behandeln wir anschließend kontrolliert über su -, sofern du ein Root-Passwort gesetzt hast.

⸻

1. Warum Linux Benutzer und Gruppen verwendet

Linux ist ein Mehrbenutzersystem. Das bedeutet nicht nur, dass mehrere Menschen Benutzerkonten besitzen können. Auch Programme und Dienste laufen unter eigenen Benutzern.

Beispiele:

root        vollständige Systemadministration
linus       dein normaler Benutzer
www-data    häufig Benutzer eines Webservers
messagebus  Benutzer für den D-Bus-Dienst
nobody      stark eingeschränkter Benutzer

Ein Webserver soll zum Beispiel nicht automatisch alle Dateien des Systems lesen dürfen. Deshalb läuft er nicht als root, sondern unter einem eingeschränkten Dienstkonto.

Das Sicherheitsprinzip lautet:

Ein Benutzer oder Prozess soll nur die Rechte erhalten, die er für seine Aufgabe tatsächlich benötigt.

Dieses Prinzip wird als Least Privilege bezeichnet.

⸻

2. Benutzername, UID und Benutzerkonto

Linux arbeitet intern nicht primär mit Benutzernamen, sondern mit numerischen IDs.

Dein Benutzer:

Benutzername: linus
UID:          1000

Die UID ist die User ID.

Warum verwendet Linux numerische IDs?

Namen können geändert werden. Die numerische UID ist die interne Zuordnung.

Eine Datei gehört technisch nicht einfach dem Namen linus, sondern der UID 1000. Befehle wie ls -l übersetzen diese UID anschließend wieder in einen lesbaren Namen.

Aktuellen Benutzer prüfen

whoami

Ausgabe:

linus

Ausführlicher:

id

Bei dir ungefähr:

uid=1000(linus) gid=1000(linus) Gruppen=1000(linus),24(cdrom),...

⸻

3. Primäre und sekundäre Gruppen

Jeder Benutzer besitzt mindestens eine primäre Gruppe.

Bei dir:

Primäre Gruppe: linus
GID:             1000

Die GID ist die Group ID.

Zusätzlich kann ein Benutzer Mitglied weiterer Gruppen sein:

cdrom
audio
video
plugdev
users
netdev

Diese werden sekundäre oder ergänzende Gruppen genannt.

Primäre Gruppe

Die primäre Gruppe wird normalerweise neuen Dateien zugewiesen.

Erstellst du eine Datei:

touch test.txt

dann wird sie wahrscheinlich so aussehen:

-rw-r--r-- 1 linus linus 0 Aug 4 22:00 test.txt

Der erste Name ist der Besitzer:

linus

Der zweite Name ist die Gruppe:

linus

Sekundäre Gruppen

Sekundäre Gruppen geben zusätzliche Berechtigungen.

Beispiel:

Ein Benutzer ist Mitglied der Gruppe projekt.

Dann kann er auf Dateien zugreifen, die dieser Gruppe gehören, sofern die Gruppenrechte das erlauben.

⸻

4. Benutzer- und Gruppeninformationen anzeigen

Eigene Gruppen

groups

Oder für einen bestimmten Benutzer:

groups linus

Benutzerinformationen über id

id linus

Benutzer aus der Systemdatenbank anzeigen

getent passwd

Nur dein Benutzer:

getent passwd linus

Mögliche Ausgabe:

linus:x:1000:1000:Linus:/home/linus:/bin/bash

Die Felder sind durch Doppelpunkte getrennt:

linus        Benutzername
x            Passwort liegt nicht direkt in /etc/passwd
1000         UID
1000         primäre GID
Linus        Beschreibung oder vollständiger Name
/home/linus  Home-Verzeichnis
/bin/bash    Login-Shell

Gruppeninformationen anzeigen

getent group linus

Oder alle Gruppen:

getent group

⸻

5. Die wichtigsten Kontodateien

/etc/passwd

Enthält Benutzerinformationen:

cat /etc/passwd

Sie enthält normalerweise keine Passwort-Hashes mehr.

/etc/shadow

Enthält Passwort-Hashes und Passwortalterungsinformationen.

cat /etc/shadow

Als normaler Benutzer erhältst du wahrscheinlich:

Permission denied

Das ist korrekt, weil die Passwort-Hashes geschützt werden müssen.

/etc/group

Enthält Gruppeninformationen:

cat /etc/group

Sicherheitsgedanke

/etc/passwd muss für viele Programme lesbar sein. /etc/shadow darf dagegen nur stark eingeschränkt zugänglich sein.

Prüfe die Rechte:

ls -l /etc/passwd /etc/shadow /etc/group

⸻

6. Besitzer und Gruppe einer Datei

Erstelle einen Übungsbereich:

mkdir -p ~/linux-kurs/einheit-02/{dateien,skripte,tests}
cd ~/linux-kurs/einheit-02

Erstelle eine Datei:

touch dateien/bericht.txt

Prüfe:

ls -l dateien/bericht.txt

Mögliche Ausgabe:

-rw-r--r-- 1 linus linus 0 Aug 4 22:15 dateien/bericht.txt

Die relevanten Bereiche:

-rw-r--r--   linus   linus   bericht.txt
 Rechte       Besitzer Gruppe

⸻

7. Linux-Berechtigungen verstehen

Linux verwendet in der klassischen Rechteverwaltung drei Kategorien:

u = user    Besitzer
g = group   Gruppe
o = others  alle anderen

Zusätzlich gibt es:

a = all     alle Kategorien

Für jede Kategorie existieren drei grundlegende Rechte:

r = read     lesen
w = write    schreiben
x = execute  ausführen

⸻

8. ls -l vollständig lesen

Beispiel:

-rwxr-x--- 1 linus projekt 350 Aug 4 22:20 backup.sh

Die Rechte werden so aufgeteilt:

- | rwx | r-x | ---
    u     g     o

Bedeutung:

-     normale Datei
rwx   Besitzer darf lesen, schreiben und ausführen
r-x   Gruppe darf lesen und ausführen, aber nicht schreiben
---   andere Benutzer haben keine Rechte

Erster Buchstabe

Der erste Buchstabe ist kein Berechtigungsbit, sondern der Dateityp:

-    normale Datei
d    Verzeichnis
l    symbolischer Link
b    Blockgerät
c    Zeichengerät
p    Pipe
s    Socket

⸻

9. Lesen, Schreiben und Ausführen bei Dateien

r bei Dateien

Die Datei darf gelesen werden.

Beispiel:

cat datei.txt

w bei Dateien

Der Inhalt darf verändert werden.

Beispiel:

echo "Text" >> datei.txt

x bei Dateien

Die Datei darf direkt als Programm oder Skript ausgeführt werden.

Beispiel:

./script.sh

Wichtig:

Eine Textdatei wird durch x nicht automatisch zu einem sinnvollen Programm. Sie benötigt gültigen ausführbaren Inhalt, beispielsweise ein Bash-Skript.

⸻

10. Lesen, Schreiben und Ausführen bei Verzeichnissen

Bei Verzeichnissen haben die Rechte eine andere Bedeutung.

r bei Verzeichnissen

Der Inhalt beziehungsweise die Dateinamen dürfen aufgelistet werden.

ls verzeichnis

w bei Verzeichnissen

Dateien dürfen innerhalb des Verzeichnisses erstellt, gelöscht oder umbenannt werden.

x bei Verzeichnissen

Das Verzeichnis darf betreten und durchlaufen werden.

cd verzeichnis

Das x-Recht bei Verzeichnissen wird häufig als Traverse-Recht bezeichnet.

Sehr wichtiger Unterschied

Das Löschen einer Datei hängt hauptsächlich von den Rechten des übergeordneten Verzeichnisses ab, nicht nur von den Rechten der Datei selbst.

Das ist ein typischer Prüfungs- und Praxispunkt.

⸻

11. Symbolische Berechtigungen mit chmod

chmod bedeutet:

change mode

Damit veränderst du Berechtigungen.

Ausführungsrecht hinzufügen

chmod u+x skripte/test.sh

Bedeutung:

u   Besitzer
+   Recht hinzufügen
x   Ausführungsrecht

Schreibrecht der Gruppe entfernen

chmod g-w dateien/bericht.txt

Leserecht für andere hinzufügen

chmod o+r dateien/bericht.txt

Alle Rechte für andere entfernen

chmod o-rwx dateien/bericht.txt

Mehrere Rechte gleichzeitig

chmod u+rw,g+r,o-rwx dateien/bericht.txt

⸻

12. Praktische Übung: symbolische Rechte

Erstelle eine Datei:

echo "Vertraulicher Bericht" > dateien/vertraulich.txt

Prüfe die Ausgangsrechte:

ls -l dateien/vertraulich.txt

Setze anschließend:

chmod u=rw,g=r,o= dateien/vertraulich.txt

Prüfe:

ls -l dateien/vertraulich.txt

Erwartetes Ergebnis:

-rw-r----- 1 linus linus ...

Bedeutung:

Besitzer: lesen und schreiben
Gruppe:   lesen
Andere:   keine Rechte

⸻

13. Oktale Berechtigungen

Neben der symbolischen Schreibweise gibt es die oktale Schreibweise.

Jedes Recht besitzt einen Zahlenwert:

r = 4
w = 2
x = 1

Die Werte werden addiert.

Kombinationen

Zahl	Rechte	Bedeutung
0	---	keine Rechte
1	--x	nur ausführen
2	-w-	nur schreiben
3	-wx	schreiben und ausführen
4	r--	nur lesen
5	r-x	lesen und ausführen
6	rw-	lesen und schreiben
7	rwx	lesen, schreiben und ausführen

Eine dreistellige Zahl steht für:

Besitzer | Gruppe | Andere

⸻

14. Oktale Beispiele

644

chmod 644 dateien/bericht.txt

Bedeutung:

6 = rw-   Besitzer darf lesen und schreiben
4 = r--   Gruppe darf lesen
4 = r--   Andere dürfen lesen

Ergebnis:

-rw-r--r--

600

chmod 600 dateien/vertraulich.txt

Bedeutung:

Besitzer: lesen und schreiben
Gruppe:   keine Rechte
Andere:   keine Rechte

Typisch für:

* private Schlüssel,
* vertrauliche Dateien,
* sensible Konfigurationen.

755

chmod 755 skripte/systemcheck.sh

Bedeutung:

Besitzer: rwx
Gruppe:   r-x
Andere:   r-x

Typisch für öffentlich ausführbare Programme oder Skripte.

750

chmod 750 skripte/admin-tool.sh

Bedeutung:

Besitzer: rwx
Gruppe:   r-x
Andere:   ---

Typisch für interne Administrationsskripte.

700

chmod 700 privates-verzeichnis

Nur der Besitzer darf vollständig zugreifen.

⸻

15. Rechte schnell berechnen

Beispiel 1

Gewünscht:

Besitzer: lesen, schreiben
Gruppe:   lesen
Andere:   nichts

Berechnung:

Besitzer: 4 + 2 = 6
Gruppe:   4 = 4
Andere:   0

Ergebnis:

640

Beispiel 2

Gewünscht:

Besitzer: lesen, schreiben, ausführen
Gruppe:   lesen, ausführen
Andere:   lesen, ausführen

Berechnung:

7 5 5

Ergebnis:

755

⸻

16. chmod praktisch üben

Erstelle drei Dateien:

touch tests/datei1.txt tests/datei2.txt
touch skripte/test.sh

Setze unterschiedliche Rechte:

chmod 644 tests/datei1.txt
chmod 600 tests/datei2.txt
chmod 750 skripte/test.sh

Kontrolliere:

ls -l tests skripte

Versuche danach selbst zu erklären:

datei1.txt  644
datei2.txt  600
test.sh     750

⸻

17. Ein Skript und das Ausführungsrecht

Erstelle:

vim skripte/hallo.sh

Inhalt:

#!/usr/bin/env bash
echo "Hallo, $(whoami)"
echo "Du arbeitest auf $(hostname)"

Speichern und prüfen:

ls -l skripte/hallo.sh

Versuche direkte Ausführung:

./skripte/hallo.sh

Möglicherweise:

Permission denied

Jetzt:

chmod u+x skripte/hallo.sh

Erneut:

./skripte/hallo.sh

Jetzt sollte es funktionieren.

Warum funktionierte trotzdem eventuell bash skripte/hallo.sh?

bash skripte/hallo.sh

Hier wird nicht die Datei selbst direkt ausgeführt. Stattdessen wird das Programm bash ausgeführt, und Bash liest die Datei als Eingabe.

Deshalb braucht die Datei für diesen Weg nicht zwingend das x-Recht.

⸻

18. Besitzer mit chown ändern

chown bedeutet:

change owner

Syntax:

chown BENUTZER DATEI

Beispiel:

chown root datei.txt

Oder Besitzer und Gruppe gleichzeitig:

chown root:root datei.txt

Als normaler Benutzer darfst du den Besitzer einer Datei normalerweise nicht beliebig ändern.

Das ist eine Schutzmaßnahme.

Mit Root-Rechten

Falls du ein Root-Passwort besitzt:

su -

Danach beispielsweise:

chown root:root /home/linus/linux-kurs/einheit-02/tests/datei1.txt

Zurück zum normalen Benutzer:

exit

Kontrolle:

ls -l tests/datei1.txt

⸻

19. Gruppe mit chgrp ändern

chgrp bedeutet:

change group

Beispiel:

chgrp users tests/datei1.txt

Du kannst eine Datei normalerweise nur einer Gruppe zuweisen, in der du selbst Mitglied bist.

Prüfe deine Gruppen:

groups

Da du Mitglied der Gruppe users bist, könnte Folgendes funktionieren:

chgrp users tests/datei1.txt

Kontrolle:

ls -l tests/datei1.txt

Zurück zur primären Gruppe:

chgrp linus tests/datei1.txt

⸻

20. Besitzer und Gruppe rekursiv ändern

Für Verzeichnisbäume gibt es -R:

chown -R linus:linus ~/linux-kurs/einheit-02

Das verändert Besitzer und Gruppe aller enthaltenen Dateien und Verzeichnisse.

Vorsicht

Rekursive Befehle können sehr große Bereiche verändern.

Ein falscher Befehl wie:

chown -R linus:linus /

würde ein System massiv beschädigen.

Deshalb vor rekursiven Änderungen immer prüfen:

pwd
ls -ld zielverzeichnis

⸻

21. umask verstehen

umask steuert, welche Berechtigungen bei neu erstellten Dateien und Verzeichnissen standardmäßig entfernt werden.

Prüfe deine aktuelle Maske:

umask

Typische Ausgabe:

0022

Oder:

022

Grundrechte vor Anwendung der umask

Neue Dateien starten theoretisch maximal mit:

666

Also:

rw-rw-rw-

Neue Verzeichnisse starten maximal mit:

777

Also:

rwxrwxrwx

Bei normalen Dateien wird standardmäßig kein Ausführungsrecht gesetzt.

⸻

22. Beispiel für umask 022

Datei

Ausgang:

666

Maske:

022

Ergebnis:

644

Also:

rw-r--r--

Verzeichnis

Ausgang:

777

Maske:

022

Ergebnis:

755

Also:

rwxr-xr-x

⸻

23. umask praktisch testen

Prüfe zunächst:

umask

Erstelle:

touch tests/umask-datei.txt
mkdir tests/umask-verzeichnis

Kontrolliere:

ls -ld tests/umask-datei.txt tests/umask-verzeichnis

Bei umask 022 erwartest du:

Datei:       644
Verzeichnis: 755

Ändere die Maske vorübergehend:

umask 077

Erstelle:

touch tests/private-datei.txt
mkdir tests/private-verzeichnis

Prüfe:

ls -ld tests/private-datei.txt tests/private-verzeichnis

Erwartung:

Datei:       600
Verzeichnis: 700

Danach wieder zurück:

umask 022

Wichtig:

Die Änderung gilt zunächst nur für die aktuelle Shell-Sitzung.

⸻

24. Häufiger Denkfehler bei umask

Man sollte umask nicht einfach wie normale Subtraktion behandeln.

Besser ist:

Die umask entfernt bestimmte Rechtebits.

Beispiel:

Datei maximal: 666
umask:         022
Ergebnis:      644

⸻

25. Berechtigungen bei Verzeichnissen testen

Erstelle:

mkdir tests/verzeichnis-test
echo "Geheime Information" > tests/verzeichnis-test/datei.txt

Prüfe:

ls -ld tests/verzeichnis-test
ls -l tests/verzeichnis-test

Entferne das Ausführungsrecht:

chmod u-x tests/verzeichnis-test

Versuche:

cd tests/verzeichnis-test

Du erhältst wahrscheinlich:

Permission denied

Setze es wieder:

chmod u+x tests/verzeichnis-test

Jetzt sollte cd wieder funktionieren.

Erkenntnis

Bei Verzeichnissen ist x notwendig, um hineinzugehen und Pfade darin aufzulösen.

⸻

26. Datei löschen trotz Dateirechten

Ein wichtiger Punkt:

Erstelle:

echo "Nicht beschreibbar" > tests/loeschtest.txt
chmod 400 tests/loeschtest.txt

Die Datei ist für dich nur lesbar.

Prüfe:

ls -l tests/loeschtest.txt

Trotzdem kannst du sie möglicherweise löschen:

rm tests/loeschtest.txt

Warum?

Weil das Löschen eines Dateinamens eine Veränderung des Verzeichnisses ist. Entscheidend sind daher die Rechte des Verzeichnisses.

Das ist für Troubleshooting sehr wichtig.

⸻

27. Benutzer administrativ anlegen

Für diesen Teil benötigst du Root-Rechte.

Wechsle zu Root:

su -

Benutzer komfortabel anlegen

Unter Debian:

adduser testuser

Dieser Befehl führt dich interaktiv durch:

* Passwort
* Name
* Home-Verzeichnis
* Kontoinformationen

Kontrolle:

id testuser
getent passwd testuser
ls -ld /home/testuser

Gruppe anlegen

groupadd projekt

Benutzer hinzufügen:

usermod -aG projekt testuser

Sehr wichtig ist -aG:

-a = append, bestehende Gruppen behalten
-G = ergänzende Gruppen festlegen

Ohne -a könnten vorhandene sekundäre Gruppen überschrieben werden.

Kontrolle:

id testuser

⸻

28. Gemeinsames Projektverzeichnis

Als Root:

mkdir -p /srv/projekt
chown root:projekt /srv/projekt
chmod 2770 /srv/projekt

Die führende 2 aktiviert SetGID.

Vorerst wichtig:

Besitzer: root
Gruppe:   projekt
Rechte:   rwxrwx---

Mit SetGID übernehmen neue Dateien im Verzeichnis automatisch die Gruppe projekt.

SetGID behandeln wir in einer späteren Vertiefung ausführlich.

⸻

29. Benutzer wieder entfernen

Als Root:

deluser testuser

Mit Home-Verzeichnis:

deluser --remove-home testuser

Gruppe entfernen:

groupdel projekt

Diese Befehle nur für deinen eigens erstellten Testbenutzer verwenden.

⸻

30. Typische Praxisfehler

Fehler 1: Skript startet nicht

Permission denied

Prüfung:

ls -l script.sh

Mögliche Ursache:

Ausführungsrecht fehlt

Lösung:

chmod u+x script.sh

⸻

Fehler 2: Datei kann nicht bearbeitet werden

Prüfung:

ls -l datei.txt
id

Mögliche Ursachen:

* kein Schreibrecht,
* falscher Besitzer,
* falsche Gruppe,
* Verzeichnis nicht beschreibbar,
* Dateisystem schreibgeschützt.

⸻

Fehler 3: Verzeichnis kann nicht betreten werden

Prüfung:

ls -ld verzeichnis

Mögliche Ursache:

x-Recht fehlt

⸻

Fehler 4: chown nicht erlaubt

Meldung:

Operation not permitted

Ursache:

Ein normaler Benutzer darf den Besitzer nicht beliebig ändern.

Lösung:

Administrative Rechte verwenden.

⸻

Fehler 5: Gruppenänderung wirkt nicht sofort

Nachdem ein Benutzer einer Gruppe hinzugefügt wurde, muss er sich häufig neu anmelden.

Alternativ kann getestet werden:

newgrp projekt

Eine neue Login-Sitzung ist meist sauberer.

⸻

31. Strukturierter Troubleshooting-Algorithmus

Wenn ein Zugriffsproblem auftritt, prüfst du immer in dieser Reihenfolge:

Schritt 1: Welcher Benutzer bin ich?

whoami
id

Schritt 2: Wem gehört die Datei?

ls -l datei

Bei Verzeichnissen:

ls -ld verzeichnis

Schritt 3: Welche Rechte gelten?

Besitzerrechte?
Gruppenrechte?
Rechte für andere?

Schritt 4: Ist der Benutzer Mitglied der Datei-Gruppe?

groups

Schritt 5: Haben alle übergeordneten Verzeichnisse das x-Recht?

namei -l /vollstaendiger/pfad/zur/datei

namei -l ist ein sehr hilfreicher Administratorbefehl. Er zeigt die Rechte jeder einzelnen Pfadkomponente.

Schritt 6: Ist das Dateisystem schreibbar?

findmnt

Später auch:

mount

⸻

32. Deine geführte Praxisaufgabe

Führe diese Aufgabe als Benutzer linus aus.

Aufgabe A: Dateien vorbereiten

cd ~/linux-kurs/einheit-02
echo "Öffentliche Information" > dateien/oeffentlich.txt
echo "Interne Information" > dateien/intern.txt
echo "Private Information" > dateien/privat.txt

Aufgabe B: Rechte setzen

chmod 644 dateien/oeffentlich.txt
chmod 640 dateien/intern.txt
chmod 600 dateien/privat.txt

Aufgabe C: Auswertung

ls -l dateien

Erkläre anschließend jede Datei:

Wer darf lesen?
Wer darf schreiben?
Wer darf ausführen?

⸻

33. Eigenständige Übung

Setze folgende Anforderungen um, ohne direkt auf die Lösung zu schauen.

Datei 1: dokumentation.txt

Anforderungen:

* Besitzer darf lesen und schreiben.
* Gruppe darf lesen.
* Andere dürfen lesen.

Datei 2: passwortliste.txt

Anforderungen:

* Nur Besitzer darf lesen und schreiben.
* Sonst niemand.

Datei 3: wartung.sh

Anforderungen:

* Besitzer darf alles.
* Gruppe darf lesen und ausführen.
* Andere haben keine Rechte.

Datei 4: webinhalt.txt

Anforderungen:

* Besitzer darf lesen und schreiben.
* Gruppe und andere dürfen nur lesen.

Lösungen

chmod 644 dokumentation.txt
chmod 600 passwortliste.txt
chmod 750 wartung.sh
chmod 644 webinhalt.txt

⸻

34. Fortgeschrittene Challenge

Erstelle:

mkdir -p tests/teamordner
touch tests/teamordner/{planung.txt,status.txt}

Setze:

chmod 750 tests/teamordner
chmod 640 tests/teamordner/planung.txt
chmod 664 tests/teamordner/status.txt

Analysiere:

1. Darf der Besitzer den Ordner betreten?
2. Darf die Gruppe den Ordner betreten?
3. Darf ein anderer Benutzer den Ordner betreten?
4. Wer darf planung.txt verändern?
5. Wer darf status.txt verändern?
6. Kann ein Gruppenmitglied eine Datei im Verzeichnis neu anlegen?
7. Welches Recht fehlt der Gruppe dafür?

Antwort zu Frage 7:

Das Schreibrecht w am Verzeichnis.

⸻

35. Wissenstest

Beantworte diese Fragen ohne nachzusehen:

1. Was ist eine UID?
2. Was ist eine GID?
3. Was ist der Unterschied zwischen primärer und sekundärer Gruppe?
4. Was bedeutet rwxr-x---?
5. Welche oktale Zahl entspricht rw-r-----?
6. Welche Rechte setzt chmod 750?
7. Warum braucht ein Verzeichnis das x-Recht?
8. Warum kann eine schreibgeschützte Datei eventuell trotzdem gelöscht werden?
9. Was verändert chown?
10. Was verändert chgrp?
11. Was bewirkt umask 077 bei neuen Dateien?
12. Warum funktioniert bash script.sh möglicherweise ohne Ausführungsrecht?
13. Was zeigt ls -ld im Gegensatz zu ls -l verzeichnis?
14. Warum sollte man usermod -aG statt nur usermod -G verwenden?
15. Welcher Befehl zeigt die Berechtigungen aller Bestandteile eines Pfades?

⸻

36. Lexikoneintrag

Benutzer

Ein Linux-Benutzer ist eine Sicherheitsidentität, unter der Prozesse ausgeführt und Dateien verwaltet werden. Intern wird ein Benutzer über seine UID identifiziert.

Gruppe

Eine Gruppe fasst mehrere Benutzer zusammen und ermöglicht gemeinsame Berechtigungen. Gruppen werden intern über eine GID identifiziert.

Besitzer und Gruppe

Jede Datei besitzt einen Besitzer und eine zugewiesene Gruppe.

ls -l datei

zeigt beide an.

Berechtigungskategorien

u = Besitzer
g = Gruppe
o = andere Benutzer

Rechte

r = lesen
w = schreiben
x = ausführen beziehungsweise Verzeichnis betreten

Oktale Werte

r = 4
w = 2
x = 1

Beispiele:

600 = rw-------
640 = rw-r-----
644 = rw-r--r--
700 = rwx------
750 = rwxr-x---
755 = rwxr-xr-x

Wichtige Befehle

whoami                # aktuellen Benutzer anzeigen
id                    # UID, GID und Gruppen anzeigen
groups                # Gruppenmitgliedschaften anzeigen
getent passwd USER    # Benutzerdaten anzeigen
getent group GRUPPE   # Gruppendaten anzeigen
ls -l                 # Dateirechte anzeigen
ls -ld VERZEICHNIS    # Rechte des Verzeichnisses selbst anzeigen
chmod                 # Berechtigungen ändern
chown                 # Besitzer ändern
chgrp                 # Gruppe ändern
umask                  # Standardmaske anzeigen oder setzen
namei -l PFAD         # Rechte aller Pfadbestandteile prüfen

⸻

Deine nächste Abgabe

Führe diese Befehle aus:

cd ~/linux-kurs/einheit-02
umask
touch tests/rechte-test.txt
mkdir -p tests/rechte-ordner
ls -ld tests/rechte-test.txt tests/rechte-ordner
chmod 640 tests/rechte-test.txt
chmod 750 tests/rechte-ordner
ls -ld tests/rechte-test.txt tests/rechte-ordner
chgrp users tests/rechte-test.txt
ls -l tests/rechte-test.txt
namei -l ~/linux-kurs/einheit-02/tests/rechte-test.txt

Schicke mir anschließend die Ausgabe und beantworte:

1. Welche Rechte hatte die Datei direkt nach touch?
2. Welche Rechte hatte das Verzeichnis direkt nach mkdir?
3. Welche umask verwendest du?
4. Was bedeutet 640?
5. Was bedeutet 750 bei einem Verzeichnis?
6. Warum konntest du die Gruppe auf users ändern?
7. Was zeigt namei -l, das ein normales ls -l nicht vollständig zeigt?
