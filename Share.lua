local _, SEW = ...

-- =====================================================================
--  Profile teilen: als Text exportieren / importieren
--  Format: "SEW1!" + kodierte Tabelle. Zeichenketten werden so kodiert,
--  dass sie Kopieren & Einfügen in WoW-Textfeldern überstehen.
-- =====================================================================

SEW.Share = {}
local S = SEW.Share
local PREFIX = "SEW1!"

local function EscStr(s)
    return (s:gsub("[%%;|%s:{}]", function(c) return string.format("%%%02X", c:byte()) end))
end
local function UnescStr(s)
    return (s:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
end

local function Encode(v, out)
    local t = type(v)
    if t == "string" then
        out[#out + 1] = "s" .. EscStr(v) .. ";"
    elseif t == "number" then
        out[#out + 1] = "n" .. tostring(v) .. ";"
    elseif t == "boolean" then
        out[#out + 1] = v and "T" or "F"
    elseif t == "table" then
        out[#out + 1] = "{"
        for k, val in pairs(v) do
            if type(k) == "string" or type(k) == "number" then
                Encode(k, out)
                Encode(val, out)
            end
        end
        out[#out + 1] = "}"
    end
end

local function Decode(str, pos, depth)
    if depth > 8 then error("too deep") end
    local c = str:sub(pos, pos)
    if c == "s" then
        local e = str:find(";", pos, true); if not e then error("bad string") end
        return UnescStr(str:sub(pos + 1, e - 1)), e + 1
    elseif c == "n" then
        local e = str:find(";", pos, true); if not e then error("bad number") end
        local n = tonumber(str:sub(pos + 1, e - 1)); if not n then error("bad number") end
        return n, e + 1
    elseif c == "T" then
        return true, pos + 1
    elseif c == "F" then
        return false, pos + 1
    elseif c == "{" then
        local t = {}
        pos = pos + 1
        while str:sub(pos, pos) ~= "}" do
            if pos > #str then error("unterminated table") end
            local k, v
            k, pos = Decode(str, pos, depth + 1)
            v, pos = Decode(str, pos, depth + 1)
            t[k] = v
        end
        return t, pos + 1
    end
    error("unexpected '" .. c .. "'")
end

-- Nur bekannte Felder mit passenden Typen übernehmen
local SLOT_FIELDS = {
    title = "string", emote = "string", icon = "string", voiceCategory = "string",
    chat = "string", chatChannel = "string", chatGroup = "boolean", useTarget = "boolean", macro = "string",
}
local function CleanSlot(s)
    if type(s) ~= "table" then return nil end
    local c = {}
    for k, ty in pairs(SLOT_FIELDS) do
        if type(s[k]) == ty then c[k] = s[k] end
    end
    if c.chatChannel and c.chatChannel ~= "SAY" then c.chatChannel = nil end
    if not c.icon or c.icon == "" then c.icon = "Interface\\Icons\\INV_Misc_Note_01" end
    c.title = c.title or SEW.T("Slot")
    return c
end
local function CleanSlots(slots)
    if type(slots) ~= "table" then return nil end
    local out = {}
    for i = 1, SEW.MAX_SLOTS do
        out[i] = CleanSlot(slots[i])
    end
    return out
end

function S:Export(kind, contextKey)
    local data
    if kind == "all" then
        data = { kind = "all", profiles = {}, custom = SEW.Contexts:GetCustom() }
        for k, p in pairs(SEW:Profiles()) do
            data.profiles[k] = { slots = p.slots }
        end
    else
        local p = SEW:Profiles()[contextKey]
        data = { kind = "ctx", key = contextKey, name = SEW.Contexts:Label(contextKey), slots = p and p.slots or {} }
    end
    local out = {}
    Encode(data, out)
    return PREFIX .. table.concat(out)
end

-- Gibt (true, Beschreibung) oder (false, Fehlertext) zurück
function S:Import(text, targetKey)
    text = (text or ""):gsub("%s", "")
    text = text:gsub("||", "|")
    if text:sub(1, #PREFIX) ~= PREFIX then
        return false, SEW.T("Kein gültiger SmartEmoteWheel-Code.")
    end
    local ok, data = pcall(function() return (Decode(text, #PREFIX + 1, 0)) end)
    if not ok or type(data) ~= "table" then
        return false, SEW.T("Code ist beschädigt oder unvollständig.")
    end
    local P = SEW:Profiles()
    if data.kind == "ctx" then
        local slots = CleanSlots(data.slots)
        if not slots or not targetKey then return false, SEW.T("Code ist beschädigt oder unvollständig.") end
        P[targetKey] = P[targetKey] or { slots = {} }
        P[targetKey].slots = slots
        SEW.Contexts:EnsureSavedProfiles()
        return true, SEW.T("Slots in „%s“ übernommen."):format(SEW.Contexts:Label(targetKey))
    elseif data.kind == "all" then
        if type(data.custom) == "table" then
            local list = {}
            for _, c in ipairs(data.custom) do
                if type(c) == "table" and type(c.key) == "string" and c.key:match("^CUSTOM_%d+$") then
                    list[#list + 1] = {
                        key = c.key, name = type(c.name) == "string" and c.name or c.key,
                        cond = type(c.cond) == "string" and c.cond or "ZONE",
                        value = type(c.value) == "string" and c.value or "", enabled = c.enabled ~= false,
                    }
                end
            end
            SEW.db.customContexts = list
        end
        local n = 0
        if type(data.profiles) == "table" then
            for k, p in pairs(data.profiles) do
                if type(k) == "string" and (SEW.DefaultProfiles[k] or SEW.Contexts:IsCustom(k)) and type(p) == "table" then
                    local slots = CleanSlots(p.slots)
                    if slots then
                        P[k] = P[k] or { slots = {} }
                        P[k].slots = slots
                        n = n + 1
                    end
                end
            end
        end
        SEW.Contexts:EnsureSavedProfiles()
        return true, SEW.T("%d Kontexte übernommen."):format(n)
    end
    return false, SEW.T("Kein gültiger SmartEmoteWheel-Code.")
end
