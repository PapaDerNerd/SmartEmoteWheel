local _, SEW = ...

SEW.VERSION = "0.8.2"
SEW.lastChatTime = {}

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("TRADE_SHOW")
eventFrame:RegisterEvent("TRADE_CLOSED")
eventFrame:RegisterEvent("TRADE_SKILL_SHOW")
eventFrame:RegisterEvent("TRADE_SKILL_CLOSE")

eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" and arg1 == "SmartEmoteWheel" then
        SmartEmoteWheelDB = SmartEmoteWheelDB or {}
        SmartEmoteWheelDB.manualContext = SmartEmoteWheelDB.manualContext or "AUTO"
        SmartEmoteWheelDB.chatCooldown = SmartEmoteWheelDB.chatCooldown or 4
        SmartEmoteWheelDB.localSoundId = SmartEmoteWheelDB.localSoundId or 0
        SmartEmoteWheelDB.enableVoiceLines = (SmartEmoteWheelDB.enableVoiceLines == nil) and true or SmartEmoteWheelDB.enableVoiceLines
        SmartEmoteWheelDB.pinPosition = (SmartEmoteWheelDB.pinPosition == nil) and false or SmartEmoteWheelDB.pinPosition
        SEW.db = SmartEmoteWheelDB
        SEW.Contexts:EnsureSavedProfiles()

        local pInfo = SEW.Voices:GetPlayerInfo()
        print(string.format(
            "|cff33ff99SmartEmoteWheel|r v%s geladen (%s / %s, 10 Kontexte). Befehle: /sew, /sew config, /sew help",
            SEW.VERSION,
            pInfo.localizedRace,
            pInfo.sexLabel
        ))
    elseif event == "TRADE_SHOW" then
        SEW.Contexts.tradeOpen = true
    elseif event == "TRADE_CLOSED" then
        SEW.Contexts.tradeOpen = false
    elseif event == "TRADE_SKILL_SHOW" then
        SEW.Contexts.craftOpen = true
    elseif event == "TRADE_SKILL_CLOSE" then
        SEW.Contexts.craftOpen = false
    end
end)

function SEW:ResolveChatText(slot)
    if SEW.db and SEW.db.enableVoiceLines and slot.voiceCategory then
        local picked = SEW.Voices:PickLine(slot.voiceCategory)
        if picked and picked ~= "" then
            return picked
        end
    end
    return slot.chat
end

function SEW:ExecuteSlot(slot)
    if not slot then return end

    if slot.emote and slot.emote ~= "" then
        local targetUnit = (slot.useTarget and UnitExists("target")) and "target" or nil
        DoEmote(slot.emote, targetUnit)
    end

    local chatText = SEW:ResolveChatText(slot)
    if chatText and chatText ~= "" then
        local now = GetTime()
        local cd = (SEW.db and SEW.db.chatCooldown) or 4
        local key = slot.voiceCategory or slot.title or "default"
        local last = SEW.lastChatTime[key] or 0
        if (now - last) >= cd then
            SEW.lastChatTime[key] = now
            if slot.chatGroup and IsInGroup() then
                SendChatMessage(chatText, IsInRaid() and "RAID" or "PARTY")
            elseif slot.chatChannel then
                SendChatMessage(chatText, slot.chatChannel)
            end
        end
    end

    if SEW.db and SEW.db.localSoundId and SEW.db.localSoundId > 0 then
        PlaySound(SEW.db.localSoundId, "Master")
    end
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
        if SEW.ToggleConfig then
            SEW:ToggleConfig()
        end
    elseif cmd == "AUTO" then
        SEW.db.manualContext = "AUTO"
        print("|cff33ff99SmartEmoteWheel|r: Kontext auf AUTOMATIK gesetzt.")
    elseif cmd == "CTX" and SEW.DefaultProfiles[rest] then
        SEW.db.manualContext = rest
        print("|cff33ff99SmartEmoteWheel|r: Kontext fixiert auf |cffffd100" .. rest .. "|r.")
    elseif cmd == "VOICE" then
        SEW.db.enableVoiceLines = not SEW.db.enableVoiceLines
        print("|cff33ff99SmartEmoteWheel|r: Rassen-/Geschlechts-Sprüche: " .. (SEW.db.enableVoiceLines and "|cff00ff00AN|r" or "|cffff5555AUS|r"))
    elseif cmd == "PIN" then
        SEW.db.pinPosition = not SEW.db.pinPosition
        print("|cff33ff99SmartEmoteWheel|r: Position fixieren: " .. (SEW.db.pinPosition and "|cff00ff00AN (gespeicherte Position)|r" or "|cffffd100AUS (Mauszeiger)|r"))
    elseif cmd == "RESETPOS" then
        SEW.db.wheelPos = nil
        if SEW.ResetWheelPosition then
            SEW:ResetWheelPosition()
        end
        print("|cff33ff99SmartEmoteWheel|r: Rad-Position zurückgesetzt.")
    elseif cmd == "TESTVOICE" then
        local info = SEW.Voices:GetPlayerInfo()
        local cat = (rest ~= "" and rest) or "WARCRY"
        local map = { WARCRY = "warCry", JOKE = "joke", OOM = "oom", GREET = "greet", BYE = "bye", HELP = "help", CHEER = "cheer", HEAL = "heal" }
        local line = SEW.Voices:PickLine(map[cat] or "warCry")
        print(string.format("|cff33ff99SmartEmoteWheel|r [%s (%s) / %s]: %s", info.raceToken, info.sexLabel, cat, tostring(line)))
    else
        print("|cff33ff99SmartEmoteWheel|r v" .. SEW.VERSION .. " – Befehle:")
        print("  /sew – Rad öffnen/schließen | /sew config – Optionen")
        print("  /sew pin | /sew resetpos | /sew auto | /sew ctx <KONTEXT> | /sew voice | /sew testvoice <KAT>")
        print("  Taste belegen: /sew config -> Button 'Taste' unten rechts, oder ESC > Tastaturbelegung > AddOns/Weitere")
    end
end

