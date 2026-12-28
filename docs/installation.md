# Von Windows zu Arch

## 1. Fedora als Einstieg

Der erste Schritt war Fedora vom USB-Stick. Der Installer fand die SSD nicht. Schuld war der Speicher-Controller, der auf Intel RST stand.

Im BIOS (F2 beim Start) unter „Configuration“ den Controller von RST auf AHCI umstellen. Ein vorhandenes Windows startet danach nicht mehr ohne Weiteres, die Daten müssen also vorher gesichert sein.

Fedora lief, die Oberfläche war mir aber zu nah an Apple. Ich wollte jedes Detail selbst einstellen können, von den Farben bis zur Menüleiste.

## 2. Aufteilung für Arch

| Partition | Größe | Zweck |
|---|---|---|
| 1 | 512 MB | EFI-Partition, eingehängt unter `/efi` |
| 2 | 1 GB | `/boot` |
| 3 | 8 GB | Auslagerungsspeicher |
| 4 | Rest | btrfs mit Subvolumes |

Nach der Installation lohnt ein Blick in `/etc/fstab`. Bei mir zeigten alle Einträge auf das Subvolume `@`, statt auf ihr jeweils eigenes.

## 3. Bootloader

systemd-boot liegt auf der EFI-Partition. Eigentlich darf der Kernel auf einer eigenen `/boot`-Partition liegen, auf diesem Laptop fand der Bootloader ihn dort aber nicht. Die Lösung steht unter [Probleme](probleme.md#der-laptop-startet-nach-einem-update-nicht-mehr).

Ein Beispiel für den Starteintrag liegt in [`system/arch.conf.beispiel`](../system/arch.conf.beispiel).

## 4. Oberfläche

Die Grundlage ist LARBS, ein Skript, das den Fenstermanager dwm mit vielen kleinen Programmen einrichtet. KDE Plasma und die grafische Anmeldung SDDM waren zeitweise auch installiert, beides habe ich später entfernt. Übrig blieb: Anmeldung auf der ersten Konsole, `startx`, dwm.

## 5. Aufräumen

Zum Schluss habe ich entfernt, was ich nur zum Ausprobieren installiert hatte: weitere Fenstermanager, eine zweite Leiste, ein zweites Terminal, alte Compiler. Verwaiste Pakete zeigt `pacman -Qdtq`.
