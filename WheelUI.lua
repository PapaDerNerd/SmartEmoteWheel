local _, SEW = ...
local WHEEL_RADIUS, DEADZONE, NUM_SLOTS = 95, 26, 8
local FALLBACK_ICON = "Interface\\Icons\\INV_Misc_Note_01"
local f = CreateFrame("Frame", "SmartEmoteWheelFrame", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
f:SetSize(300, 300); f:SetFrameStrata("DIALOG"); f:SetMovable(true); f:EnableMouse(true); f:RegisterForDrag("LeftButton"); f:Hide()
f:SetScript("OnDragStart", f.StartMoving)
f:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    if SEW.db then
        local p, _, rp, x, y = self:GetPoint(1)
        SEW.db.wheelPos = { point = p or "CENTER", relPoint = rp or "CENTER", x = x or 0, y = y or 0 }
        SEW.db.pinPosition = true
    end
end)
-- Optionen-Button: oben am Rad, mit Zahnrad-Symbol und Tooltip
local optBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
optBtn:SetSize(96, 22); optBtn:SetPoint("TOP", 0, -2); optBtn:SetText("    " .. SEW.T("Optionen"))
optBtn.gear = optBtn:CreateTexture(nil, "OVERLAY"); optBtn.gear:SetSize(16, 16); optBtn.gear:SetPoint("LEFT", 8, 0)
optBtn.gear:SetTexture("Interface\\Icons\\INV_Misc_Gear_01"); optBtn.gear:SetTexCoord(0.07, 0.93, 0.07, 0.93)
optBtn:SetScript("OnClick", function() SEW:HideWheel(); if SEW.ToggleConfig then SEW:ToggleConfig() end end)
optBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP"); GameTooltip:SetText(SEW.T("SmartEmoteWheel – Optionen"), 1, 0.82, 0)
    GameTooltip:AddLine(SEW.T("Slots, Symbole, Emotes und Sprüche pro Kontext anpassen."), 0.9, 0.9, 0.9, true); GameTooltip:Show()
end)
optBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
-- Dezenter runder Hintergrund hinter dem Rad
local ring = f:CreateTexture(nil, "BACKGROUND"); ring:SetSize(250, 250); ring:SetPoint("CENTER", 0, 0)
ring:SetTexture("Interface\\Minimap\\UI-Minimap-Background"); ring:SetVertexColor(0, 0, 0, 0.55)
local centerLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge"); centerLabel:SetPoint("CENTER", 0, 14); centerLabel:SetText("SmartWheel")
local contextLabel = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); contextLabel:SetPoint("CENTER", 0, -4)
local previewLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); previewLabel:SetPoint("CENTER", 0, -22); previewLabel:SetWidth(135); previewLabel:SetWordWrap(true); previewLabel:SetTextColor(0.75, 0.95, 0.85)
local dragHint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall"); dragHint:SetPoint("BOTTOM", 0, 8); dragHint:SetText(SEW.T("Ziehen zum Verschieben | /sew config"))
local slotButtons, activeSlots, cachedPreviewText = {}, {}, {}
for i = 1, NUM_SLOTS do
    local a = (i - 1) * (2 * math.pi / NUM_SLOTS) - (math.pi / 2)
    local b = CreateFrame("Button", nil, f); b:SetSize(44, 44); b:SetPoint("CENTER", math.cos(a) * WHEEL_RADIUS, math.sin(a) * WHEEL_RADIUS)
    b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetAllPoints(); b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.highlight = b:CreateTexture(nil, "OVERLAY"); b.highlight:SetAllPoints(); b.highlight:SetTexture("Interface\\Buttons\\CheckButtonHilight"); b.highlight:SetBlendMode("ADD"); b.highlight:Hide()
    b:SetScript("OnClick", function()
        if b.slotData then
            local ex = cachedPreviewText[i] and setmetatable({ chat = cachedPreviewText[i], voiceCategory = nil }, { __index = b.slotData }) or b.slotData
            SEW:ExecuteSlot(ex)
        end
        SEW:HideWheel()
    end)
    slotButtons[i] = b
end
local function GetHoveredSlotIndex()
    local s = UIParent:GetEffectiveScale(); local cx, cy = f:GetCenter()
    if not cx or not cy then return nil end
    local mx, my = GetCursorPosition(); mx, my = mx / s, my / s
    local dx, dy = mx - cx, my - cy
    local dist = math.sqrt(dx * dx + dy * dy)
    if dist < DEADZONE or dist > WHEEL_RADIUS + 40 then return nil end
    local ang = math.atan2(dy, dx) + (math.pi / 2); if ang < 0 then ang = ang + 2 * math.pi end
    local sec = (2 * math.pi) / NUM_SLOTS
    return math.floor((ang + sec / 2) / sec) % NUM_SLOTS + 1
end
function SEW:ApplyWheelPosition()
    f:ClearAllPoints()
    if SEW.db and SEW.db.pinPosition and SEW.db.wheelPos then
        local p = SEW.db.wheelPos; f:SetPoint(p.point or "CENTER", UIParent, p.relPoint or "CENTER", p.x or 0, p.y or 0); return
    end
    local s = UIParent:GetEffectiveScale(); local mx, my = GetCursorPosition()
    f:SetPoint("CENTER", UIParent, "BOTTOMLEFT", mx / s, my / s)
end
function SEW:ResetWheelPosition() f:ClearAllPoints(); f:SetPoint("CENTER", UIParent, "CENTER", 0, 0) end
function SEW:RefreshWheel()
    local prof, key = SEW.Contexts:GetProfile(SEW.Contexts:Detect())
    activeSlots = prof.slots; wipe(cachedPreviewText)
    contextLabel:SetText(SEW.Contexts:Label(key) .. ((SEW.db and SEW.db.manualContext ~= "AUTO") and " [Fix]" or " [Auto]") .. ((SEW.db and SEW.db.pinPosition) and " [Pin]" or ""))
    previewLabel:SetText("")
    for i = 1, NUM_SLOTS do
        local s = activeSlots[i] or {}; local b = slotButtons[i]; b.slotData = s
        b.icon:SetTexture(s.icon or FALLBACK_ICON); cachedPreviewText[i] = SEW:ResolveChatText(s); b:Show()
    end
end
function SEW:ShowWheel()
    optBtn:SetText("    " .. SEW.T("Optionen")); dragHint:SetText(SEW.T("Ziehen zum Verschieben | /sew config"))
    SEW:ApplyWheelPosition(); SEW:RefreshWheel(); f:Show() end
function SEW:HideWheel() f:Hide(); previewLabel:SetText(""); for i = 1, NUM_SLOTS do slotButtons[i].highlight:Hide() end end
function SEW:ToggleWheel() if f:IsShown() then SEW:HideWheel() else SEW:ShowWheel() end end
f:SetScript("OnUpdate", function()
    local h = (not optBtn:IsMouseOver()) and GetHoveredSlotIndex() or nil
    for i = 1, NUM_SLOTS do
        if i == h and activeSlots[i] then
            slotButtons[i].highlight:Show(); centerLabel:SetText(activeSlots[i].title or SEW.T("Slot")); previewLabel:SetText(cachedPreviewText[i] or "")
        else slotButtons[i].highlight:Hide() end
    end
    if not h then centerLabel:SetText("SmartWheel"); previewLabel:SetText("") end
end)
-- Taste: nur öffnen/schließen. Ausgelöst wird ausschließlich per Mausklick auf einen Slot.
function SmartEmoteWheel_OnKeyDown()
    SEW:ToggleWheel()
end
-- ESC schließt das Rad ebenfalls (ohne Auslösen)
tinsert(UISpecialFrames, "SmartEmoteWheelFrame")
BINDING_HEADER_SMARTEMOTEWHEEL = "SmartEmoteWheel"
BINDING_NAME_SMARTEMOTEWHEEL_TOGGLE = SEW.T("Rad öffnen / schließen")

-- Unsichtbarer Klick-Button: Ziel der Tastenbelegung aus den Optionen (SetBindingClick)
local toggleBtn = CreateFrame("Button", "SmartEmoteWheelToggleButton", UIParent)
toggleBtn:Hide()
toggleBtn:RegisterForClicks("AnyDown", "AnyUp")
local lastToggle = 0
toggleBtn:SetScript("OnClick", function()
    -- je nach Client kommt Down und Up an: nur einmal pro Tastendruck auslösen
    local now = GetTime()
    if now - lastToggle < 0.2 then return end
    lastToggle = now
    SmartEmoteWheel_OnKeyDown()
end)

-- Tastenbelegung: bevorzugt der Eintrag aus Bindings.xml, sonst Klick-Bindung
local BIND_CMD = "SMARTEMOTEWHEEL_TOGGLE"
local BIND_CLICK = "CLICK SmartEmoteWheelToggleButton:LeftButton"
function SEW:GetBoundKey()
    return GetBindingKey(BIND_CMD) or GetBindingKey(BIND_CLICK)
end
function SEW:SetWheelKey(key)
    if InCombatLockdown and InCombatLockdown() then
        print("|cff33ff99SmartEmoteWheel|r: " .. SEW.T("Im Kampf kann keine Taste belegt werden."))
        return false
    end
    -- alte Belegungen des Rads entfernen
    for _, cmd in ipairs({ BIND_CMD, BIND_CLICK }) do
        local k1, k2 = GetBindingKey(cmd)
        if k1 then SetBinding(k1) end
        if k2 then SetBinding(k2) end
    end
    if key then
        if not SetBinding(key, BIND_CMD) then
            SetBindingClick(key, "SmartEmoteWheelToggleButton")
        end
    end
    SaveBindings(GetCurrentBindingSet and GetCurrentBindingSet() or 1)
    return true
end
