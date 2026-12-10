# Mein Datenbank-Lernlabor für LF8

Für die erste Themenwoche in Lernfeld 8 habe ich mit einer eigenen Datenbankumgebung gearbeitet. Die gemeinsame Word-Abgabe beschreibt den Aufbau unserer Gruppe mit UniServer Zero und MySQL. Hier zeige ich ergänzend, was ich selbst mit Debian und MariaDB gemacht und geprüft habe.

## Einstieg für die Gruppenabgabe

**[Aufgabenpaket 3: Meine Datenbankumgebung einrichten und prüfen](sql-learning-lab/portfolio/AUFGABENPAKET-3.md)**

In diesem Nachweis steht, welche Umgebung ich verwendet habe, wie ich die Verbindung geprüft habe und was beim Anhalten und Neustarten passiert ist. Dort stehen auch die Befehle und die dokumentierten Ergebnisse.

- **Umgebung:** Debian 13 (Trixie) mit MariaDB 11.8.6. MariaDB speichert die Tabellen und führt die Datenbankbefehle aus.
- **Testdatenbank:** Ich habe eine kleine Datenbank angelegt, sie in der Liste der Datenbanken gefunden und anschließend wieder gelöscht.
- **Anhalten und Neustarten:** Während MariaDB angehalten war, scheiterte die Verbindung erwartungsgemäß. Nach dem Neustart konnte ich mich wieder verbinden und die Serverversion abfragen.
- **Verkaufsdaten:** Die vorbereiteten Daten ergaben neun Verkäufe und elf Verkaufspositionen. Bei zwei Verkäufen gab es jeweils zwei Positionen.

## Weitere Nachweise

- [Aufgabenpaket 4: Tabellen anlegen, Daten abfragen und Fehler prüfen](sql-learning-lab/aufgabenpaket-4/README.md)
- [Aufgabenpaket 5: Benutzer anlegen und ihre Zugriffe prüfen](sql-learning-lab/aufgabenpaket-5/README.md)

Diese Nachweise gehören zu meiner Übungsumgebung. Die Datenbanknamen in den jeweiligen Belegen zeigen, wo die Befehle ausgeführt wurden.

## Zum Nachlesen

- [So ist die Umgebung aufgebaut](docs/01-systemuebersicht.md)
- [So lässt sich die Umgebung einrichten](docs/02-installation-und-wiederaufbau.md)
- [Was die Werkzeuge im Browser machen](docs/03-weboberflaechen.md)
- [Wie ich Befehle und Ausgaben festhalte](docs/04-terminal-und-protokollierung.md)
- [Wie ich bei Problemen vorgehe](docs/05-fehlerbehebung.md)
- [Übersicht über das Lernlabor und seine Dateien](sql-learning-lab/README.md)
