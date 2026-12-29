local _, SEW = ...

SEW.VERSION = "1.1.0"
SEW.lastChatTime = {}

local eventFrame = CreateFrame("Frame")
for _, ev in ipairs({
    "ADDON_LOADED", "TRADE_SHOW", "TRADE_CLOSED", "TRADE_SKILL_SHOW", "TRADE_SKILL_CLOSE",
    "AUCTION_HOUSE_SHOW", "AUCTION_HOUSE_CLOSED", "BANKFRAME_OPENED", "BANKFRAME_CLOSED",
    "MAIL_SHOW", "MAIL_CLOSED", "MERCHANT_SHOW", "MERCHANT_CLOSED",
}) do
    pcall(eventFrame.RegisterEvent, eventFrame, ev)
end

local FLAGS = {
    TRADE_SHOW = { "tradeOpen", true }, TRADE_CLOSED = { "tradeOpen", false },
    TRADE_SKILL_SHOW = { "craftOpen", true }, TRADE_SKILL_CLOSE = { "craftOpen", false },
    AUCTION_HOUSE_SHOW = { "auctionOpen", true }, AUCTION_HOUSE_CLOSED = { "auctionOpen", false },
    BANKFRAME_OPENED = { "bankOpen", true }, BANKFRAME_CLOSED = { "bankOpen", false },
    MAIL_SHOW = { "mailOpen", true }, MAIL_CLOSED = { "mailOpen", false },
    MERCHANT_SHOW = { "merchantOpen", true }, MERCHANT_CLOSED = { "merchantOpen", false },
}

local function Default(t, k, v)
    if t[k] == nil then t[k] = v end
end

eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" and arg1 == "SmartEmoteWheel" then
        SmartEmoteWheelDB = SmartEmoteWheelDB or {}
        SmartEmoteWheelCharDB = SmartEmoteWheelCharDB or {}
        local db = SmartEmoteWheelDB
        Default(db, "manualContext", "AUTO")
        Default(db, "chatCooldown", 4)
        Default(db, "localSoundId", 0)
        Default(db, "enableVoiceLines", true)
        Default(db, "enableClassLines", true)
        Default(db, "pinPosition", false)
        Default(db, "language", "auto")
        Default(db, "holdMode", false)
        Default(db, "numberKeys", true)
        Default(db, "secondPage", true)
        Default(db, "padEnabled", true)
        Default(db, "padStick", "Right")
        Default(db, "padCenter", true)
        Default(db, "padReleaseFires", false)
        Default(db, "auto", {})
        Default(db, "customContexts", {})
        SEW.db = db
        SEW.charDB = SmartEmoteWheelCharDB
        SEW:ResolveLanguage()
        SEW.Contexts:ApplyLanguage()
        SEW.Contexts:EnsureSavedProfiles()
        if SEW.Auto and SEW.Auto.Init then SEW.Auto:Init() end

        local pInfo = SEW.Voices:GetPlayerInfo()
        print(string.format(
            "|cff33ff99SmartEmoteWheel|r " .. SEW.T("v%s geladen (%s / %s, 10 Kontexte). Befehle: /sew, /sew config, /sew help"),
            SEW.VERSION,
            pInfo.localizedRace,
            SEW.T(pInfo.sexLabel)
        ))
    elseif FLAGS[event] then
        SEW.Contexts[FLAGS[event][1]] = FLAGS[event][2]
    end
end)

-- Charakter-Profil ein-/ausschalten. Beim ersten Einschalten wird das
-- Account-Profil als Startpunkt kopiert.
local function DeepCopy(t)
    if type(t) ~= "table" then return t end
    local c = {}
    for k, v in pairs(t) do c[k] = DeepCopy(v) end
    return c
end
SEW.DeepCopy = DeepCopy

function SEW:SetCharProfile(on)
    if on and not (SEW.charDB.profiles and next(SEW.charDB.profiles)) then
        SEW.charDB.profiles = DeepCopy(SEW.db.profiles or {})
    end
    SEW.charDB.useOwn = on and true or false
    SEW.Contexts:ApplyLanguage()
    SEW.Contexts:EnsureSavedProfiles()
end

-- ---------------------------------------------------------------------
-- Texte: mehrere Varianten (getrennt durch ##) und Platzhalter
-- ---------------------------------------------------------------------
function SEW:SplitLines(text)
    local out = {}
    if not text or text == "" then return out end
    for raw in (text .. "##"):gmatch("(.-)##") do
        local part = raw:match("^%s*(.-)%s*$")
        if part ~= "" then out[#out + 1] = part end
    end
    return out
end

function SEW:FillPlaceholders(text)
    if not text or not text:find("%", 1, true) then return text end
    local function targetName()
        local n = UnitExists("target") and UnitName("target")
        return n or SEW.T("Freund")
    end
    local repl = {
        t = targetName,
        n = function() return UnitName("player") or "" end,
        z = function() return (GetRealZoneText and GetRealZoneText()) or "" end,
        s = function()
            local sub = GetSubZoneText and GetSubZoneText() or ""
            return (sub ~= "" and sub) or ((GetRealZoneText and GetRealZoneText()) or "")
        end,
        c = function() return (UnitClass("player")) or "" end,
        r = function() return (UnitRace("player")) or "" end,
        l = function() return tostring(UnitLevel("player") or "") end,
        g = function() return (GetGuildInfo and GetGuildInfo("player")) or "" end,
    }
    return (text:gsub("%%(%a)", function(k)
        local f = repl[k]
        return f and f() or ("%" .. k)
    end))
end

function SEW:ResolveChatText(slot)
    if not slot then return nil end
    local text
    if SEW.db and SEW.db.enableVoiceLines and slot.voiceCategory then
        local picked = SEW.Voices:PickLine(slot.voiceCategory)
        if picked and picked ~= "" then text = picked end
    end
    if not text then
        local lines = SEW:SplitLines(slot.chat)
        if #lines > 0 then text = lines[math.random(#lines)] end
    end
    return SEW:FillPlaceholders(text)
end

-- Slash-Befehle wie aus dem Chat ausführen (nur nicht-geschützte Befehle)
function SEW:RunMacro(macro)
    local lines = SEW:SplitLines(macro)
    if #lines == 0 then return end
    local eb = (ChatFrame1EditBox) or (DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.editBox)
    if not eb or not ChatEdit_SendText then return end
    for _, raw in ipairs(lines) do
        local line = SEW:FillPlaceholders(raw)
        if line:sub(1, 1) ~= "/" then line = "/" .. line end
        eb:SetText(line)
        ChatEdit_SendText(eb, 0)
    end
end

function SEW:ExecuteSlot(slot, presetText)
    if not slot then return end

    if slot.emote and slot.emote ~= "" then
        local targetUnit = (slot.useTarget ~= false and UnitExists("target")) and "target" or nil
        DoEmote(slot.emote, targetUnit)
    end

    local chatText = presetText or SEW:ResolveChatText(slot)
    if chatText and chatText ~= "" then
        local now = GetTime()
        local cd = (SEW.db and SEW.db.chatCooldown) or 4
        local key = slot.voiceCategory or slot.title or "default"
        local last = SEW.lastChatTime[key]
        if not last or (now - last) >= cd then
            SEW.lastChatTime[key] = now
            if slot.chatGroup and IsInGroup() then
                SendChatMessage(chatText, IsInRaid() and "RAID" or "PARTY")
            elseif slot.chatChannel then
                SendChatMessage(chatText, slot.chatChannel)
            end
        end
    end

    if slot.macro and slot.macro ~= "" then
        SEW:RunMacro(slot.macro)
    end

    if SEW.db and SEW.db.localSoundId and SEW.db.localSoundId > 0 then
        PlaySound(SEW.db.localSoundId, "Master")
    end
end

local function Msg(text)
    print("|cff33ff99SmartEmoteWheel|r: " .. text)
end

SLASH_SMARTEMOTEWHEEL1 = "/sew"
SlashCmdList["SMARTEMOTEWHEEL"] = function(msg)
    msg = (msg or ""):match("^%s*(.-)%s*$")
    local cmd, rest = msg:match("^(%S+)%s*(.-)$")
    cmd = (cmd or ""):upper()
    rest = (rest or ""):upper()

    if cmd == "" then
        SEW:ToggleWheel()
    elseif cmd == "CONFIG" or cmd == "OPT" or cmd == "MENU" then
        if SEW.ToggleConfig then SEW:ToggleConfig() end
    elseif cmd == "AUTO" then
        SEW.db.manualContext = "AUTO"
        Msg(SEW.T("Kontext auf AUTOMATIK gesetzt."))
    elseif cmd == "CTX" and (SEW.DefaultProfiles[rest] or SEW.Contexts:IsCustom(rest)) then
        SEW.db.manualContext = rest
        Msg(SEW.T("Kontext fixiert auf |cffffd100%s|r."):format(SEW.Contexts:Label(rest)))
    elseif cmd == "VOICE" then
        SEW.db.enableVoiceLines = not SEW.db.enableVoiceLines
        Msg(SEW.T("Völker-Sprüche: %s"):format(SEW.db.enableVoiceLines and ("|cff00ff00" .. SEW.T("AN") .. "|r") or ("|cffff5555" .. SEW.T("AUS") .. "|r")))
    elseif cmd == "PIN" then
        SEW.db.pinPosition = not SEW.db.pinPosition
        Msg(SEW.T("Position fixieren: %s"):format(SEW.db.pinPosition and ("|cff00ff00" .. SEW.T("AN (gespeicherte Position)") .. "|r") or ("|cffffd100" .. SEW.T("AUS (Mauszeiger)") .. "|r")))
    elseif cmd == "HOLD" then
        SEW.db.holdMode = not SEW.db.holdMode
        Msg(SEW.T("Halten & Loslassen: %s"):format(SEW.db.holdMode and ("|cff00ff00" .. SEW.T("AN") .. "|r") or ("|cffff5555" .. SEW.T("AUS") .. "|r")))
    elseif cmd == "PAD" or cmd == "CONTROLLER" or cmd == "GAMEPAD" then
        if rest:upper() == "LEFT" or rest:upper() == "LINKS" then
            SEW.db.padStick = "Left"; Msg(SEW.T("Controller: linker Stick wählt die Slots."))
        elseif rest:upper() == "RIGHT" or rest:upper() == "RECHTS" then
            SEW.db.padStick = "Right"; Msg(SEW.T("Controller: rechter Stick wählt die Slots."))
        else
            SEW.db.padEnabled = not SEW.db.padEnabled
            Msg(SEW.T("Controller-Steuerung: %s"):format(SEW.db.padEnabled and ("|cff00ff00" .. SEW.T("AN") .. "|r") or ("|cffff5555" .. SEW.T("AUS") .. "|r")))
            if not C_GamePad then Msg(SEW.T("Dieser Client bietet keine Gamepad-Funktionen.")) end
        end
    elseif cmd == "RESETPOS" then
        SEW.db.wheelPos = nil
        if SEW.ResetWheelPosition then SEW:ResetWheelPosition() end
        Msg(SEW.T("Rad-Position zurückgesetzt."))
    elseif cmd == "TESTVOICE" then
        local info = SEW.Voices:GetPlayerInfo()
        local cat = (rest ~= "" and rest) or "WARCRY"
        local map = { WARCRY = "warCry", JOKE = "joke", OOM = "oom", GREET = "greet", BYE = "bye", HELP = "help", CHEER = "cheer", HEAL = "heal" }
        local line = SEW:FillPlaceholders(SEW.Voices:PickLine(map[cat] or "warCry"))
        print(string.format("|cff33ff99SmartEmoteWheel|r [%s (%s) / %s]: %s", info.raceToken, SEW.T(info.sexLabel), cat, tostring(line)))
    elseif cmd == "LANG" or cmd == "LANGUAGE" or cmd == "SPRACHE" then
        local v = rest:lower()
        if v == "de" or v == "en" or v == "auto" then
            SEW.db.language = v
            Msg(SEW.T("Sprache geändert – bitte /reload eingeben."))
        else
            Msg("/sew lang de | en | auto  (" .. SEW.T("Sprache") .. ": " .. (SEW.db.language or "auto") .. ")")
        end
    else
        print("|cff33ff99SmartEmoteWheel|r v" .. SEW.VERSION .. " – " .. SEW.T("Befehle:"))
        print(SEW.T("  /sew – Rad öffnen/schließen | /sew config – Optionen"))
        print(SEW.T("  /sew pin | /sew resetpos | /sew auto | /sew ctx <KONTEXT> | /sew voice | /sew testvoice <KAT> | /sew lang de|en|auto"))
        print(SEW.T("  /sew hold – Halten & Loslassen an/aus"))
        print(SEW.T("  /sew pad – Controller-Steuerung an/aus | /sew pad left|right – Stick wählen"))
        print(SEW.T("  Platzhalter im Text: %t Ziel, %n Name, %z Zone, %s Gebiet, %c Klasse, %r Volk, %l Stufe, %g Gilde"))
        print(SEW.T("  Taste belegen: /sew config -> Knopf 'Taste' unten rechts, oder ESC > Tastaturbelegung > Addons"))
    end
end
