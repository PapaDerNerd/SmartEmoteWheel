local _, SEW = ...

-- =====================================================================
--  Englische Völker-Sprüche (aktiv, wenn SEW.lang == "en")
--  Pro Volk und Kategorie eine Liste; fehlt etwas, greift "Default".
-- =====================================================================

SEW.Voices.LinesEN = {
    Orc = {
        warCry = { "For the Horde! Lok'tar ogar!", "Blood and thunder! I charge!", "Zug-zug – into battle!", "Victory or death!" },
        joke   = { "Joke of the day: axe meets skull. Haha!", "Why does the orc look so grim? His armor pinches!", "I don't laugh often – but when I do, it's loud!" },
        oom    = { "Out of mana – even an orc needs a breather!", "Mana's gone! Give me a moment, then we smash again!" },
        greet  = { "Lok'tar, friend!", "Blood and thunder – well met!", "Zug-zug! Good to see you." },
        bye    = { "May your blades stay sharp!", "Lok'tar ogar – until the next fight!", "Strength and honor on your path!" },
        help   = { "I need backup here – now!", "To me! It's getting tight!" },
        cheer  = { "Victory for the Horde! That's how it's done!", "A worthy triumph!", "Fought like a true warrior!" },
        heal   = { "Healer, I'm bleeding out here!", "A little healing wouldn't hurt right now!" },
    },
    Scourge = {
        warCry = { "From the shadows... and right into it!", "For the Forsaken – no mercy!", "Cold, quiet and merciless – let's go!" },
        joke   = { "Nothing falls off me... well, maybe a finger.", "Don't worry, that's just dust. Not decay.", "I'd laugh, but my jaw might fall off." },
        oom    = { "Out of mana – even my darkness needs a recharge.", "Mana exhausted – a moment of patience." },
        greet  = { "Dark greetings...", "Still among the living? How... refreshing.", "Greetings, mortal." },
        bye    = { "Beware the shadows...", "Until our paths cross again.", "Tread carefully..." },
        help   = { "I'm being overrun – help!", "Over here, before I end up back in the grave!" },
        cheer  = { "A glorious slaughter!", "Exactly to my taste.", "Excellent. Carry on." },
        heal   = { "Stitch me back together – I need healing!", "Healing, please – before I fall apart." },
    },
    Dwarf = {
        warCry = { "By my ancestors' beards – forward!", "Ale afterwards – first we knock 'em down!", "By the mountains of Khaz Modan – charge!" },
        joke   = { "A dwarf without mead is like an anvil without a hammer!", "Short? I prefer 'fun-sized and heavily armed'.", "I'm not drunk, the floor is just uneven!" },
        oom    = { "Out of mana – someone pour me an ale!", "Me magic's run dry, lad – give me a moment!" },
        greet  = { "Well met, friend! Fancy an ale?", "Hail and well met!", "Ah, a friendly face – good!" },
        bye    = { "Keep yer beard dry!", "May yer mug never be empty!", "Off to the forge with ye – farewell!" },
        help   = { "Lend us a hand here!", "I could use a stout friend right now!" },
        cheer  = { "Ha! Now that's how we do it in Ironforge!", "A round of ale for everyone!", "Solid as stone!" },
        heal   = { "Patch me up, I've seen better days!", "Bit of healing, if ye please!" },
    },
    Troll = {
        warCry = { "Time to die, mon!", "Da spirits be with us – attack!", "Ya be dead soon, mon!" },
        joke   = { "Stay away from da voodoo – unless ya want a laugh, mon!", "Me tusks be sharper than ya jokes!", "Why da troll cross da road? Ta hunt ya, mon!" },
        oom    = { "Da mojo be gone, mon – need a moment!", "No more mana, mon. Me need ta rest." },
        greet  = { "Hey, mon!", "Stay away from da voodoo – and welcome, mon!", "Greetin's, mon!" },
        bye    = { "Stay away from da voodoo, mon!", "Da spirits watch ya path!", "Later, mon." },
        help   = { "Over here, mon – me need help!", "Dey be swarmin' me, mon!" },
        cheer  = { "Dat be how we do it, mon!", "Da loa be smilin' on us!", "Ha! Good fight, mon!" },
        heal   = { "Me need some healin', mon!", "Patch me up, mon – quick!" },
    },
    Tauren = {
        warCry = { "For Thunder Bluff! Charge!", "The Earth Mother guides my strength!", "Feel the fury of the stampede!" },
        joke   = { "Why don't tauren play hide and seek? We're not great at hiding.", "Watch where you step – I mean my hooves.", "Milk? Don't even think about it." },
        oom    = { "My spirit needs a moment to rest.", "Out of mana – the Earth Mother will refill me soon." },
        greet  = { "Peace, friend.", "May the Earth Mother watch over you.", "Walk with the Earth Mother." },
        bye    = { "May the winds guide you.", "Walk with the Earth Mother.", "Until we meet on the plains again." },
        help   = { "I need help over here!", "Friends, stand with me!" },
        cheer  = { "A victory worthy of the ancestors!", "The Earth Mother is pleased!", "Well fought, friends!" },
        heal   = { "I need healing, friend.", "My wounds run deep – heal me!" },
    },
    Human = {
        warCry = { "For the Alliance! Forward!", "For King and country!", "Light give me strength – attack!" },
        joke   = { "I'd tell you a joke about the Deadmines, but it's a bit too deep.", "Murlocs. Why is it always murlocs?", "I have a joke about Stormwind's walls... it's not finished yet." },
        oom    = { "Out of mana – give me a moment!", "Mana's empty, I need to drink." },
        greet  = { "Hello! Good to see you.", "Greetings, friend!", "Well met!" },
        bye    = { "Farewell, and safe travels!", "Light be with you!", "See you around!" },
        help   = { "I need help here!", "Backup, please – quickly!" },
        cheer  = { "Well done! A fine victory!", "For the Alliance – we did it!", "Excellent work, everyone!" },
        heal   = { "I need healing!", "Could use a heal over here!" },
    },
    NightElf = {
        warCry = { "Elune guide my blade!", "For the Kaldorei!", "The forest strikes back!" },
        joke   = { "Ten thousand years and still no good jokes.", "I'd go dancing, but we night elves have a reputation to uphold.", "Did you hear the one about the slow dwarf? Neither did I – it hasn't arrived yet." },
        oom    = { "My mana is spent – a moment of stillness.", "Out of mana – Elune will restore me." },
        greet  = { "Ishnu-alah.", "Elune-adore, friend.", "May the stars light your way." },
        bye    = { "Elune be with you.", "Ishnu-dal-dieb.", "Until the moon rises again." },
        help   = { "To me, friends – I need aid!", "I am pressed hard – help!" },
        cheer  = { "Elune smiles upon us!", "A graceful victory!", "Well fought, sisters and brothers!" },
        heal   = { "I need healing!", "My strength fades – heal me!" },
    },
    Gnome = {
        warCry = { "For Gnomeregan! Charge!", "Size isn't everything – attack!", "Engage the overdrive!" },
        joke   = { "I'm not short, I'm concentrated awesome!", "My last invention only exploded a little!", "Who needs height when you have rockets?" },
        oom    = { "Mana reserves depleted – recalibrating!", "Out of mana – brief maintenance pause!" },
        greet  = { "Hello there! Tinkered anything today?", "Greetings! Mind the gears!", "Hi! Great to see you!" },
        bye    = { "Keep your cogs turning!", "Bye! Off to tinker!", "Safe travels – and mind the explosions!" },
        help   = { "Help! Tiny gnome in big trouble!", "Requesting immediate assistance!" },
        cheer  = { "Calculations correct – victory!", "Spectacular! Simply spectacular!", "Woohoo! Science wins again!" },
        heal   = { "I need healing – structural integrity failing!", "Patch me up, please!" },
    },
    Default = {
        warCry = { "Attack!", "Charge!", "Into battle!", "No retreat – forward!" },
        joke   = { "I'd tell a joke, but the murlocs stole my punchline.", "Mrglglgl! ...sorry, wrong language.", "My bags are full – of bad jokes." },
        oom    = { "Out of mana – need to drink!", "OOM – give me a moment!", "Mana's empty, back in a sec!" },
        greet  = { "Hello!", "Greetings!", "Hi there – good to see you!" },
        bye    = { "Bye!", "See you later!", "Safe travels!" },
        help   = { "Help!", "I need help here!", "Backup, please!" },
        cheer  = { "Well done!", "Great job!", "Victory!" },
        heal   = { "I need healing!", "Heal me, please!", "Could use a heal!" },
    },
}

local function PickEN(category)
    local _, raceToken = UnitRace("player")
    local race = SEW.Voices.LinesEN[raceToken or ""] or SEW.Voices.LinesEN.Default
    local pool = race[category] or SEW.Voices.LinesEN.Default[category]
    if type(pool) == "table" and #pool > 0 then
        return pool[math.random(#pool)]
    end
    return nil
end

-- Bestehende (deutsche) PickLine-Logik umhüllen
local origPick = SEW.Voices.PickLine
function SEW.Voices:PickLine(category, ...)
    if not category then return nil end
    if SEW.lang == "en" then
        return PickEN(category)
    end
    return origPick(self, category, ...)
end
