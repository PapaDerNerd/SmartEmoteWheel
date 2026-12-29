# Changelog

## 1.1.0
- **Controller-Steuerung** für das Gamepad von WoW: Forever (XInput, Xbox/PlayStation)
  - Stick in eine Richtung = Slot wählen (8 Richtungen = 8 Slots), **A** = auslösen, **B** = schließen
  - **LB/RB** oder Steuerkreuz links/rechts = Seite 1/2
  - Taste fürs Rad direkt per Pad-Knopf belegen (auch Kombis mit LT/RT als Umschalter)
  - Funktioniert mit „Halten & Loslassen“: Knopf halten, Stick zeigen, loslassen
  - Optional: rechter oder linker Stick, Rad mittig öffnen, Schnell-Modus „Stick loslassen = auslösen“
  - Neuer Befehl `/sew pad` (an/aus) bzw. `/sew pad left|right`
- **Controller support** for the WoW: Forever gamepad: stick selects a slot, A fires, B closes, LB/RB change page, bind the wheel to a pad button

## 1.0.0
- **Halten & Loslassen** (optional): Taste halten, auf Slot zeigen, loslassen = auslösen
- **Zahlentasten 1–8** lösen Slots bei offenem Rad aus (außerhalb des Kampfes)
- **Zweite Seite:** 16 Slots pro Kontext, Wechsel per Mausrad am Rad; Seite 2 startet mit Winken, Verbeugen, Tanzen, Lachen, Prost, Danke, Nein, Weinen
- **Mehrere Sprüche pro Slot:** Varianten mit `##` trennen, es wird zufällig gewählt
- **Platzhalter:** `%t` Ziel, `%n` Name, `%z` Zone, `%s` Gebiet, `%c` Klasse, `%r` Volk, `%l` Stufe, `%g` Gilde
- **Klassen-Sprüche** (DE/EN) für alle 9 Klassen, mischen sich unter die Völker-Sprüche
- **Eigene Kontexte:** z. B. Zone, Ziel-Name, Auktionshaus, Bank, Briefkasten, Händler
- **Charakter-Profile:** optional eigene Slots pro Charakter
- **Automatische Reaktionen** (standardmäßig aus): Stufenaufstieg, Gruppe beigetreten, Handel, Wiederbelebung, Duell
- **Makro-Slots:** Slash-Befehle pro Slot
- **Profile teilen:** Kontext oder alles als Code exportieren/importieren
- Optionen-Fenster mit Reitern: Slots, Eigene Kontexte, Automatik, Teilen, Allgemein

## 0.9.1
- 10 neue eigene Icons: Jubel, Zeigen, Horde-Wappen, Orgrimmar, Schamanen-Totem, Tauren-Totem, Allianz-Wappen sowie Zwerge, Gnome und Nachtelfen
- Standard-Slots „Jubel“ und „Zeigen“ nutzen die neuen Icons (unveränderte Slots werden automatisch umgestellt)
- 10 new custom icons (cheer, point, Horde/Alliance emblems, Orgrimmar, totems, Dwarves, Gnomes, Night Elves)

## 0.9.0
- **Englische Übersetzung / English translation:** Oberfläche, Rad, Optionen-Fenster, Kontexte, Standard-Slots, Symbol-Namen, Befehle und Tastenbelegung
- **Englische Völker-Sprüche** für alle 8 Völker und alle 8 Kategorien
- Sprache automatisch nach Spiel-Client (deDE = Deutsch, sonst Englisch) oder fest per Optionen → „Sprache“ bzw. `/sew lang de|en|auto` (danach `/reload`)
- Unveränderte Standard-Slots wechseln beim Sprachwechsel mit, eigene Texte bleiben erhalten
- Optionen-Fenster wird erst beim ersten Öffnen aufgebaut

## 0.8.2
- Tastaturbelegung: Eintrag steht jetzt unter „Addons“ mit Überschrift „SmartEmoteWheel“ (vorher eine leere Zeile „HEADER_SMARTEMOTEWHEEL“ unter „Weitere“)
- Beschriftung der Taste korrigiert: „Rad öffnen / schließen“
- Optionen-Fenster: Symbol-Raster mit 7 Reihen, die letzte Reihe überdeckt die Blätter-Knöpfe nicht mehr
- README mit Screenshots

## 0.8.1
- Slots-Bereich im Optionen-Fenster größer, Namen der zweiten Reihe werden nicht mehr verdeckt
- Optionen-Fenster höher (600 px), Symbol-Raster mit 48 Icons pro Seite
- Drei Icons ersetzt, die es im Forever-Client nicht gibt (Zeigen, Schriftrolle, Herausforderungsruf); gespeicherte Slots werden automatisch umgestellt

## 0.8.0
- Optionen-Fenster komplett neu:
  - Kontexte als Liste
  - alle 8 Slots auf einen Blick, Sortieren per Ziehen
  - Emote- und Voice-Auswahllisten
  - Symbol-Raster mit Kategorien und Suche
  - Chat-Kanal pro Slot (Gruppe/Raid, /sagen, auf Ziel)
  - Vorschau „Beim Klick“
  - „Slot Standard“
  - Änderungen gelten sofort
- Icon-Liste mit Kategorien

## 0.7.0
- 12 neue eigene Icons: Angriff, Verbeugen, Prost, Tanzen, Rückzug, Flirten, Hilfe, Incoming, Nein, Bereit, Sorry, Provozieren

## 0.6.1
- Die Taste öffnet und schließt das Rad nur noch, Slots werden per Linksklick ausgelöst
- ESC schließt das Rad
- Ein Slot wird nur noch markiert, wenn die Maus auf dem Rad ist

## 0.6.0
- Tastenbelegung:
  - Knopf „Taste“ im Optionen-Fenster
  - Bindings.xml korrekt eingebunden (nicht in der .toc)

## 0.5.1
- 8 neue eigene Icons: Tot, Angeln, Folgen, Gratz, Reiten, OOM, Handel, Warten

## 0.5.0
- 4 eigene Icons (Gruß, Witz, Kriegsruf, Heilung) als TGA
- Fix: „Kontext Standard“ setzt jetzt korrekt zurück (Slots teilten sich vorher die Standard-Tabellen)
- Fix: Weibliche Charaktere bekamen männliche Sprüche
- Fix: Voice-Auswahl wurde ohne Speichern übernommen
- Optionen-Button am Rad mit Zahnrad, dezenter Hintergrund
- `sync.bat` für den Entwicklungsordner

## 0.4.0
- Ausgangsstand: 10 Kontexte, Völker-Sprüche, Optionen-Fenster, Rad mit 8 Slots
