local _, SEW = ...

-- =====================================================================
--  Automatische Reaktionen (alle standardmäßig AUS)
--  Hinweis: /sagen ist ohne Tastendruck vom Spiel gesperrt – daher nutzen
--  die Reaktionen nur Emotes, Gruppenchat und Flüstern.
-- =====================================================================

SEW.Auto = {}
local A = SEW.Auto
local COOLDOWN = 30
local lastFired = {}

A.List = {
    { key = "levelup",   label = "Stufenaufstieg: jubeln (+ Gruppenchat)" },
    { key = "groupjoin", label = "Gruppe beigetreten: Begrüßung im Gruppenchat" },
    { key = "trade",     label = "Handel abgeschlossen: bedanken (Emote + Flüstern)" },
    { key = "rez",       label = "Wiederbelebt: bedanken (Emote + Flüstern)" },
    { key = "duel",      label = "Duell: Sieg feiern / Niederlage mit Verbeugung" },
}

local function On(key)
    return SEW.db and SEW.db.auto and SEW.db.auto[key]
end

local function Ready(key)
    local now = GetTime()
    if lastFired[key] and now - lastFired[key] < COOLDOWN then return false end
    lastFired[key] = now
    return true
end

local function Later(sec, fn)
    if C_Timer and C_Timer.After then C_Timer.After(sec, fn) else fn() end
end

local function GroupChat(text)
    if text and text ~= "" and IsInGroup() then
        SendChatMessage(SEW:FillPlaceholders(text), IsInRaid() and "RAID" or "PARTY")
    end
end

local function Whisper(text, name)
    if text and name and name ~= "" then
        SendChatMessage(SEW:FillPlaceholders(text), "WHISPER", nil, name)
    end
end

-- Globale Formatstrings ("%1$s hat %2$s …") in Lua-Muster umwandeln
local function FormatToPattern(fmt)
    if not fmt then return nil end
    local p = fmt:gsub("([%(%)%.%+%-%*%?%[%]%^%$])", "%%%1")
    p = p:gsub("%%%d%%%$s", "(.+)"):gsub("%%s", "(.+)"):gsub("%%d", "(%%d+)")
    return "^" .. p .. "$"
end

local tradePartner, rezzer, rezTime
local frame = CreateFrame("Frame")

function A:Init()
    for _, ev in ipairs({ "PLAYER_LEVEL_UP", "GROUP_JOINED", "TRADE_SHOW", "UI_INFO_MESSAGE",
        "RESURRECT_REQUEST", "PLAYER_ALIVE", "PLAYER_UNGHOST", "CHAT_MSG_SYSTEM" }) do
        pcall(frame.RegisterEvent, frame, ev)
    end
    A.duelPattern = FormatToPattern(DUEL_WINNER_KNOCKOUT)
end

frame:SetScript("OnEvent", function(_, event, ...)
    if event == "PLAYER_LEVEL_UP" then
        local level = ...
        if On("levelup") and Ready("levelup") then
            DoEmote("CHEER")
            GroupChat(SEW.T("Stufe %d erreicht!"):format(level or UnitLevel("player")))
        end
    elseif event == "GROUP_JOINED" then
        if On("groupjoin") and Ready("groupjoin") then
            Later(2, function()
                GroupChat(SEW.Voices:PickLine("greet") or SEW.T("Hallo!"))
            end)
        end
    elseif event == "TRADE_SHOW" then
        tradePartner = UnitName("NPC")
    elseif event == "UI_INFO_MESSAGE" then
        local a, b = ...
        local msg = (type(b) == "string") and b or a
        if msg == ERR_TRADE_COMPLETE and On("trade") and Ready("trade") then
            DoEmote("THANK")
            Whisper(SEW.T("Danke für den Handel!"), tradePartner)
        end
    elseif event == "RESURRECT_REQUEST" then
        rezzer, rezTime = ..., GetTime()
    elseif event == "PLAYER_ALIVE" or event == "PLAYER_UNGHOST" then
        if rezzer and rezTime and GetTime() - rezTime < 120 and not UnitIsDeadOrGhost("player") then
            local name = rezzer
            rezzer = nil
            if On("rez") and Ready("rez") then
                DoEmote("THANK")
                Whisper(SEW.T("Danke für den Rez!"), name)
            end
        end
    elseif event == "CHAT_MSG_SYSTEM" then
        local msg = ...
        if A.duelPattern and On("duel") and msg then
            local winner, loser = msg:match(A.duelPattern)
            local me = UnitName("player")
            if winner and Ready("duel") then
                if winner == me then
                    DoEmote("FLEX")
                elseif loser == me then
                    DoEmote("BOW")
                    Whisper(SEW.T("Gutes Duell!"), winner)
                end
            end
        end
    end
end)
