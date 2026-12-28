# Oberfläche

dwm ist ein Fenstermanager, den man über seinen Quelltext einstellt. Jede Änderung in `config.h` wird neu übersetzt.

## Aussehen

- Die Leiste liegt mit 8 Pixeln Abstand zum Rand (`vertpad` und `sidepad`) wie eine schwebende Karte über dem Hintergrund.
- picom rundet die Ecken ab und legt Schatten und Unschärfe darunter. Damit das auch für die Leiste gilt, darf `window_type = 'dock'` in keiner Ausschlussliste stehen.
- pywal leitet die Farben aus dem Hintergrundbild ab. Terminal, Leiste und Menü passen dadurch immer zusammen.
- Schrift ist JetBrains Mono Nerd Font, daraus kommen auch die Symbole in der Leiste.

## Klickbare Leiste

Jeder Block der [Leiste](../leiste) reagiert auf Klick und Mausrad. Vor jedem Block steht ein unsichtbares Zeichen mit seiner Signalnummer. dwm merkt sich beim Zeichnen, wo ein Block beginnt, und meldet Klicks an das passende Skript.

## Tastenkürzel

Super ist die Windows-Taste.

| Tasten | Öffnet |
|---|---|
| Super + C | VS Code |
| Super + E | Xournal++ für handschriftliche Notizen |
| Super + N | Musik |
| Super + M | btop, die Systemübersicht |
| Super + P | FeatherPad |
| Super + ` | Zwischenablage mit Verlauf (CopyQ) |
| Super + Umschalt + R | Dateien (Thunar) |
| Super + Umschalt + D | Passwörter (Bitwarden) |
| Super + Umschalt + S | Bildschirmfoto |
| Super + F5 | Farben neu laden |

Helligkeitstasten steuern brightnessctl, Medientasten playerctl. Die Tastatur ist auf Schweizerdeutsch eingestellt (`setxkbmap ch`).

## Offen geblieben

- GTK- und Qt-Programme an die Farben anpassen
- Benachrichtigungen (dunst) und Menü (dmenu) gestalten
- Startbild mit Plymouth
