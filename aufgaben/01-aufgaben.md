# Aufgaben zu Kapitel 01

Kapitel: `kapitel/01-linux-verstehen-und-system-erkunden.md`

## Ziel

Ich lerne die Grundlagen von Linux kennen, verstehe wichtige Begriffe wie Kernel, Distribution, Shell und Terminal und übe grundlegende Befehle, um mein System zu erkunden. Dies ist der erste Schritt, um später ein Linux-Experte zu werden.

## Aufgabe 1: Begriffe verstehen

Schreibe in `notizen/eigene-notizen.md` in einfachen Worten auf:

- **Was ist der Linux-Kernel?**  
  (Tipp: Der Kernel ist das Herzstück von Linux. Er steuert die Hardware und sorgt dafür, dass Programme laufen können.)
  
- **Was ist Debian?**  
  (Tipp: Debian ist eine Linux-Distribution, also eine Sammlung von Software, die auf dem Linux-Kernel basiert.)

- **Was ist eine Shell?**  
  (Tipp: Die Shell ist ein Programm, das deine Befehle entgegennimmt und sie ausführt.)

- **Was ist ein Terminal?**  
  (Tipp: Das Terminal ist das Fenster, in dem du mit der Shell arbeitest.)

- **Was ist der Unterschied zwischen `/`, `root` und `/root`?**  
  (Tipp: `/` ist das oberste Verzeichnis, `root` ist der Administrator, und `/root` ist das persönliche Verzeichnis des Administrators.)

## Aufgabe 2: Systeminformationen anzeigen

Führe die folgenden Befehle einzeln aus und schreibe in `notizen/eigene-notizen.md` auf, was du dabei über dein System lernst. Nutze die Hinweise, um die Befehle besser zu verstehen:

```bash
whoami
```
(Tipp: Zeigt an, welcher Benutzer gerade angemeldet ist.)

```bash
id
```
(Tipp: Zeigt deine Benutzer-ID und Gruppen an.)

```bash
hostname
```
(Tipp: Zeigt den Namen deines Computers im Netzwerk.)

```bash
hostnamectl
```
(Tipp: Zeigt detaillierte Informationen über dein System, wie Betriebssystem und Kernel-Version.)

```bash
cat /etc/os-release
```
(Tipp: Zeigt, welche Linux-Distribution du verwendest.)

```bash
uname -r
Test```
(Tipp: Zeigt die Version des Linux-Kernels.)

```bash
uname -m
```
(Tipp: Zeigt, ob dein System 32-Bit oder 64-Bit ist.)

```bash
uptime
```
(Tipp: Zeigt, wie lange dein System schon läuft.)

```bash
systemd-detect-virt
```
(Tipp: Zeigt an, ob dein System in einer virtuellen Maschine läuft.)

```bash
echo "$SHELL"
```
(Tipp: Zeigt, welche Shell du gerade benutzt.)

```bash
ps -p $$ -o pid,ppid,comm,args
```
(Tipp: Zeigt Informationen über die aktuelle Shell und ihren Prozess.)# Aufgaben zu Kapitel 01

Kapitel: `kapitel/01-linux-verstehen-und-system-erkunden.md`

## Ziel

Ich verstehe, was Linux, Debian, Kernel, Shell und Terminal bedeuten. Außerdem
kann ich mein eigenes System mit einfachen Befehlen erkunden.

## Aufgabe 1: Begriffe verstehen

Schreibe in `notizen/eigene-notizen.md` kurz in eigenen Worten:

- Was ist der Linux-Kernel?
- Was ist Debian?
- Was ist eine Shell?
- Was ist ein Terminal?
- Was ist der Unterschied zwischen `/`, `root` und `/root`?

## Aufgabe 2: Systeminformationen anzeigen

Führe diese Befehle einzeln aus:

```bash
whoami
id
hostname
hostnamectl
cat /etc/os-release
uname -r
uname -m
uptime
systemd-detect-virt
echo "$SHELL"
ps -p $$ -o pid,ppid,comm,args
```

Notiere in `notizen/eigene-notizen.md`, was du dabei über dein System gelernt
hast.

## Aufgabe 3: Im Dateisystem bewegen

Übe diese Befehle:

```bash
pwd
ls
ls -l
ls -la
ls -lah
cd /
cd /home
cd ~
```

Schreibe danach auf:

- Was zeigt `pwd`?
- Was ist der Unterschied zwischen `ls`, `ls -l` und `ls -la`?
- Was bedeutet `~`?

## Aufgabe 4: Wichtige Ordner ansehen

Sieh dir diese Verzeichnisse an:

```bash
ls /
ls /home
ls /etc
ls /var
ls /tmp
ls /proc
ls /dev
```

Notiere kurz, wofür diese Ordner ungefähr da sind.

## Mini-Test

Beantworte ohne nachzuschauen:

- Ist Linux eine Distribution oder ein Kernel?
- Ist Debian eine Distribution oder eine Shell?
- Interpretiert das Terminal oder die Shell deine Befehle?
- Warum sollte man nicht dauerhaft als `root` arbeiten?

