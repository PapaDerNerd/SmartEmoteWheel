local _, SEW = ...

SEW.Voices = {}

SEW.Voices.Lines = {
    Orc = {
        warCry = {
            MALE = { "Für die Horde! Lok'tar ogar!", "Blut und Donner! Ich stürme vor!", "Zug-Zug – auf in den Kampf!" },
            FEMALE = { "Für die Horde! Macht euch bereit!", "Blut und Donner! Hinter mir her!" },
        },
        joke = {
            MALE = { "Mein Witz des Tages: Axt trifft Schädel. Haha!", "Warum guckt der Orc so grimmig? Weil die Rüstung drückt!" },
            FEMALE = { "Ich lache nicht oft – aber wenn, dann laut!" },
        },
        oom = {
            MALE = { "Kein Mana mehr – selbst ein Orc-Krieger staunt!", "Mana leer! Kurz durchatmen, dann kracht's wieder!" },
            FEMALE = { "Kein Mana mehr! Kurz Pause zum Sammeln!" },
        },
        greet = {
            MALE = { "Lok'tar, Freund!", "Blut und Donner – sei gegrüßt!" },
            FEMALE = { "Lok'tar! Gut, dich zu sehen." },
        },
        bye = {
            MALE = { "Mögen deine Klingen scharf bleiben!", "Lok'tar ogar – bis zum nächsten Kampf!" },
            FEMALE = { "Stärke und Ehre auf deinem Weg!" },
        },
        help = {
            MALE = { "Ich brauche hier Unterstützung – sofort!", "Zu mir! Hier wird's eng!" },
            FEMALE = { "Verstärkung zu mir! Schnell!" },
        },
        cheer = {
            MALE = { "Sieg für die Horde! So wird das gemacht!", "Ein würdiger Triumph!" },
            FEMALE = { "Stark gekämpft! Ein echter Sieg!" },
        },
        heal = {
            MALE = { "Heiler, ich blute hier aus!", "Ein wenig Heilung wäre jetzt nicht verkehrt!" },
            FEMALE = { "Ich brauche Heilung – haltet mich auf den Beinen!" },
        },
    },
    Scourge = {
        warCry = {
            MALE = { "Aus dem Schatten... und mitten hinein!", "Für die Verlassenen – kein Erbarmen!" },
            FEMALE = { "Kalt, still und gnadenlos – los geht's!" },
        },
        joke = {
            MALE = { "Mir fällt nichts ab... naja, vielleicht ein Finger." },
            FEMALE = { "Keine Sorge, das ist nur Staub. Kein Zerfall." },
        },
        oom = {
            MALE = { "Kein Mana mehr – selbst meine Dunkelheit braucht kurz Saft." },
            FEMALE = { "Mana erschöpft – einen Moment Geduld." },
        },
        greet = {
            MALE = { "Dunkle Grüße...", "Noch unter den Lebenden? Wie... erfrischend." },
            FEMALE = { "Sei gegrüßt, Sterblicher." },
        },
        bye = {
            MALE = { "Hüte dich vor den Schatten...", "Bis sich unsere Wege wieder kreuzen." },
            FEMALE = { "Geh mit Vorsicht..." },
        },
        help = {
            MALE = { "Ich werde überrannt – Hilfe!", "Hierher, bevor ich wieder im Grab liege!" },
            FEMALE = { "Unterstützung – jetzt!" },
        },
        cheer = {
            MALE = { "Ein herrliches Gemetzel!", "Genau nach meinem Geschmack." },
            FEMALE = { "Ausgezeichnet. Weiter so." },
        },
        heal = {
            MALE = { "Flickt mich zusammen – ich brauche Heilung!" },
            FEMALE = { "Heilung, bitte – bevor ich auseinanderfalle." },
        },
    },
    Dwarf = {
        warCry = {
            MALE = { "Bei den Bärten meiner Ahnen – Vorwärts!", "Auf ein Bier danach – zuerst hauen wir sie um!" },
            FEMALE = { "Bei den Bergen von Khaz Modan – Angriff!" },
        },
        joke = {
            MALE = { "Ein Zwerg ohne Met ist wie ein Amboss ohne Hammer!" },
            FEMALE = { "Klein, aber oho – und der Humpen ist voll!" },
        },
        oom = {
            MALE = { "Kein Mana mehr! Erstmal 'nen Schluck, dann geht's weiter!" },
            FEMALE = { "Mana aus – kurz verschnaufen!" },
        },
        greet = {
            MALE = { "Prost und sei gegrüßt!", "Gut, dich zu sehen, Freund!" },
            FEMALE = { "Hallo zusammen! Bereit für ein Abenteuer?" },
        },
        bye = {
            MALE = { "Halt die Ohren steif und den Humpen voll!" },
            FEMALE = { "Mach's gut und pass auf dich auf!" },
        },
        help = {
            MALE = { "Hier brennt der Bart – ich brauche Hilfe!" },
            FEMALE = { "Zu Hilfe! Hier wird's brenzlig!" },
        },
        cheer = {
            MALE = { "Darauf trinken wir später einen!", "Saubere Arbeit!" },
            FEMALE = { "Klasse gemacht! Das kann sich sehen lassen!" },
        },
        heal = {
            MALE = { "Heiler! Ich stecke hier ordentlich ein!" },
            FEMALE = { "Brauche dringend Heilung!" },
        },
    },
    Troll = {
        warCry = {
            MALE = { "Taz'dingo! Wir machen sie fertig, mon!" },
            FEMALE = { "Taz'dingo! Auf geht's, mon!" },
        },
        joke = {
            MALE = { "Voodoo regelt das schon, mon!" },
            FEMALE = { "Bleib locker, mon – alles im Fluss!" },
        },
        oom = {
            MALE = { "Kein Mana mehr, mon – kurz Luft holen!" },
            FEMALE = { "Mein Mana ist leer, mon!" },
        },
        greet = {
            MALE = { "Alles klar bei dir, mon?" },
            FEMALE = { "Hey mon, schön dich zu sehen!" },
        },
        bye = {
            MALE = { "Bleib sauber, mon!" },
            FEMALE = { "Bis später, mon!" },
        },
        help = {
            MALE = { "Ich brauch hier mal fix Hilfe, mon!" },
            FEMALE = { "Hierher, mon – es wird eng!" },
        },
        cheer = {
            MALE = { "Taz'dingo! Das lief wie geschmiert, mon!" },
            FEMALE = { "Richtig stark, mon!" },
        },
        heal = {
            MALE = { "Heilung für den Troll, mon!" },
            FEMALE = { "Brauche etwas Voodoo-Heilung, mon!" },
        },
    },
    Tauren = {
        warCry = {
            MALE = { "Die Ahnen wachen über uns – Sturmangriff!" },
            FEMALE = { "Für die Erde und die Ahnen – vorwärts!" },
        },
        joke = {
            MALE = { "Nein, ich fliege nicht. Und ja, ich bin schwer." },
            FEMALE = { "Ruhig wie der Wind, stark wie der Fels." },
        },
        oom = {
            MALE = { "Meine Kraft ist erschöpft – ich brauche Mana." },
            FEMALE = { "Kein Mana mehr – einen Augenblick Ruhe." },
        },
        greet = {
            MALE = { "Die Erdenmutter lächle auf dich." },
            FEMALE = { "Friede sei mit dir, Freund." },
        },
        bye = {
            MALE = { "Möge der Wind deinen Rücken stärken." },
            FEMALE = { "Geh in Frieden." },
        },
        help = {
            MALE = { "Ich stehe unter schwerem Beschuss – Hilfe!" },
            FEMALE = { "Steht mir bei – hier sind zu viele!" },
        },
        cheer = {
            MALE = { "Ein ehrenhafter Sieg!" },
            FEMALE = { "Die Ahnen wären stolz auf uns!" },
        },
        heal = {
            MALE = { "Heiler, ich brauche euren Beistand!" },
            FEMALE = { "Bitte heilt mich!" },
        },
    },
    Human = {
        warCry = {
            MALE = { "Für die Allianz! Sturmangriff!" },
            FEMALE = { "Für Sturmwind und die Allianz – vorwärts!" },
        },
        joke = {
            MALE = { "Was macht ein Paladin ohne Mana? Auto-Hits und beten!" },
            FEMALE = { "Immerhin glänzt die Rüstung noch!" },
        },
        oom = {
            MALE = { "Kein Mana mehr – kurz Pause bitte!" },
            FEMALE = { "Ich bin OOM – brauche kurz Mana!" },
        },
        greet = {
            MALE = { "Seid gegrüßt!" },
            FEMALE = { "Hallo! Schön, euch zu treffen." },
        },
        bye = {
            MALE = { "Lebt wohl und viel Erfolg!" },
            FEMALE = { "Auf Wiedersehen!" },
        },
        help = {
            MALE = { "Ich brauche Unterstützung!" },
            FEMALE = { "Hilfe! Hier brauche ich Verstärkung!" },
        },
        cheer = {
            MALE = { "Ein glorreicher Sieg!" },
            FEMALE = { "Hervorragend gekämpft!" },
        },
        heal = {
            MALE = { "Ich brauche Heilung!" },
            FEMALE = { "Heiler, bitte helft mir!" },
        },
    },
    NightElf = {
        warCry = {
            MALE = { "Für Elune! Angriff!" },
            FEMALE = { "Elune sei mit uns – vorwärts!" },
        },
        joke = {
            MALE = { "Zehntausend Jahre geschlafen – und trotzdem noch müde." },
            FEMALE = { "Im Schatten sieht man den Staub auf der Rüstung nicht." },
        },
        oom = {
            MALE = { "Meine astrale Energie ist erschöpft – OOM!" },
            FEMALE = { "Kein Mana mehr – einen Moment." },
        },
        greet = {
            MALE = { "Ishnu-alah – sei gegrüßt." },
            FEMALE = { "Elune-adore." },
        },
        bye = {
            MALE = { "Mögen die Sterne deinen Pfad erhellen." },
            FEMALE = { "Geh mit Elunes Segen." },
        },
        help = {
            MALE = { "Zu mir – ich brauche Hilfe!" },
            FEMALE = { "Verstärkung zu meiner Position!" },
        },
        cheer = {
            MALE = { "Ein würdiger Triumph für die Wälder!" },
            FEMALE = { "Sehr gut gemacht!" },
        },
        heal = {
            MALE = { "Ich benötige Heilung!" },
            FEMALE = { "Heilung, bitte!" },
        },
    },
    Gnome = {
        warCry = {
            MALE = { "Für Gnomeregan! Berechnet und losgestürmt!" },
            FEMALE = { "Volle Energie voraus – Angriff!" },
        },
        joke = {
            MALE = { "Keine Sorge, das Rauchen gehört zum Design!" },
            FEMALE = { "Statistisch gesehen überleben wir das locker!" },
        },
        oom = {
            MALE = { "Batterie leer – ich bin OOM!" },
            FEMALE = { "Kein Mana mehr – System lädt nach!" },
        },
        greet = {
            MALE = { "Hallo! Alles im grünen Bereich?" },
            FEMALE = { "Huhu! Schön, dich zu sehen!" },
        },
        bye = {
            MALE = { "Bis demnächst – und nichts kaputtmachen!" },
            FEMALE = { "Tschüss und viel Erfolg!" },
        },
        help = {
            MALE = { "Notfall! Ich brauche hier sofort Hilfe!" },
            FEMALE = { "Hilfe! Die Lage eskaliert!" },
        },
        cheer = {
            MALE = { "Berechnung aufgegangen – Sieg!" },
            FEMALE = { "Genial gemacht!" },
        },
        heal = {
            MALE = { "Brauche dringend Reparatur – äh, Heilung!" },
            FEMALE = { "Heilung bitte, Lebenspunkte kritisch!" },
        },
    },
    Default = {
        warCry = { MALE = { "Vorwärts! Auf sie mit Gebrüll!" }, FEMALE = { "Vorwärts! Macht euch bereit!" } },
        joke = { MALE = { "Ein kurzer Scherz zur Auflockerung!" }, FEMALE = { "Ein kurzer Scherz zur Auflockerung!" } },
        oom = { MALE = { "Kein Mana / OOM!" }, FEMALE = { "Kein Mana / OOM!" } },
        greet = { MALE = { "Hallo zusammen!" }, FEMALE = { "Hallo zusammen!" } },
        bye = { MALE = { "Bis bald!" }, FEMALE = { "Bis bald!" } },
        help = { MALE = { "Ich brauche Hilfe!" }, FEMALE = { "Ich brauche Hilfe!" } },
        cheer = { MALE = { "Sehr gut gemacht!" }, FEMALE = { "Sehr gut gemacht!" } },
        heal = { MALE = { "Ich brauche Heilung!" }, FEMALE = { "Ich brauche Heilung!" } },
    },
}

function SEW.Voices:GetPlayerInfo()
    local localizedRace, raceToken = UnitRace("player")
    local sexId = UnitSex("player")
    local sexKey = (sexId == 3 and "FEMALE") or (sexId == 2 and "MALE") or "NEUTRAL"
    local sexLabel = (sexId == 3 and "Weiblich") or (sexId == 2 and "Männlich") or "Neutral"

    return {
        localizedRace = localizedRace or "Unbekannt",
        raceToken = raceToken or "Default",
        sexId = sexId or 1,
        sexKey = sexKey,
        sexLabel = sexLabel,
    }
end

function SEW.Voices:PickLine(category)
    if not category then return nil end
    local info = self:GetPlayerInfo()
    local raceTable = self.Lines[info.raceToken] or self.Lines.Default
    local catTable = raceTable[category] or (self.Lines.Default and self.Lines.Default[category])
    if not catTable then return nil end

    local pool = catTable[info.sexKey] or catTable.MALE or catTable.FEMALE
    if type(pool) == "table" and #pool > 0 then
        return pool[math.random(#pool)]
    elseif type(pool) == "string" then
        return pool
    end
    return nil
end

-- Vollständiger Sprüche-Pool für alle Rassen, Geschlechter und Kategorien
SEW.FullVoicePack = {
    greet = {
        ORC = {
            MALE = {
                "Blut und Donner – sei gegrüßt!",
                "Zug-Zug! Gut, dich zu sehen.",
                "Die Ahnen mögen deinen Weg leiten.",
                "Ein kräftiges Hallo aus den Reihen der Horde!",
                "Ehre und Stärke, Freund.",
            },
            FEMALE = {
                "Blut und Donner – willkommen!",
                "Schön, dich hier zu treffen.",
                "Mögen die Ahnen über dir wachen.",
                "Ein herzliches Hallo von meiner Seite!",
                "Gut, dass dein Weg hier vorbeiführt.",
            },
        },
        TROLL = {
            MALE = {
                "Yo, was geht, Mon? Alles klar bei dir?",
                "Seid gegrüßt, Mon – die Loa wachen über uns!",
                "Hey, schön dich zu sehen, Mon!",
                "Schritte leise, Geist wach – willkommen!",
            },
            FEMALE = {
                "Heya, Mon! Schön, dich zu sehen.",
                "Die Loa lächeln dir zu – willkommen!",
                "Alles frisch bei dir, Mon?",
                "Grüße dich, wandernder Freund!",
            },
        },
        TAUREN = {
            MALE = {
                "Möge die Erdenmutter dich behüten, Freund.",
                "Ein ruhiger Gruß unter weitem Himmel.",
                "Schön, dich zu treffen – komm ans Feuer.",
                "Kraft und Ruhe auf deinen Wegen.",
            },
            FEMALE = {
                "Möge die Erdenmutter über dir wachen.",
                "Sei herzlich gegrüßt, Reisender.",
                "Schön, dich hier anzutreffen.",
                "Frieden und Stärke auf all deinen Wegen.",
            },
        },
        SCOURGE = {
            MALE = {
                "Noch atme ich nicht – aber ich grüße trotzdem.",
                "Aus den Schatten heraus: sei gegrüßt.",
                "Schön zu sehen, dass die Zeit dir noch nichts anhat.",
                "Ein kühler Gruß aus den Reihen der Verlassenen.",
            },
            FEMALE = {
                "Der Tod ist nur ein Kapitel – hallo.",
                "Ein leises Willkommen aus der Dunkelheit.",
                "Schön, dass sich unsere Wege kreuzen.",
                "Frei und wach – sei gegrüßt.",
            },
        },
        HUMAN = {
            MALE = {
                "Seid gegrüßt, Reisender – alles wohlauf?",
                "Licht mit euch und einen guten Tag!",
                "Schön, euch zu treffen, Freund.",
                "Hallo zusammen – gut, euch zu sehen!",
            },
            FEMALE = {
                "Seid herzlich gegrüßt – wie geht es euch?",
                "Das Licht geleite eure Wege!",
                "Schön, euch hier zu begegnen.",
                "Hallo! Alles frisch bei euch?",
            },
        },
        NIGHTELF = {
            MALE = {
                "Möge Elune deinen Pfad erhellen.",
                "Ein stiller Gruß aus den uralten Wäldern.",
                "Schön, dich unter den Sternen zu treffen.",
                "Wachesam und willkommen, Freund.",
            },
            FEMALE = {
                "Elune sei mit dir – sei gegrüßt.",
                "Mögen die Schatten dich sicher führen.",
                "Schön, dich hier zu sehen.",
                "Ein ruhiges Hallo, Wanderer.",
            },
        },
        DWARF = {
            MALE = {
                "Auf ein gutes Bier und feste Stiefel – grüß dich!",
                "Bei den Bergen, schön dich zu sehen!",
                "Ein kräftiges Hallo aus den Hallen der Zwerge!",
                "Gut, dass du da bist – alles klar?",
            },
            FEMALE = {
                "Ein herzliches Hallo – wie läuft's?",
                "Auf gute Gesellschaft – schön, dich zu treffen!",
                "Grüße an dich, Freund!",
                "Komm ran, hier ist noch Platz!",
            },
        },
        GNOME = {
            MALE = {
                "Hallo! Gerade nichts in die Luft gejagt – wie geht's?",
                "Aha, ein Gesicht! Schön, dich zu sehen!",
                "Hi! Hast du zufällig ein paar Zahnräder übrig?",
                "Grüße! Bereit für den nächsten Einfall!",
            },
            FEMALE = {
                "Hallöchen! Schön, dich zu treffen!",
                "Hi! Alles im grünen Bereich bei dir?",
                "Super, dich zu sehen – was steht an?",
                "Ein flottes Hallo an dich!",
            },
        },
        DEFAULT = {
            MALE = {
                "Moin moin – schön, dich zu treffen!",
                "Servus und herzlich willkommen!",
                "Grüße an dich – alles frisch?",
                "Tag zusammen, gut, dass du da bist!",
            },
            FEMALE = {
                "Hallo zusammen – schön, euch zu sehen!",
                "Moin und herzlich willkommen!",
                "Grüße an dich – wie läuft's?",
                "Schön, dich zu treffen!",
            },
        },
    },
    joke = {
        ORC = {
            MALE = {
                "Warum trägt ein Orc keinen Rucksack? Weil die Muskeln alles selbst halten!",
                "Mein Plan war simpel: erst zuschlagen, dann fragen – hab aber schon die Fragen vergessen.",
                "Wenn der Kriegsruf laut genug ist, hört man das Knacken im Kreuz gar nicht mehr.",
                "Ich bin nicht stur, ich bin nur extrem konsequent in meiner Richtung.",
                "Ein guter Orc braucht keinen Wecker – der eigene Magen meldet sich laut genug.",
            },
            FEMALE = {
                "Warum diskutieren, wenn man auch einfach überzeugend gucken kann?",
                "Geduld ist eine Tugend – besonders, wenn der andere langsam versteht.",
                "Ich hab keinen schlechten Tag, ich bin nur im Energiesparmodus.",
                "Wer zuletzt lacht, hat den Witz vermutlich erst beim zweiten Mal kapiert.",
            },
        },
        TROLL = {
            MALE = {
                "Voodoosicher ist: Wenn es qualmt, war's kein Fehler, sondern Effekt, Mon!",
                "Ich hab nicht getrödelt, ich hab die Lage meditiert.",
                "Warum rennen, wenn man auch entspannt schlendern kann, Mon?",
                "Die Loa sagen: Immer locker bleiben, auch wenn's brennt!",
            },
            FEMALE = {
                "Ein guter Plan braucht Rhythmus – und zur Not noch einen Trank.",
                "Ich bin nicht spät dran, ich komme nur dramatisch.",
                "Alles unter Kontrolle, Mon – zumindest das, was ich ignoriere.",
                "Wer den Takt hält, stolpert seltener.",
            },
        },
        TAUREN = {
            MALE = {
                "Wir sind nicht langsam, wir gehen nur mit Gewicht in die Kurve.",
                "Nach dem Essen sollst du ruhen – oder zumindest tief durchatmen.",
                "Große Schritte sparen am Ende Wege.",
                "Ein ruhiger Geist schlägt fester zu als Hektik.",
            },
            FEMALE = {
                "Gelassenheit ist schwer zu erschüttern – genau wie ich.",
                "Manchmal hilft ein tiefer Atemzug mehr als zehn Worte.",
                "Gut Ding will Weile – und ein kräftiges Frühstück.",
                "Sanft im Ton, standhaft im Schritt.",
            },
        },
        SCOURGE = {
            MALE = {
                "Knochen knacken? Das ist nur die natürliche Akustik.",
                "Mir kann nichts mehr wehtun – außer vielleicht schlechte Laune im Chat.",
                "Pünktlich wie der Tod – nur mit besserer Frisur.",
                "Ich hab Zeit. Sehr viel Zeit.",
            },
            FEMALE = {
                "Stil überlebt alles – sogar das Ende.",
                "Ein kleines Lächeln aus der Gruft schadet nie.",
                "Ich bin völlig entspannt – eiskalt sozusagen.",
                "Manche Dinge kommen einfach immer wieder zurück.",
            },
        },
        HUMAN = {
            MALE = {
                "Ordnung ist das halbe Leben – die andere Hälfte mach ich morgen.",
                "Ich hab keinen Fehler gemacht, ich hab nur eine unerwartete Variante getestet.",
                "Wenn der Plan nicht klappt: Plan B, Plan C oder einfach improvisieren.",
                "Manchmal läuft es wie geschmiert – und manchmal klemmt die Schraube.",
            },
            FEMALE = {
                "Ich bin nicht unentschlossen, ich halte mir nur Optionen offen.",
                "Ein guter Kaffee löst mindestens achtzig Prozent aller Probleme.",
                "Läuft doch – irgendwie, irgendwo, irgendwann.",
                "Ganz ruhig, das gehört alles zur Taktik.",
            },
        },
        NIGHTELF = {
            MALE = {
                "Im Dunkeln sieht man besser, wer wirklich aufpasst.",
                "Eile ist sterblich; die Nacht hat Zeit.",
                "Manchmal spricht der Wald lauter als jeder Ruf.",
                "Leise Schritte, große Wirkung.",
            },
            FEMALE = {
                "Die Nacht birgt Geheimnisse – und manchmal auch einfach nur Müdigkeit.",
                "Anmut ist, wenn man nicht stolpert, obwohl man es wollte.",
                "Ein Blick aus dem Schatten reicht oft schon.",
                "Ganz still – gleich geht's los.",
            },
        },
        DWARF = {
            MALE = {
                "Es gibt kein schlechtes Wetter, nur zu wenig Proviant im Beutel!",
                "Ein Zwerg fällt nicht um, er prüft nur die Bodenbeschaffenheit.",
                "Auf den Bart und auf die Axt!",
                "Halb voll? Wenn's Bier ist, ist es bald leer!",
            },
            FEMALE = {
                "Frisch gestärkt geht alles doppelt so gut!",
                "Wer zweifelt, hat noch nicht richtig zugelangt.",
                "Ein herzhaftes Lachen macht den Tag heller.",
                "Immer geradeaus und bloß nicht kleckern!",
            },
        },
        GNOME = {
            MALE = {
                "Das hat nicht geknallt – das war eine geplante Druckentlastung!",
                "Größe ist relativ, Ideen sind unbegrenzt!",
                "Wenn ein Hebel klemmt, nimm einen größeren Hebel!",
                "Funktioniert doch – fast wie berechnet!",
            },
            FEMALE = {
                "Klein, wendig und voller neuer Ideen!",
                "Wer braucht schon Höhe, wenn man Präzision hat?",
                "Kurz getüftelt, sofort losgelegt!",
                "Alles im Griff – zumindest bis zum nächsten Knopf!",
            },
        },
        DEFAULT = {
            MALE = {
                "Ich bin nicht faul, ich bin im Energiesparmodus.",
                "Wenn das der Plan war, wer hat dann den Zettel falsch herum gehalten?",
                "Manchmal läuft es wie geschmiert – und manchmal klemmt die Schraube.",
                "Ich hab keinen Fehler gemacht, ich hab nur eine unerwartete Variante getestet.",
            },
            FEMALE = {
                "Ordnung ist das halbe Leben – die andere Hälfte mach ich morgen.",
                "Ich bin völlig entspannt. Wirklich. Ganz ruhig.",
                "Wer den Schaden hat, braucht für den Spott nicht mal ein Makro.",
                "Läuft bei uns – irgendwie, irgendwo, irgendwann.",
            },
        },
    },
    warCry = {
        DEFAULT = {
            MALE = {
                "Für Ehre, Ruhm und Sieg – auf in den Kampf!",
                "Haltet die Linie und schlagt hart zu!",
                "Heute wird nicht gewichen – vorwärts!",
                "Zeigen wir ihnen, was wir draufhaben!",
            },
            FEMALE = {
                "Auf in den Kampf – kein Schritt zurück!",
                "Schulter an Schulter – wir holen uns den Sieg!",
                "Volle Kraft voraus – los geht's!",
                "Zeigen wir ihnen, aus welchem Holz wir geschnitzt sind!",
            },
        },
    },
    bye = {
        DEFAULT = {
            MALE = {
                "Mach's gut – bis zum nächsten Mal!",
                "Gute Reise und passt auf euch auf!",
                "Tschüss zusammen – man sieht sich!",
                "Bis bald und viel Erfolg!",
            },
            FEMALE = {
                "Bis bald und passt gut auf euch auf!",
                "Mach's gut – wir sehen uns!",
                "Tschüss und gute Wege!",
                "Auf ein baldiges Wiedersehen!",
            },
        },
    },
    help = {
        DEFAULT = {
            MALE = {
                "Brauche hier dringend Unterstützung!",
                "Achtung, hier brennt's – Hilfe!",
                "Jemand in der Nähe? Ich brauche Deckung!",
            },
            FEMALE = {
                "Brauche hier Hilfe – bitte Unterstützung!",
                "Achtung, hier wird's eng – Hilfe!",
                "Kurz Hilfe bitte – bin unter Druck!",
            },
        },
    },
    cheer = {
        DEFAULT = {
            MALE = {
                "Sauber gemacht – stark!",
                "Sehr schön, weiter so!",
                "Das saß – starkes Stück!",
            },
            FEMALE = {
                "Wunderbar – stark gemacht!",
                "Richtig gut – weiter so!",
                "Klasse Leistung!",
            },
        },
    },
    heal = {
        DEFAULT = {
            MALE = {
                "Brauche Heilung – HP gehen runter!",
                "Bitte kurz heilen, danke!",
                "Ein wenig Heilung wäre jetzt Gold wert!",
            },
            FEMALE = {
                "Brauche Heilung – bitte ein Auge drauf!",
                "Kurz heilen bitte – danke!",
                "HP sind knapp – Heilung wäre super!",
            },
        },
    },
    oom = {
        DEFAULT = {
            MALE = {
                "Kein Mana / OOM – kurz durchatmen!",
                "Mana ist leer – gleich wieder da!",
                "OOM – bitte kurz Rücksicht!",
            },
            FEMALE = {
                "Kein Mana / OOM – kurz Pause!",
                "Mana leer – fülle gleich auf!",
                "OOM – bitte kurz warten!",
            },
        },
    },
}

if SEW.Voices and type(SEW.Voices.PickLine) == "function" then
    local origPickLine = SEW.Voices.PickLine
    function SEW.Voices:PickLine(category, ...)
        if category and SEW.FullVoicePack[category] then
            local info = self.GetPlayerInfo and self:GetPlayerInfo() or {}
            local race = (info.raceToken or "DEFAULT"):upper()
            local sex = (info.sexKey or "MALE"):upper()
            local catPool = SEW.FullVoicePack[category]
            local rPool = catPool[race] or catPool.DEFAULT
            local list = rPool and (rPool[sex] or rPool.MALE or rPool.FEMALE)
            if (not list or #list == 0) and catPool.DEFAULT then
                list = catPool.DEFAULT[sex] or catPool.DEFAULT.MALE or catPool.DEFAULT.FEMALE
            end
            if list and #list > 0 and math.random() < 0.75 then
                return list[math.random(1, #list)]
            end
        end
        return origPickLine(self, category, ...)
    end
end
