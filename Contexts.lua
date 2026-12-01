local _, SEW = ...
SEW.Contexts = {}
local I = "Interface\\Icons\\"
local A = "Interface\\AddOns\\SmartEmoteWheel\\Icons\\"
SEW.CustomIconPath = A

SEW.IconPresets = {
    -- Eigene Grafiken (64x64 TGA in Icons\)
    { cat = "Eigene", label = "Eigen: Gruß / Winken", path = A.."SEW_Gruss" },
    { cat = "Eigene", label = "Eigen: Witz / Humor", path = A.."SEW_Witz" },
    { cat = "Eigene", label = "Eigen: Kriegsruf / Kampf", path = A.."SEW_Kriegsruf" },
    { cat = "Eigene", label = "Eigen: Heilung / Hilfe", path = A.."SEW_Heilung" },
    { cat = "Eigene", label = "Eigen: Handel & Münzen", path = A.."sew_trade" },
    { cat = "Eigene", label = "Eigen: Angeln & Berufe", path = A.."sew_fishing" },
    { cat = "Eigene", label = "Eigen: Reiten & Reise", path = A.."sew_mount" },
    { cat = "Eigene", label = "Eigen: Tot & Geist", path = A.."sew_dead" },
    { cat = "Eigene", label = "Eigen: Mana & OOM", path = A.."sew_oom" },
    { cat = "Eigene", label = "Eigen: Warten", path = A.."sew_wait" },
    { cat = "Eigene", label = "Eigen: Folgen", path = A.."sew_follow" },
    { cat = "Eigene", label = "Eigen: Gratz & Geschenk", path = A.."sew_gratz" },
    { cat = "Eigene", label = "Eigen: Angriff", path = A.."sew_attack" },
    { cat = "Eigene", label = "Eigen: Verbeugen", path = A.."sew_bow" },
    { cat = "Eigene", label = "Eigen: Prost", path = A.."sew_cheers" },
    { cat = "Eigene", label = "Eigen: Tanzen", path = A.."sew_dance" },
    { cat = "Eigene", label = "Eigen: Rückzug / Flucht", path = A.."sew_flee" },
    { cat = "Eigene", label = "Eigen: Flirten", path = A.."sew_flirt" },
    { cat = "Eigene", label = "Eigen: Hilfe & Segen", path = A.."sew_help" },
    { cat = "Eigene", label = "Eigen: Gegner / Incoming", path = A.."sew_incoming" },
    { cat = "Eigene", label = "Eigen: Nein", path = A.."sew_no" },
    { cat = "Eigene", label = "Eigen: Bereit", path = A.."sew_ready" },
    { cat = "Eigene", label = "Eigen: Entschuldigung", path = A.."sew_sorry" },
    { cat = "Eigene", label = "Eigen: Provozieren", path = A.."sew_taunt" },
    { cat = "Eigene", label = "Eigen: Jubel", path = A.."sew_cheer" },
    { cat = "Eigene", label = "Eigen: Zeigen", path = A.."sew_point" },
    { cat = "Eigene", label = "Horde: Wappen", path = A.."sew_horde_emblem" },
    { cat = "Eigene", label = "Horde: Orgrimmar", path = A.."sew_orgrimmar" },
    { cat = "Eigene", label = "Horde: Schamanen-Totem", path = A.."sew_shaman_totem" },
    { cat = "Eigene", label = "Horde: Tauren-Totem", path = A.."sew_tauren_totem" },
    { cat = "Eigene", label = "Allianz: Wappen", path = A.."sew_alliance_emblem" },
    { cat = "Eigene", label = "Allianz: Zwerge", path = A.."sew_alliance_dwarf" },
    { cat = "Eigene", label = "Allianz: Gnome", path = A.."sew_alliance_gnome" },
    { cat = "Eigene", label = "Allianz: Nachtelfen", path = A.."sew_alliance_nightelf" },

    -- Handel & Finanzen
    { cat = "Handel", label = "Münze Gold", path = I.."INV_Misc_Coin_02" },
    { cat = "Handel", label = "Münze Silber", path = I.."INV_Misc_Coin_01" },
    { cat = "Handel", label = "Münze Kupfer", path = I.."INV_Misc_Coin_03" },
    { cat = "Handel", label = "Taschenuhr", path = I.."INV_Misc_PocketWatch_01" },
    { cat = "Handel", label = "Beutel / Tasche", path = I.."INV_Misc_Bag_08" },
    { cat = "Handel", label = "Schlüssel", path = I.."INV_Misc_Key_03" },
    { cat = "Handel", label = "Schriftrolle", path = I.."INV_Misc_Note_01" },
    { cat = "Handel", label = "Schriftrolle (Siegel)", path = I.."INV_Scroll_03" },
    { cat = "Handel", label = "Buch / Foliant", path = I.."INV_Misc_Book_09" },
    { cat = "Handel", label = "Geschenk", path = I.."INV_Misc_Gift_01" },
    { cat = "Handel", label = "Rubin", path = I.."INV_Misc_Gem_Ruby_01" },
    { cat = "Handel", label = "Saphir", path = I.."INV_Misc_Gem_Sapphire_01" },
    { cat = "Handel", label = "Smaragd", path = I.."INV_Misc_Gem_Emerald_01" },
    { cat = "Handel", label = "Diamant / Kristall", path = I.."INV_Misc_Gem_Diamond_01" },

    -- Kampf, Gruppe & Taktik
    { cat = "Kampf", label = "Sturmangriff", path = I.."Ability_Warrior_Charge" },
    { cat = "Kampf", label = "Kriegsruf", path = I.."Ability_Warrior_BattleShout" },
    { cat = "Kampf", label = "Kriegsschrei", path = I.."Ability_Warrior_WarCry" },
    { cat = "Kampf", label = "Schildwall", path = I.."Ability_Warrior_ShieldWall" },
    { cat = "Kampf", label = "Rüstung zerreißen", path = I.."Ability_Warrior_Riposte" },
    { cat = "Kampf", label = "Spuren / Folgen", path = I.."Ability_Tracking" },
    { cat = "Kampf", label = "Mal des Jägers", path = I.."Ability_Hunter_MarkedForDeath" },
    { cat = "Kampf", label = "Gepard / Tempo", path = I.."Ability_Mount_JungleTiger" },
    { cat = "Kampf", label = "Verstohlenheit", path = I.."Ability_Stealth" },
    { cat = "Kampf", label = "Sprinten / Winken", path = I.."Ability_Rogue_Sprint" },
    { cat = "Kampf", label = "Bärengestalt", path = I.."Ability_Racial_BearForm" },
    { cat = "Kampf", label = "Katzengestalt", path = I.."Ability_Druid_CatForm" },
    { cat = "Kampf", label = "Reisegestalt", path = I.."Ability_Druid_TravelForm" },

    -- Heilung & Magie
    { cat = "Magie", label = "Hilfe / Opfersegen", path = I.."Spell_Holy_SealOfSacrifice" },
    { cat = "Magie", label = "Blitzheilung", path = I.."Spell_Holy_FlashHeal" },
    { cat = "Magie", label = "Gebet der Heilung", path = I.."Spell_Holy_PrayerOfHealing" },
    { cat = "Magie", label = "Machtwort: Schild", path = I.."Spell_Holy_PowerWordShield" },
    { cat = "Magie", label = "Seelenstärke", path = I.."Spell_Holy_WordFortitude" },
    { cat = "Magie", label = "Erneuerung", path = I.."Spell_Nature_Rejuvenation" },
    { cat = "Magie", label = "Mana / Totem", path = I.."Spell_Nature_ManaRegenTotem" },
    { cat = "Magie", label = "Feuerball / Flamme", path = I.."Spell_Fire_Fire" },
    { cat = "Magie", label = "Frostblitz / Eis", path = I.."Spell_Frost_FrostBolt02" },
    { cat = "Magie", label = "Arkane Magie", path = I.."Spell_Arcane_Arcane01" },
    { cat = "Magie", label = "Portal / Wirbel", path = I.."Spell_Arcane_PortalOrgrimmar" },
    { cat = "Magie", label = "Schattengestalt", path = I.."Spell_Shadow_Shadowform" },
    { cat = "Magie", label = "Furcht / Schatten", path = I.."Spell_Shadow_Possession" },

    -- RP, Emotes & Stimmung
    { cat = "RP", label = "Flöte / Musik", path = I.."INV_Misc_Flute_01" },
    { cat = "RP", label = "Trommel", path = I.."INV_Misc_Drum_01" },
    { cat = "RP", label = "Trank / Prost", path = I.."INV_Drink_05" },
    { cat = "RP", label = "Heiltrank", path = I.."INV_Potion_54" },
    { cat = "RP", label = "Manatrank", path = I.."INV_Potion_76" },
    { cat = "RP", label = "Brot", path = I.."INV_Misc_Food_15" },
    { cat = "RP", label = "Braten / Fleisch", path = I.."INV_Misc_Food_52" },
    { cat = "RP", label = "Apfel", path = I.."INV_Misc_Food_19" },
    { cat = "RP", label = "Käse", path = I.."INV_Misc_Food_37" },
    { cat = "RP", label = "Totenkopf", path = I.."INV_Misc_Bone_HumanSkull_01" },
    { cat = "RP", label = "Flirten / Bezaubern", path = I.."Spell_Shadow_Charm" },
    { cat = "RP", label = "Zeigen / Zielen", path = I.."Ability_Hunter_SniperShot" },
    { cat = "RP", label = "Nicken / Vision", path = I.."Spell_Holy_MindVision" },
    { cat = "RP", label = "Lachen / Brüllen", path = I.."Ability_Druid_DemoralizingRoar" },

    -- Waffen & Rüstung
    { cat = "Waffen", label = "Schwert", path = I.."INV_Sword_04" },
    { cat = "Waffen", label = "Zweihandschwert", path = I.."INV_Sword_39" },
    { cat = "Waffen", label = "Streitaxt", path = I.."INV_Axe_01" },
    { cat = "Waffen", label = "Zweihandaxt", path = I.."INV_Axe_04" },
    { cat = "Waffen", label = "Streitkolben", path = I.."INV_Mace_01" },
    { cat = "Waffen", label = "Dolch", path = I.."INV_Weapon_ShortBlade_05" },
    { cat = "Waffen", label = "Bogen", path = I.."INV_Weapon_Bow_01" },
    { cat = "Waffen", label = "Armbrust", path = I.."INV_Weapon_Crossbow_01" },
    { cat = "Waffen", label = "Stab", path = I.."INV_Staff_01" },
    { cat = "Waffen", label = "Schild", path = I.."INV_Shield_04" },

    -- Berufe & Materialien
    { cat = "Berufe", label = "Spitzhacke / Bergbau", path = I.."INV_Pick_02" },
    { cat = "Berufe", label = "Hammer / Schmied", path = I.."INV_Hammer_01" },
    { cat = "Berufe", label = "Angel / Angeln", path = I.."INV_Fishingpole_01" },
    { cat = "Berufe", label = "Kräuter / Blume", path = I.."INV_Misc_Flower_02" },
    { cat = "Berufe", label = "Leder / Fell", path = I.."INV_Misc_Pelt_Wolf_01" },
    { cat = "Berufe", label = "Erz / Barren", path = I.."INV_Ingot_02" },
    { cat = "Berufe", label = "Stoff / Ballen", path = I.."INV_Fabric_Wool_01" },
}

local function Mk(t,e,ic,vc,ch,grp)
    return {
        title = t,
        emote = e,
        icon = ic:find("\\", 1, true) and ic or I..ic,
        voiceCategory = vc,
        chat = ch,
        chatChannel = ch and "SAY" or nil,
        chatGroup = grp,
        useTarget = true,
    }
end

SEW.DefaultProfiles = {
    TRADE = {
        label = "Handel",
        slots = {
            Mk("Danke","THANK",A.."sew_trade"),
            Mk("Moment","WAIT",A.."sew_wait"),
            Mk("Deal","CHEER",A.."sew_trade",nil,"Passt für mich – Deal!"),
            Mk("Nein","NO",A.."sew_no"),
            Mk("Tschüss","BYE","INV_Misc_Note_01","bye","Tschüss!"),
            Mk("Zeigen","POINT",A.."sew_point"),
            Mk("Nicken","NOD","Spell_Holy_MindVision"),
            Mk("Lachen","LAUGH","Ability_Druid_DemoralizingRoar"),
        },
    },
    DEAD = {
        label = "Tot / Geist",
        slots = {
            Mk("Hilfe / Rez","HELPME",A.."SEW_Heilung","heal","Bin tot – brauche Wiederbelebung!",true),
            Mk("Warten","WAIT",A.."sew_wait",nil,"Laufe rein / warte auf Rez.",true),
            Mk("Sorry","APOLOGIZE",A.."sew_sorry",nil,"Sorry, mein Fehler!",true),
            Mk("Danke","THANK","Spell_Holy_PrayerOfHealing"),
            Mk("Zeigen","POINT",A.."sew_point"),
            Mk("Nicken","NOD","Spell_Holy_MindVision"),
            Mk("Lachen","LAUGH",A.."SEW_Witz","joke","Tja, Bodenprobe genommen!"),
            Mk("Tschüss","BYE",A.."sew_dead","bye","Bis gleich am Geistheiler!"),
        },
    },
    PVP = {
        label = "PvP / Arena",
        slots = {
            Mk("Angriff!","CHARGE",A.."sew_attack","warCry",nil,true),
            Mk("Hilfe!","HELPME",A.."sew_help","help","Brauche hier Hilfe!",true),
            Mk("Gegner!","INCOMING",A.."sew_incoming",nil,"Incoming!",true),
            Mk("Folgen","FOLLOW",A.."sew_follow"),
            Mk("Warten","WAIT",A.."sew_wait"),
            Mk("Jubel","CHEER",A.."sew_cheer","cheer","Stark gemacht!"),
            Mk("Provozieren","TAUNT",A.."sew_taunt"),
            Mk("Kriegsruf","ROAR",A.."SEW_Kriegsruf","warCry","Für die Horde!"),
        },
    },
    DUNGEON = {
        label = "Dungeon / Raid",
        slots = {
            Mk("Warten","WAIT",A.."sew_wait",nil,"Kurz warten bitte.",true),
            Mk("OOM","OOM",A.."sew_oom","oom","Kein Mana / OOM!",true),
            Mk("Pull / Los","CHARGE",A.."sew_attack","warCry","Pull läuft!",true),
            Mk("Danke","THANK","Spell_Holy_PrayerOfHealing"),
            Mk("Gratz","CONGRATULATE",A.."sew_gratz"),
            Mk("Heilung","HEALME",A.."SEW_Heilung","heal","Brauche Heilung!",true),
            Mk("Sorry","APOLOGIZE",A.."sew_sorry",nil,"Sorry, mein Fehler!",true),
            Mk("Bereit","READY",A.."sew_ready"),
        },
    },
    COMBAT = {
        label = "Kampf",
        slots = {
            Mk("Hilfe!","HELPME",A.."sew_help","help","Brauche Hilfe im Kampf!",true),
            Mk("OOM","OOM",A.."sew_oom","oom","Kein Mana mehr!",true),
            Mk("Heilung","HEALME","Spell_Holy_FlashHeal","heal","Brauche Heilung!",true),
            Mk("Angriff!","CHARGE",A.."sew_attack","warCry","Auf ihn!",true),
            Mk("Kriegsruf","ROAR",A.."SEW_Kriegsruf","warCry","Für Ehre und Sieg!"),
            Mk("Warten","WAIT",A.."sew_wait",nil,"Kurz halten!",true),
            Mk("Jubel","CHEER",A.."sew_cheer","cheer","Sauber erledigt!"),
            Mk("Rückzug","FLEE",A.."sew_flee",nil,"Zurückziehen!",true),
        },
    },
    GROUP_OUTDOOR = {
        label = "Gruppe (Welt)",
        slots = {
            Mk("Pull / Los","CHARGE",A.."sew_attack","warCry","Bereit – Pull!",true),
            Mk("Warten","WAIT",A.."sew_wait",nil,"Kurz warten bitte.",true),
            Mk("OOM","OOM",A.."sew_oom","oom","Kein Mana – kurz reggen.",true),
            Mk("Heilung","HEALME","Spell_Holy_FlashHeal","heal","Brauche Heilung!",true),
            Mk("Hilfe!","HELPME",A.."sew_help","help","Brauche Unterstützung!",true),
            Mk("Folgen","FOLLOW",A.."sew_follow"),
            Mk("Danke","THANK","Spell_Holy_PrayerOfHealing"),
            Mk("Gratz","CONGRATULATE",A.."sew_gratz"),
        },
    },
    MOUNTED = {
        label = "Reiten / Reise",
        slots = {
            Mk("Folgen","FOLLOW",A.."sew_follow",nil,"Ich reite hinterher!"),
            Mk("Warten","WAIT",A.."sew_wait",nil,"Kurz warten, bin unterwegs!"),
            Mk("Winken","WAVE","Ability_Rogue_Sprint"),
            Mk("Hallo","HELLO",A.."SEW_Gruss","greet","Grüße im Vorbeireiten!"),
            Mk("Zeigen","POINT",A.."sew_point"),
            Mk("Jubel","CHEER",A.."sew_cheer","cheer","Auf geht's!"),
            Mk("Bereit","READY",A.."sew_ready"),
            Mk("Tschüss","BYE",A.."sew_mount","bye","Gute Reise!"),
        },
    },
    FISHING_CRAFT = {
        label = "Berufe / Angeln",
        slots = {
            Mk("Warten","WAIT",A.."sew_wait",nil,"Bin gerade am Werkeln / Handwerken."),
            Mk("Prost","DRINK",A.."sew_cheers",nil,"Erstmal ein Schluck zwischendurch!"),
            Mk("Tanzen","DANCE",A.."sew_dance"),
            Mk("Witz","SILLY",A.."SEW_Witz","joke","Zeit für einen Spruch bei der Arbeit!"),
            Mk("Jubel","CHEER",A.."sew_fishing","cheer","Guter Fang / sauberes Stück!"),
            Mk("Gratz","CONGRATULATE",A.."sew_gratz"),
            Mk("Hallo","HELLO",A.."SEW_Gruss","greet","Moin – fleißig am Sammeln?"),
            Mk("Tschüss","BYE","INV_Misc_Pelt_Wolf_01","bye","Frohes Schaffen noch!"),
        },
    },
    CITY_RP = {
        label = "Stadt / RP",
        slots = {
            Mk("Hallo","HELLO",A.."SEW_Gruss","greet","Hallo!"),
            Mk("Winken","WAVE","Ability_Rogue_Sprint"),
            Mk("Tanzen","DANCE",A.."sew_dance"),
            Mk("Prost","DRINK",A.."sew_cheers"),
            Mk("Witz","SILLY",A.."SEW_Witz","joke","Haha!"),
            Mk("Flirten","FLIRT",A.."sew_flirt"),
            Mk("Verbeugen","BOW",A.."sew_bow"),
            Mk("Tschüss","BYE","INV_Misc_Coin_02","bye","Bis bald!"),
        },
    },
    WORLD = {
        label = "Welt",
        slots = {
            Mk("Hallo","HELLO",A.."SEW_Gruss","greet","Hallo!"),
            Mk("Folgen","FOLLOW",A.."sew_follow"),
            Mk("Hilfe","HELPME",A.."sew_help","help",nil,true),
            Mk("Danke","THANK","Spell_Holy_PrayerOfHealing"),
            Mk("Jubel","CHEER",A.."sew_cheer","cheer","Jubel!"),
            Mk("Zeigen","POINT",A.."sew_point"),
            Mk("Witz","SILLY",A.."SEW_Witz","joke","Haha!"),
            Mk("Kriegsruf","ROAR",A.."SEW_Kriegsruf","warCry","Für die Horde!"),
        },
    },
}

-- Seite 2 (Slots 9–16): allgemeine RP-Emotes für alle Kontexte
SEW.SLOTS_PER_PAGE = 8
SEW.MAX_SLOTS = 16
local EXTRA_SLOTS = {
    { "Winken", "WAVE", A.."SEW_Gruss" },
    { "Verbeugen", "BOW", A.."sew_bow" },
    { "Tanzen", "DANCE", A.."sew_dance" },
    { "Lachen", "LAUGH", A.."SEW_Witz" },
    { "Prost", "DRINK", A.."sew_cheers" },
    { "Danke", "THANK", A.."sew_trade" },
    { "Nein", "NO", A.."sew_no" },
    { "Weinen", "CRY", A.."sew_sorry" },
}
for _, prof in pairs(SEW.DefaultProfiles) do
    for i, e in ipairs(EXTRA_SLOTS) do
        prof.slots[8 + i] = Mk(e[1], e[2], e[3])
    end
end

SEW.ContextOrder = {
    "TRADE",
    "DEAD",
    "PVP",
    "DUNGEON",
    "COMBAT",
    "GROUP_OUTDOOR",
    "MOUNTED",
    "FISHING_CRAFT",
    "CITY_RP",
    "WORLD",
}

-- ---------------------------------------------------------------------
-- Sprache: Die Tabelle oben ist die deutsche Quelle. SEW.DefaultProfiles
-- wird daraus in der aktiven Sprache erzeugt.
-- ---------------------------------------------------------------------
SEW.DefaultProfilesSource = SEW.DefaultProfiles

local function LocalizeDefaults(lang)
    local out = {}
    for k, def in pairs(SEW.DefaultProfilesSource) do
        local p = { label = SEW.T(def.label, lang), slots = {} }
        for i, sl in ipairs(def.slots) do
            local c = {}
            for f, v in pairs(sl) do c[f] = v end
            c.title = SEW.T(sl.title, lang)
            c.chat = SEW.T(sl.chat, lang)
            p.slots[i] = c
        end
        out[k] = p
    end
    return out
end

SEW.DefaultProfiles = LocalizeDefaults(SEW.lang)

-- Anzeigename eines Kontexts in der aktiven Sprache
function SEW.Contexts:Label(key)
    local c = self:FindCustom(key)
    if c then return c.name end
    local src = SEW.DefaultProfilesSource[key]
    return src and SEW.T(src.label) or key
end

-- Nach dem Laden: Standards in der aktiven Sprache bauen und gespeicherte,
-- unveränderte Standard-Texte in die aktive Sprache umstellen.
function SEW.Contexts:ApplyLanguage()
    SEW.DefaultProfiles = LocalizeDefaults(SEW.lang)
    if not SEW.db then return end
    local P = SEW:Profiles()
    local langs = { "de", "en" }
    for k, src in pairs(SEW.DefaultProfilesSource) do
        local prof = P[k]
        if prof and type(prof.slots) == "table" then
            prof.label = SEW.T(src.label)
            for i = 1, SEW.MAX_SLOTS do
                local s = prof.slots[i]
                if s then
                    for _, d in ipairs(src.slots) do
                        for _, l in ipairs(langs) do
                            if s.title and s.title == SEW.T(d.title, l) then
                                s.title = SEW.T(d.title)
                            end
                            if s.chat and d.chat and s.chat == SEW.T(d.chat, l) then
                                s.chat = SEW.T(d.chat)
                            end
                        end
                    end
                end
            end
        end
    end
end

local function IsFishingRodEquipped()
    local mainHand = GetInventoryItemLink("player", 16)
    if not mainHand then return false end
    local lower = mainHand:lower()
    return lower:find("angel", 1, true) ~= nil or lower:find("fishing", 1, true) ~= nil
end

-- Aktive Profil-Tabelle: Account-weit oder eigenes Charakter-Profil
function SEW:Profiles()
    if not SEW.db then return nil end
    SEW.db.profiles = SEW.db.profiles or {}
    if SEW.charDB and SEW.charDB.useOwn then
        SEW.charDB.profiles = SEW.charDB.profiles or {}
        return SEW.charDB.profiles
    end
    return SEW.db.profiles
end

-- ---------------------------------------------------------------------
-- Eigene Kontexte (SEW.db.customContexts)
-- { key = "CUSTOM_1", name = "Auktionshaus", cond = "AUCTION", value = "", enabled = true }
-- ---------------------------------------------------------------------
SEW.CustomConditions = { "ZONE", "TARGET", "AUCTION", "BANK", "MAIL", "MERCHANT" }
SEW.CustomConditionLabels = {
    ZONE = "Zone / Gebiet enthält",
    TARGET = "Ziel-Name enthält",
    AUCTION = "Auktionshaus offen",
    BANK = "Bank offen",
    MAIL = "Briefkasten offen",
    MERCHANT = "Händler offen",
}

function SEW.Contexts:GetCustom()
    if not SEW.db then return {} end
    SEW.db.customContexts = SEW.db.customContexts or {}
    return SEW.db.customContexts
end

function SEW.Contexts:FindCustom(key)
    for i, c in ipairs(self:GetCustom()) do
        if c.key == key then return c, i end
    end
end

function SEW.Contexts:IsCustom(key)
    return self:FindCustom(key) ~= nil
end

function SEW.Contexts:GetOrder()
    local order = {}
    for _, k in ipairs(SEW.ContextOrder) do order[#order + 1] = k end
    for _, c in ipairs(self:GetCustom()) do order[#order + 1] = c.key end
    return order
end

-- Standardwerte eines Kontexts (eigene Kontexte starten wie "Welt")
function SEW.Contexts:GetDefault(key)
    return SEW.DefaultProfiles[key] or SEW.DefaultProfiles.WORLD
end

function SEW.Contexts:AddCustom(name)
    local list = self:GetCustom()
    local n = 1
    while self:FindCustom("CUSTOM_" .. n) do n = n + 1 end
    local c = { key = "CUSTOM_" .. n, name = name or ("#" .. n), cond = "ZONE", value = "", enabled = true }
    list[#list + 1] = c
    self:EnsureSavedProfiles()
    return c
end

function SEW.Contexts:RemoveCustom(key)
    local c, i = self:FindCustom(key)
    if not c then return end
    table.remove(self:GetCustom(), i)
    local P = SEW:Profiles()
    if P then P[key] = nil end
    if SEW.db.manualContext == key then SEW.db.manualContext = "AUTO" end
end

local function Contains(hay, needle)
    if not hay or not needle or needle == "" then return false end
    return hay:lower():find(needle:lower(), 1, true) ~= nil
end

function SEW.Contexts:MatchCustom(c)
    if not c.enabled then return false end
    if c.cond == "ZONE" then
        return Contains(GetRealZoneText and GetRealZoneText(), c.value) or Contains(GetSubZoneText and GetSubZoneText(), c.value)
            or Contains(GetZoneText and GetZoneText(), c.value)
    elseif c.cond == "TARGET" then
        return UnitExists("target") and Contains(UnitName("target"), c.value)
    elseif c.cond == "AUCTION" then
        return self.auctionOpen
    elseif c.cond == "BANK" then
        return self.bankOpen
    elseif c.cond == "MAIL" then
        return self.mailOpen
    elseif c.cond == "MERCHANT" then
        return self.merchantOpen
    end
    return false
end

local function CopySlot(src)
    if type(src) ~= "table" then return nil end
    local c = {}
    for k, v in pairs(src) do c[k] = v end
    return c
end
SEW.CopySlot = CopySlot

-- Icons, die es im Forever-Client nicht gibt -> Ersatz
local BROKEN_ICONS = {
    [I.."Spell_Shadow_MindTwister"] = I.."Ability_Hunter_SniperShot",
    [I.."INV_Misc_ScrollUnrolled_01"] = I.."INV_Scroll_03",
    [I.."Ability_Warrior_ChallengerShout"] = I.."Ability_Warrior_WarCry",
}

function SEW.Contexts:EnsureSavedProfiles()
    if not SEW.db then return end
    local P = SEW:Profiles()
    for _, prof in pairs(P) do
        if type(prof.slots) == "table" then
            for i = 1, SEW.MAX_SLOTS do
                local sl = prof.slots[i]
                if sl and sl.icon and BROKEN_ICONS[sl.icon] then sl.icon = BROKEN_ICONS[sl.icon] end
            end
        end
    end
    for k, def in pairs(SEW.DefaultProfiles) do
        if not P[k] or type(P[k].slots) ~= "table" then
            local c = { label = def.label, slots = {} }
            for i = 1, SEW.MAX_SLOTS do c.slots[i] = CopySlot(def.slots[i]) end
            P[k] = c
        else
            P[k].label = P[k].label or def.label
            for i = 1, SEW.MAX_SLOTS do
                local s = P[k].slots[i]
                if not s or not s.icon or s.icon == "" or s.icon:find("INV_Misc_Head_Goblin_01", 1, true) then
                    P[k].slots[i] = CopySlot(def.slots[i])
                end
            end
        end
    end

    -- Eigene Kontexte: starten mit den Slots von "Welt"
    for _, cc in ipairs(self:GetCustom()) do
        if not P[cc.key] or type(P[cc.key].slots) ~= "table" then
            local def = SEW.DefaultProfiles.WORLD
            local c = { label = cc.name, slots = {} }
            for i = 1, SEW.MAX_SLOTS do c.slots[i] = CopySlot(def.slots[i]) end
            P[cc.key] = c
        end
    end

    -- Einmalige Migration (v0.7.0): unveränderte Standard-Slots bekommen die eigenen Icons.
    -- Frühere Standard-Icons, die inzwischen ersetzt wurden, gelten ebenfalls als "unverändert".
    local superseded = { [A.."SEW_Heilung"] = "HELPME", [A.."sew_mount"] = "READY" }
    if (SEW.db.schema or 0) < 8 then
        for k, def in pairs(SEW.DefaultProfiles) do
            local prof = P[k]
            for i = 1, SEW.MAX_SLOTS do
                local s, d = prof.slots[i], def.slots[i]
                if s and d and d.icon:find(A, 1, true) and s.title == d.title and s.emote == d.emote
                    and s.icon ~= d.icon
                    and (not (s.icon or ""):find(A, 1, true) or superseded[s.icon] == d.emote) then
                    s.icon = d.icon
                end
            end
        end
        SEW.db.schema = 8
    end
end

function SEW.Contexts:ResetProfile(k)
    local P = SEW:Profiles()
    if P and (SEW.DefaultProfiles[k] or self:IsCustom(k)) then
        P[k] = nil
        self:EnsureSavedProfiles()
    end
end

function SEW.Contexts:Detect()
    if self.tradeOpen then
        return "TRADE"
    end

    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then
        return "DEAD"
    end

    local inInst, iType = IsInInstance()
    if inInst and (iType == "pvp" or iType == "arena") then
        return "PVP"
    end
    if inInst and (iType == "party" or iType == "raid") then
        return "DUNGEON"
    end

    if UnitAffectingCombat and UnitAffectingCombat("player") then
        return "COMBAT"
    end

    for _, c in ipairs(self:GetCustom()) do
        if self:MatchCustom(c) then
            return c.key
        end
    end

    if IsInGroup and IsInGroup() then
        return "GROUP_OUTDOOR"
    end

    if IsMounted and IsMounted() then
        return "MOUNTED"
    end

    if self.craftOpen or IsFishingRodEquipped() then
        return "FISHING_CRAFT"
    end

    if IsResting and IsResting() then
        return "CITY_RP"
    end

    return "WORLD"
end

function SEW.Contexts:GetProfile(k)
    self:EnsureSavedProfiles()
    if SEW.db and SEW.db.manualContext and SEW.db.manualContext ~= "AUTO" then
        k = SEW.db.manualContext
    end
    local pool = SEW:Profiles() or SEW.DefaultProfiles
    if not pool[k] then k = "WORLD" end
    return pool[k] or pool.WORLD, k
end
