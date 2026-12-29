# SmartEmoteWheel

[![CurseForge](https://img.shields.io/badge/CurseForge-SmartEmoteWheel-F16436?logo=curseforge&logoColor=white)](https://www.curseforge.com/wow/addons/smartemotewheel) [![GitHub Release](https://img.shields.io/github/v/release/PapaDerNerd/SmartEmoteWheel)](https://github.com/PapaDerNerd/SmartEmoteWheel/releases/latest)

**Kontextabhängiges Emote- und Spruch-Rad für WoW: Forever** (Interface 16001)

Ein Tastendruck öffnet ein Rad mit 8 Slots. Welche Emotes und Sprüche darauf liegen, hängt davon ab, was du gerade machst: Handeln, Kämpfen, Dungeon, Reiten, Angeln, Stadt-RP … Die Sprüche passen sich deinem Volk und Geschlecht an – ein Ork klingt anders als ein Gnom.

*English version below.*

<p align="center">
  <img src="screenshots/wheel.png" alt="Das Rad mit Vorschau des Spruchs" width="360">
  <img src="screenshots/wheel-warcry.png" alt="Kriegsruf mit Sprechblase im Spiel" width="460">
</p>

<p align="center">
  <img src="screenshots/options.png" alt="Optionen-Fenster: Kontexte, Slots, Bearbeitung und Symbol-Raster" width="820">
</p>

---

## Funktionen

- **Radial-Menü mit 8 Slots**, öffnet am Mauszeiger oder an fester Position
- **10 Kontexte, automatisch erkannt:** Handel, Tot/Geist, PvP/Arena, Dungeon/Raid, Kampf, Gruppe (Welt), Reiten/Reise, Berufe/Angeln, Stadt/RP, Welt
- **Völker-Sprüche:** zufällige Zeilen passend zu Volk und Geschlecht (Gruß, Witz, Kriegsruf, Hilfe, Heilung, OOM, Jubel, Abschied)
- **34 eigene Icons** im RPG-Stil plus über 80 Standard-Icons aus dem Spiel
- **Optionen-Fenster:**
  - Kontexte als Liste, alle 8 Slots auf einen Blick
  - Slots per Ziehen sortieren
  - Emote- und Voice-Auswahllisten
  - Symbol-Raster mit Kategorien und Suche
  - Chat-Kanal pro Slot (Gruppe/Raid, /sagen, auf Ziel)
  - Änderungen gelten sofort
- **Tastenbelegung** direkt in den Optionen oder über *ESC → Tastaturbelegung*
- **Chat-Cooldown** gegen versehentliches Spammen
- **Halten & Loslassen** oder Klick, dazu **Zahlentasten 1–8**
- **Controller-Steuerung:** Stick wählt den Slot, A löst aus, B schließt, LB/RB blättern
- **16 Slots pro Kontext** auf zwei Seiten (Mausrad am Rad)
- **Mehrere Sprüche pro Slot** (mit `##` trennen) und **Platzhalter** wie `%t` (Ziel) oder `%z` (Zone)
- **Klassen-Sprüche** für alle 9 Klassen
- **Eigene Kontexte** (Zone, Ziel, Auktionshaus, Bank, Briefkasten, Händler)
- **Charakter-Profile**, **automatische Reaktionen** (Stufenaufstieg, Handel, Rez, Duell …), **Makro-Slots**
- **Profile teilen** per Export-/Import-Code
- **Deutsch und Englisch:** automatisch nach Spiel-Client, umschaltbar in den Optionen oder mit `/sew lang de|en|auto`

## Installation

**Am einfachsten über [CurseForge](https://www.curseforge.com/wow/addons/smartemotewheel):** Mit der CurseForge-App wird das Addon automatisch installiert und aktuell gehalten.

Oder von Hand:

1. Neuestes Release-ZIP unter [Releases](../../releases) herunterladen.
2. Den Ordner `SmartEmoteWheel` entpacken nach
   `…\_forever_\Interface\AddOns\`
3. Spiel starten (oder `/reload`).

Die Ordnerstruktur muss so aussehen:

```
Interface\AddOns\SmartEmoteWheel\SmartEmoteWheel.toc
Interface\AddOns\SmartEmoteWheel\Icons\sew_attack.tga
…
```

## Bedienung

| Aktion | So geht's |
|---|---|
| Rad öffnen/schließen | belegte Taste oder `/sew` |
| Slot auslösen | Linksklick auf den Slot |
| Rad schließen ohne Auslösen | Taste nochmal, ESC |
| Optionen | Knopf oben am Rad oder `/sew config` |
| Taste belegen | Optionen → Knopf „Taste“ unten rechts → gewünschte Taste drücken, oder *ESC → Optionen → Tastaturbelegung → Addons → SmartEmoteWheel* |
| **Controller** | Pad-Knopf wie oben belegen · Stick zeigt auf Slot · **A** auslösen · **B** schließen · **LB/RB** Seite wechseln (Gamepad muss in *ESC → Optionen → Gamepad* aktiv sein) |

## Befehle

| Befehl | Wirkung |
|---|---|
| `/sew` | Rad öffnen/schließen |
| `/sew config` | Optionen-Fenster |
| `/sew pin` | Rad-Position fixieren an/aus |
| `/sew resetpos` | Rad-Position zurücksetzen |
| `/sew auto` | Kontext wieder automatisch erkennen |
| `/sew ctx <KONTEXT>` | Kontext fixieren, z. B. `/sew ctx CITY_RP` |
| `/sew voice` | Völker-Sprüche an/aus |
| `/sew testvoice <KAT>` | Spruch testen (nur lokal), z. B. `/sew testvoice JOKE` |
| `/sew lang de\|en\|auto` | Sprache festlegen (danach `/reload`) |
| `/sew hold` | Halten & Loslassen an/aus |
| `/sew pad` | Controller-Steuerung an/aus (`/sew pad left` / `right` = Stick wählen) |
| `/sew help` | Hilfe |

Kontext-Schlüssel: `TRADE`, `DEAD`, `PVP`, `DUNGEON`, `COMBAT`, `GROUP_OUTDOOR`, `MOUNTED`, `FISHING_CRAFT`, `CITY_RP`, `WORLD`

## Platzhalter

In Chat-Texten und Makros: `%t` Ziel (ohne Ziel: „Freund“), `%n` dein Name, `%z` Zone, `%s` Gebiet, `%c` Klasse, `%r` Volk, `%l` Stufe, `%g` Gilde. Beispiel: `Danke, %t! ## Vielen Dank, %t!`

## Kontext-Erkennung (Priorität)

1. **Handel** – Handelsfenster offen
2. **Tot / Geist**
3. **PvP / Arena** bzw. **Dungeon / Raid** – in einer Instanz
4. **Kampf**
5. **Eigene Kontexte** – in der Reihenfolge, in der du sie angelegt hast
6. **Gruppe (Welt)** – in einer Gruppe
7. **Reiten / Reise** – beritten
8. **Berufe / Angeln** – Berufsfenster offen oder Angel ausgerüstet
9. **Stadt / RP** – in einem Erholungsgebiet (Stadt, Gasthaus)
10. **Welt** – alles andere

## Eigene Icons

Eigene Grafiken als **64×64 TGA (32 Bit, unkomprimiert)** in den Ordner `Icons\` legen und im Optionen-Fenster als Pfad eintragen (ohne Endung):

```
Interface\AddOns\SmartEmoteWheel\Icons\mein_icon
```

JPEG und PNG kann der Client nicht laden.

## Einstellungen

Gespeichert in `WTF\Account\<ACCOUNT>\SavedVariables\SmartEmoteWheel.lua` (`SmartEmoteWheelDB`).
„Kontext Standard“ bzw. „Slot Standard“ im Optionen-Fenster setzen einzelne Bereiche zurück.

## Entwicklung

- `Locale.lua` – Übersetzungen (Deutsch → Englisch)
- `Voices.lua` – Völker-/Geschlechts-Sprüche (Deutsch)
- `VoicesEN.lua` – Völker-Sprüche (Englisch)
- `Contexts.lua` – Icon-Liste, Standard-Profile, Kontext-Erkennung
- `VoicesClass.lua` – Klassen-Sprüche (DE/EN)
- `Core.lua` – Laden, Chat-Versand, Platzhalter, Makros, Slash-Befehle
- `Auto.lua` – automatische Reaktionen
- `Share.lua` – Export/Import von Profilen
- `WheelUI.lua` – das Rad, Tastenbelegung
- `ConfigUI.lua` – Optionen-Fenster
- `Bindings.xml` – Tastenbelegungs-Eintrag (bewusst **nicht** in der .toc)
- `sync.example.bat` – kopiert den Entwicklungsordner ins AddOns-Verzeichnis (als `sync.bat` kopieren und Pfad eintragen)

Lua-Dateien bitte als **UTF-8** speichern, sonst werden Umlaute im Spiel falsch angezeigt.

---

## English

**Context-aware emote and voice-line wheel for WoW: Forever** (interface 16001).

Press a key to open an 8-slot radial menu. The slots change with what you're doing: trading, dead, PvP, dungeon, combat, group, mounted, crafting/fishing, city RP, or out in the world. Optional voice lines are picked to match your character's race and gender. The addon is available in **English and German**: it follows your game client automatically, or you can switch it in the options or with `/sew lang en|de|auto`.

**Install:** get it on [CurseForge](https://www.curseforge.com/wow/addons/smartemotewheel) (the CurseForge app installs and updates it for you), or download the latest release ZIP and extract the `SmartEmoteWheel` folder into `…\_forever_\Interface\AddOns\`.

**Use:**
- Bind a key in the options window (`/sew config` → "Key" button) or under *ESC → Key Bindings → AddOns*.
- The key opens and closes the wheel. Left-click a slot to fire it.
- Optional: hold & release, number keys 1–8, a second page (16 slots), placeholders like `%t` (target), several lines per slot (`##`), class lines, custom contexts, per-character profiles, automatic reactions, macro slots and profile sharing.
- **Controller:** bind a pad button the same way, point the stick at a slot, **A** fires, **B** closes, **LB/RB** switch pages (`/sew pad` toggles it).
- `/sew help` lists all commands.

**Custom icons:** 64×64 TGA (32-bit, uncompressed) in `Icons\`, referenced without the file extension.

## Lizenz / License

GNU General Public License v3.0 – siehe [LICENSE](LICENSE).
