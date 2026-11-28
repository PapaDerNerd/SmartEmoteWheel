# Changelog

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
