# Arch Linux auf dem Laptop

Notizen, Skripte und gelöste Probleme aus meiner Zeit mit Arch Linux auf einem Lenovo IdeaPad C340.

Der Laptop war unter Windows langsam, und ich wollte Linux gründlich kennenlernen. Zuerst lief Fedora, danach habe ich Arch installiert, für mich der Mount Everest unter den Distributionen. Von April 2026 an war es mein Hauptsystem für Studium und Alltag, bis der Bildschirm des Laptops kaputtging. Seitdem ruht das Projekt.

## Das System

| | |
|---|---|
| Gerät | Lenovo IdeaPad C340, 2-in-1, Intel i5-1035G1, 8 GB RAM |
| Dateisystem | btrfs mit Subvolumes, Snapshots vor und nach jedem Update mit snapper und snap-pac |
| Start | systemd-boot, Anmeldung auf der Konsole, dann `startx` |
| Oberfläche | dwm aus [LARBS](https://larbs.xyz), Terminal st, Compositor picom, Farben aus dem Hintergrundbild mit pywal |
| Ton | PipeWire mit WirePlumber |
| Shell | zsh |

## Was hier liegt

- [`docs/installation.md`](docs/installation.md): der Weg von Windows zu Arch
- [`docs/probleme.md`](docs/probleme.md): was nicht funktioniert hat, woran es lag und wie ich es gelöst habe
- [`docs/oberflaeche.md`](docs/oberflaeche.md): dwm, Farben und Tastenkürzel
- [`leiste`](leiste): Skripte für die Statusleiste
- [`system`](system): Pacman-Hook, der den Kernel nach jedem Update auf die EFI-Partition kopiert

## Woher die Dateien stammen

Die Originale liegen auf dem defekten Laptop, ein Dotfiles-Repo hatte ich noch nicht angelegt. Im Dezember 2026 habe ich die Skripte deshalb mit Hilfe von KI (Claude) nach meinen Notizen neu geschrieben. Geprüft sind sie mit [`tests/leiste.sh`](tests/leiste.sh) und ShellCheck, auf dem Laptop selbst liefen diese Fassungen noch nicht.

Aufbau und Namen der Leistenskripte orientieren sich an LARBS von Luke Smith, der Code hier ist eigenständig.

## Was ich gelernt habe

Ein Linux-System besteht aus austauschbaren Teilen, und bei Arch setzt man sie selbst zusammen. Dadurch weiß ich heute, was zwischen Einschalten und Desktop passiert: Firmware, Bootloader, Initramfs, Dateisysteme, Dienste, Anmeldung, Fenstermanager. Die Installation lief nicht auf Anhieb, und gerade dabei habe ich am meisten gelernt.

## English summary

Notes, scripts and solved problems from running Arch Linux with dwm on a Lenovo IdeaPad C340, my main system from April 2026 until the laptop's screen broke. The originals are on the broken laptop, so I rewrote the scripts from my notes in December 2026 with the help of AI (Claude). They are tested with mock programs and ShellCheck, but not yet on the laptop itself.

## Lizenz

[MIT](LICENSE)
