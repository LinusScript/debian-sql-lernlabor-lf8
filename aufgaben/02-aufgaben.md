# Aufgaben zu Kapitel 02

Kapitel: `kapitel/02-benutzer-gruppen-berechtigungen.md`

## Ziel

Ich verstehe Benutzer, Gruppen, Besitzer und Berechtigungen unter Linux.

## Aufgabe 1: Eigenen Benutzer prüfen

Führe aus:

```bash
whoami
id
groups
getent passwd "$USER"
getent group "$USER"
```

Notiere:

- Wie heißt dein Benutzer?
- Welche UID hast du?
- Welche primäre Gruppe hast du?
- In welchen weiteren Gruppen bist du?

## Aufgabe 2: Wichtige Kontodateien ansehen

Führe aus:

```bash
cat /etc/passwd
cat /etc/group
ls -l /etc/passwd /etc/shadow /etc/group
```

Wichtig: Wenn `cat /etc/shadow` als normaler Benutzer nicht funktioniert, ist
das korrekt.

Notiere:

- Warum ist `/etc/passwd` lesbar?
- Warum ist `/etc/shadow` geschützt?

## Aufgabe 3: Übungsordner erstellen

Erstelle einen Übungsbereich:

```bash
mkdir -p ~/linux-kurs/einheit-02/{dateien,skripte,tests}
cd ~/linux-kurs/einheit-02
```

Erstelle Dateien:

```bash
touch dateien/bericht.txt
touch tests/datei1.txt tests/datei2.txt
touch skripte/test.sh
```

Prüfe:

```bash
ls -l dateien/bericht.txt
ls -l tests/
ls -l skripte/test.sh
```

## Aufgabe 4: Rechte ändern

Übe symbolische Rechte:

```bash
echo "Vertraulicher Bericht" > dateien/vertraulich.txt
chmod u=rw,g=r,o= dateien/vertraulich.txt
ls -l dateien/vertraulich.txt
```

Übe oktale Rechte:

```bash
chmod 644 dateien/bericht.txt
chmod 600 dateien/vertraulich.txt
chmod 755 skripte/test.sh
chmod 700 tests
ls -l dateien/
ls -ld tests
ls -l skripte/
```

## Aufgabe 5: Rechte erklären

Erkläre in `notizen/eigene-notizen.md`:

- Was bedeutet `r` bei Dateien?
- Was bedeutet `w` bei Dateien?
- Was bedeutet `x` bei Dateien?
- Was bedeutet `x` bei Verzeichnissen?
- Warum hängt das Löschen einer Datei stark vom übergeordneten Verzeichnis ab?

## Mini-Test

Erkläre diese Rechte:

```text
644
600
755
750
700
```

