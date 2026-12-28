#!/bin/sh
# Prüft die Skripte mit nachgestellten Programmen und Messwerten, also auch ohne PipeWire, Akku oder Display.
set -u
hier=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fehler=0

# erwarte <Name> <Text, der vorkommen soll> <Ausgabe>
erwarte() {
	case "$3" in
		*"$2"*) printf 'in Ordnung  %s\n' "$1" ;;
		*) printf 'FEHLER      %s: „%s“ statt „%s“\n' "$1" "$3" "$2"; fehler=1 ;;
	esac
}
# attrappe <Programm> <Inhalt>
attrappe() { printf '#!/bin/sh\n%s\n' "$2" > "$tmp/bin/$1"; chmod +x "$tmp/bin/$1"; }

mkdir -p "$tmp/bin" "$tmp/akku" "$tmp/netz/wlan0" "$tmp/boot" "$tmp/efi"
PATH=$tmp/bin:$PATH
export PATH XDG_RUNTIME_DIR="$tmp" XDG_CACHE_HOME="$tmp/cache" PROTOKOLL="$tmp/protokoll"

# Lautstärke
# shellcheck disable=SC2016 # wird erst in der Attrappe ausgewertet
attrappe wpctl 'echo "$*" >> "$PROTOKOLL"; [ "$1" = get-volume ] && cat "$PROTOKOLL.stand"; exit 0'
echo 'Volume: 0.45' > "$tmp/protokoll.stand"
erwarte 'Lautstärke' ' 45%' "$("$hier/leiste/sb-volume")"
BLOCK_BUTTON=4 "$hier/leiste/sb-volume" > /dev/null
erwarte 'Mausrad nach oben, Grenze 125 %' 'set-volume -l 1.25 @DEFAULT_AUDIO_SINK@ 5%+' "$(cat "$tmp/protokoll")"
echo 'Volume: 0.45 [MUTED]' > "$tmp/protokoll.stand"
erwarte 'stumm ohne Prozent' '||' "|$("$hier/leiste/sb-volume" | tr -cd '%')|"

# Helligkeit
# shellcheck disable=SC2016
attrappe brightnessctl 'if [ "$1" = -m ]; then echo "intel_backlight,backlight,600,$(cat "$PROTOKOLL.hell")%,12000"; else echo "$*" >> "$PROTOKOLL.licht"; fi'
echo 50 > "$tmp/protokoll.hell"
erwarte 'Helligkeit' ' 50%' "$("$hier/leiste/sb-brightness")"
echo 5 > "$tmp/protokoll.hell"
BLOCK_BUTTON=5 "$hier/leiste/sb-brightness" > /dev/null
erwarte 'nicht dunkler als 5 %' '||' "|$(cat "$tmp/protokoll.licht" 2>/dev/null)|"

# Akku
echo 83 > "$tmp/akku/capacity"; echo Discharging > "$tmp/akku/status"
erwarte 'Akku' ' 83%' "$(AKKU=$tmp/akku "$hier/leiste/sb-battery")"
erwarte 'ohne Akku leer' '||' "|$(AKKU=$tmp/fehlt "$hier/leiste/sb-battery")|"

# Prozessor: 100 Takte seit dem letzten Aufruf, davon 75 im Leerlauf
echo 'cpu 100 0 100 800 0 0 0 0 0 0' > "$tmp/stat"; PROC_STAT=$tmp/stat "$hier/leiste/sb-cpu" > /dev/null
echo 'cpu 115 0 110 875 0 0 0 0 0 0' > "$tmp/stat"
erwarte 'Prozessor' ' 25%' "$(PROC_STAT=$tmp/stat "$hier/leiste/sb-cpu")"

# Arbeitsspeicher: 8 GB, davon 5 GB verfügbar
printf 'MemTotal: 8388608 kB\nMemAvailable: 5242880 kB\n' > "$tmp/meminfo"
erwarte 'Arbeitsspeicher' ' 3.0 GB' "$(PROC_MEMINFO=$tmp/meminfo "$hier/leiste/sb-memory")"

# Netz
echo up > "$tmp/netz/wlan0/operstate"
printf 'Kopf\nKopf\n wlan0: 0000   56.  -54.  -256        0\n' > "$tmp/funk"
erwarte 'WLAN' ' 80%' "$(NETZ=$tmp/netz FUNK=$tmp/funk "$hier/leiste/sb-internet")"

# Musik
# shellcheck disable=SC2016
attrappe playerctl 'case "$1" in status) echo Playing ;; metadata) echo "Interpret – Titel" ;; esac'
erwarte 'Musik' 'Interpret – Titel' "$("$hier/leiste/sb-music")"

# Wetter: ohne Netz bleibt der letzte Stand
attrappe curl 'echo "☀️   +21°C"'
erwarte 'Wetter' '+21°C' "$(WETTER_ORT=Musterstadt "$hier/leiste/sb-forecast")"
attrappe curl 'exit 6'
erwarte 'Wetter ohne Netz' '+21°C' "$(WETTER_ORT=Musterstadt "$hier/leiste/sb-forecast")"
erwarte 'Uhr' ':' "$("$hier/leiste/sb-clock" 2>/dev/null)"

# Kernel auf die EFI-Partition
sync_lauf() { EFI_SYNC_QUELLE=$tmp/boot EFI_SYNC_ZIEL=$tmp/efi "$hier/system/efi-sync" 2>&1; }
attrappe mountpoint 'exit 1'
erwarte 'EFI-Partition fehlt' 'nicht eingehängt' "$(sync_lauf)"
attrappe mountpoint 'exit 0'
echo neu > "$tmp/boot/vmlinuz-linux"; echo neu > "$tmp/boot/initramfs-linux.img"; echo alt > "$tmp/efi/vmlinuz-linux"
erwarte 'Kernel kopiert' 'vmlinuz-linux kopiert' "$(sync_lauf)"
erwarte 'Inhalt stimmt' 'neu' "$(cat "$tmp/efi/vmlinuz-linux")"
erwarte 'zweiter Lauf tut nichts' '||' "|$(sync_lauf)|"
rm "$tmp/boot/initramfs-linux.img"
if sync_lauf > /dev/null; then erwarte 'Abbruch ohne Initramfs' 'Fehler' 'lief durch'; else erwarte 'Abbruch ohne Initramfs' '' ''; fi

exit "$fehler"
