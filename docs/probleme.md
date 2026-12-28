# Probleme und Lösungen

## Der Laptop startet nach einem Update nicht mehr

**Beobachtung:** Nach der Einrichtung von LARBS passten Kernel und Module nicht mehr zusammen, der Start brach ab.

**Ursache:** Das BIOS dieses Laptops gibt eine getrennte `/boot`-Partition nicht richtig an systemd-boot weiter. Gestartet wurde deshalb immer die Kopie auf der EFI-Partition, und die blieb beim Update auf dem alten Stand.

**Lösung:** Einmal vom USB-Stick starten, die Partitionen einhängen und Kernel, Initramfs und Microcode von Hand nach `/efi` kopieren. Damit es nicht wieder passiert, erledigt das seitdem ein Pacman-Hook: [`95-efi-sync.hook`](../system/95-efi-sync.hook) mit dem Skript [`efi-sync`](../system/efi-sync).

```sh
sudo install -Dm755 system/efi-sync /usr/local/bin/efi-sync
sudo install -Dm644 system/95-efi-sync.hook /etc/pacman.d/hooks/95-efi-sync.hook
sudo efi-sync   # einmal von Hand prüfen
```

## Das Bild flackert, der Kernel stürzt ab

**Beobachtung:** Das Display flackert, dazu kommen Abstürze des Kernels.

**Ursache:** Panel Self Refresh, eine Stromsparfunktion des Displays, machte mit der Intel-Grafik dieses Laptops (Ice Lake) Ärger.

**Lösung:** Die Funktion in den Startoptionen abschalten: `i915.enable_psr=0`.

In meinen Notizen steht zusätzlich `i915.hpd_poll_disable=1`. In der Parameterliste des Treibers kommt diese Option nicht vor, gewirkt hat also vermutlich nur die erste.

## Pixelfehler, wenn man den Deckel bewegt

**Beobachtung:** Bildrauschen, sobald sich der Deckel bewegt, auch schon im BIOS.

**Ursache:** Kein Fehler von Linux. Wenn das BIOS ihn zeigt, liegt er in der Hardware. Nach einem früheren Wasserschaden war der Displayanschluss auf der Hauptplatine korrodiert, ein neues Kabel half nicht.

**Stand:** Irgendwann blieb das Display ganz schwarz. Als Nächstes würde ich es abstecken und nur mit externem Monitor starten.

## Die Sitzung startet nicht neu

**Beobachtung:** Abstürze beim Neustart der Sitzung.

**Ursache:** Die Hardware-Uhr ging um Jahre falsch. Das war zumindest ein Teil des Problems.

**Lösung:** `timedatectl set-ntp true`, danach mit `timedatectl` prüfen. Seitdem schaue ich bei merkwürdigen Fehlern zuerst auf die Uhr.

## Kein Ton

**Beobachtung:** PipeWire startet nicht.

**Ursache:** Eine liegen gebliebene Sperrdatei.

**Lösung:** Sperrdatei löschen und die Dienste des Benutzers neu starten:

```sh
systemctl --user stop pipewire.socket pipewire wireplumber
rm -f "$XDG_RUNTIME_DIR"/pipewire-0*.lock
systemctl --user start pipewire.socket pipewire wireplumber
```

## Falsche Farben in der Leiste nach dem Anmelden

**Ursache:** In `.xprofile` lief `xrdb` im Hintergrund. dwm war schneller und las noch die alten Farben.

**Lösung:** `xrdb` ohne `&` aufrufen, damit dwm wartet.

## Outlook-Kalender in Thunderbird

Nicht gelöst. Microsoft lässt CalDAV für private Konten nicht zu, und der Umweg über DAVMail scheiterte an der Anmeldung. Übrig bleibt ein Kalender-Link, der nur lesen kann.
