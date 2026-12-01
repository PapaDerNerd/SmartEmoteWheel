local _, SEW = ...

-- =====================================================================
--  Klassen-Sprüche (DE/EN). Werden mit ca. 35 % Wahrscheinlichkeit
--  statt eines Völker-Spruchs gewählt, wenn für Klasse und Kategorie
--  etwas vorhanden ist und "Klassen-Sprüche" in den Optionen an ist.
-- =====================================================================

SEW.Voices.ClassLines = {
    de = {
        WARRIOR = {
            warCry = { "Schild hoch, Klinge raus – los!", "Wut aufgeladen – jetzt wird's laut!" },
            joke   = { "Ich hab keinen Plan – aber eine sehr große Axt.", "Taktik? Ich renne rein. Das ist die Taktik." },
            cheer  = { "Das war ein Kampf nach meinem Geschmack!", "Stahl und Mut – das hat gesessen!" },
        },
        PALADIN = {
            warCry = { "Das Licht ist mit uns!", "Für Gerechtigkeit – vorwärts!" },
            joke   = { "Ich hab eine Blase... äh, Gottesschild.", "Heilen, schützen, buffen – und trotzdem schuld am Wipe." },
            cheer  = { "Das Licht lächelt auf uns herab!", "Ein gerechter Sieg!" },
        },
        HUNTER = {
            warCry = { "Mein Begleiter und ich – Angriff!", "Ziel markiert – Feuer frei!" },
            joke   = { "Mein Tier ist nicht hungrig, es ist nur… sehr unglücklich.", "Ich bin nicht weggelaufen, ich habe Abstand gehalten!" },
            cheer  = { "Volltreffer! Sauber erlegt!", "Gute Jagd, alle zusammen!" },
        },
        ROGUE = {
            warCry = { "Aus den Schatten – jetzt!", "Sie sehen mich nicht kommen." },
            joke   = { "Ich war die ganze Zeit hier. Schon gemerkt?", "Deine Taschen waren eh zu schwer." },
            cheer  = { "Leise, schnell, erledigt.", "Ein sauberer Job." },
        },
        PRIEST = {
            warCry = { "Licht, gib mir Kraft!", "Ich halte euch am Leben – los!" },
            joke   = { "Wer im Feuer steht, wird nicht geheilt. Das ist Erziehung.", "Ich heile nur Leute, die nett zu mir sind." },
            cheer  = { "Alle am Leben – mein Werk!", "Gesegnet sei dieser Sieg!" },
        },
        SHAMAN = {
            warCry = { "Die Elemente kämpfen mit mir!", "Erde, Feuer, Wind – erhebt euch!" },
            joke   = { "Ich stell kurz zehn Totems auf, dann geht's los.", "Mein Totem hat mehr Leben als du." },
            cheer  = { "Die Geister sind zufrieden!", "Die Elemente danken euch!" },
        },
        MAGE = {
            warCry = { "Feuerball – das löst die meisten Probleme!", "Zeit für ein bisschen Arkanmagie!" },
            joke   = { "Wasser und Brot? Bitte eine Schlange bilden.", "Ich bin kein Teleport-Dienst! …Okay, 1 Gold." },
            cheer  = { "Magisch erledigt!", "Und das ganz ohne Rumrennen!" },
        },
        WARLOCK = {
            warCry = { "Mein Wichtel und ich haben Hunger!", "Brennt in den Flammen der Verdammnis!" },
            joke   = { "Seelensplitter? Hab ich in der Tasche. Viele.", "Mein Leerwandler ist bloß missverstanden." },
            cheer  = { "Ihre Seelen gehören mir!", "Dunkel, aber erfolgreich." },
        },
        DRUID = {
            warCry = { "Die Natur schlägt zurück!", "Krallen raus – Angriff!" },
            joke   = { "Bär, Katze, Baum – ich kann mich einfach nicht entscheiden.", "Ich bin nicht dick, das ist Bärengestalt." },
            cheer  = { "Die Wildnis jubelt!", "Im Einklang mit der Natur – gewonnen!" },
        },
    },
    en = {
        WARRIOR = {
            warCry = { "Shield up, blade out – go!", "Rage is full – it's about to get loud!" },
            joke   = { "I have no plan – but I do have a very big axe.", "Tactics? I run in. That's the tactic." },
            cheer  = { "Now that was my kind of fight!", "Steel and courage – nailed it!" },
        },
        PALADIN = {
            warCry = { "The Light is with us!", "For justice – forward!" },
            joke   = { "I have a bubble... er, Divine Shield.", "Heal, protect, buff – and still blamed for the wipe." },
            cheer  = { "The Light smiles upon us!", "A righteous victory!" },
        },
        HUNTER = {
            warCry = { "My pet and I – attack!", "Target marked – open fire!" },
            joke   = { "My pet isn't hungry, it's just... very unhappy.", "I didn't run away, I was keeping my distance!" },
            cheer  = { "Bullseye! Clean kill!", "Good hunting, everyone!" },
        },
        ROGUE = {
            warCry = { "From the shadows – now!", "They never see me coming." },
            joke   = { "I've been here the whole time. Did you notice?", "Your pockets were too heavy anyway." },
            cheer  = { "Quiet, quick, done.", "A clean job." },
        },
        PRIEST = {
            warCry = { "Light, give me strength!", "I'll keep you alive – go!" },
            joke   = { "If you stand in fire, you don't get healed. It's called education.", "I only heal people who are nice to me." },
            cheer  = { "Everyone's alive – my doing!", "Blessed be this victory!" },
        },
        SHAMAN = {
            warCry = { "The elements fight with me!", "Earth, fire, wind – rise!" },
            joke   = { "Let me drop ten totems real quick, then we go.", "My totem has more health than you." },
            cheer  = { "The spirits are pleased!", "The elements thank you!" },
        },
        MAGE = {
            warCry = { "Fireball – it solves most problems!", "Time for a little arcane magic!" },
            joke   = { "Water and bread? Please form a line.", "I'm not a teleport service! ...Okay, 1 gold." },
            cheer  = { "Magically done!", "And without running around at all!" },
        },
        WARLOCK = {
            warCry = { "My imp and I are hungry!", "Burn in the flames of doom!" },
            joke   = { "Soul shards? Got some in my bag. Lots.", "My voidwalker is just misunderstood." },
            cheer  = { "Their souls are mine!", "Dark, but successful." },
        },
        DRUID = {
            warCry = { "Nature strikes back!", "Claws out – attack!" },
            joke   = { "Bear, cat, tree – I just can't decide.", "I'm not fat, it's bear form." },
            cheer  = { "The wild rejoices!", "In harmony with nature – we won!" },
        },
    },
}

local origPick = SEW.Voices.PickLine
function SEW.Voices:PickLine(category, ...)
    if not category then return nil end
    if SEW.db and SEW.db.enableClassLines and math.random() < 0.35 then
        local _, classToken = UnitClass("player")
        local langPack = SEW.Voices.ClassLines[SEW.lang] or SEW.Voices.ClassLines.en
        local pool = classToken and langPack[classToken] and langPack[classToken][category]
        if pool and #pool > 0 then
            return pool[math.random(#pool)]
        end
    end
    return origPick(self, category, ...)
end
