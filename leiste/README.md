# Statusleiste

Kleine Shell-Skripte für [dwmblocks](https://github.com/LukeSmithxyz/dwmblocks). Jedes gibt eine Zeile aus. Klick und Mausrad kommen über die Variable `BLOCK_BUTTON` an: 1 ist die linke Taste, 4 und 5 sind das Mausrad.

| Skript | Zeigt | Bedienung |
|---|---|---|
| `sb-forecast` | Wetter | |
| `sb-music` | laufender Titel | Klick: Pause, Rad: vor und zurück |
| `sb-cpu` | Auslastung | |
| `sb-memory` | belegter Arbeitsspeicher | |
| `sb-brightness` | Helligkeit | Rad: 5-Prozent-Schritte |
| `sb-volume` | Lautstärke | Klick: stumm, Rad: 5-Prozent-Schritte bis 125 % |
| `sb-internet` | WLAN oder Kabel | |
| `sb-battery` | Akku | |
| `sb-clock` | Datum und Uhrzeit | |

Die Zeichen am Anfang sind Symbole aus einer [Nerd Font](https://www.nerdfonts.com). Hier auf GitHub erscheinen sie als leere Kästchen.

## Einbinden

Skripte nach `~/.local/bin/statusbar` legen und in `config.h` von dwmblocks eintragen. Die dritte Spalte ist der Abstand in Sekunden, die vierte das Signal für eine sofortige Aktualisierung.

```c
static const Block blocks[] = {
	/* Symbol  Befehl          Sekunden  Signal */
	{ "",      "sb-forecast",      1800,     5 },
	{ "",      "sb-music",           10,    11 },
	{ "",      "sb-cpu",             10,    18 },
	{ "",      "sb-memory",          10,    14 },
	{ "",      "sb-brightness",       0,    13 },
	{ "",      "sb-volume",           0,    10 },
	{ "",      "sb-internet",         5,     4 },
	{ "",      "sb-battery",         30,     3 },
	{ "",      "sb-clock",           30,     1 },
};
```

Lautstärke und Helligkeit haben keinen Zeitabstand. Sie werden nur aktualisiert, wenn sich etwas ändert, zum Beispiel nach einer Taste mit `pkill -RTMIN+10 dwmblocks`.
