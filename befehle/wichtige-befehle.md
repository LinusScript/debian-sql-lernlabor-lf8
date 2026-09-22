# Wichtige Linux-Befehle

Diese Datei ist mein einfaches Nachschlagewerk.

## Systeminformationen

```bash
whoami
id
groups
hostname
hostnamectl
cat /etc/os-release
uname -r
uname -m
uname -a
uptime
systemd-detect-virt
echo "$SHELL"
ps -p $$ -o pid,ppid,comm,args
```

## Navigation

```bash
pwd
ls
ls -l
ls -la
ls -lah
cd /
cd ~
cd /pfad/zum/ordner
```

## Dateien und Ordner

```bash
mkdir ordner
mkdir -p pfad/zum/ordner
touch datei.txt
cat datei.txt
echo "Text" > datei.txt
echo "Mehr Text" >> datei.txt
```

## Benutzer und Gruppen

```bash
whoami
id
id linus
groups
groups linus
getent passwd
getent passwd linus
getent group
getent group linus
```

## Wichtige Kontodateien

```bash
cat /etc/passwd
cat /etc/group
ls -l /etc/passwd /etc/shadow /etc/group
```

## Berechtigungen

```bash
ls -l
ls -ld ordner
chmod u+x script.sh
chmod g-w datei.txt
chmod o-rwx datei.txt
chmod u=rw,g=r,o= datei.txt
chmod 644 datei.txt
chmod 600 geheim.txt
chmod 755 script.sh
chmod 700 privater-ordner
```

## Git

```bash
git status
git add .
git commit -m "Nachricht"
git push
git pull
```

