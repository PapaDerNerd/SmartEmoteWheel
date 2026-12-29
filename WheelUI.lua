local _, SEW = ...
local WHEEL_RADIUS, DEADZONE, NUM_SLOTS = 95, 26, 8
local FALLBACK_ICON = "Interface\\Icons\\INV_Misc_Note_01"
local currentPage = 1
-- Controller: per Stick gewählter Slot (hat Vorrang vor der Maus, bis die Maus bewegt wird)
local padSel, lastMouseX, lastMouseY = nil, nil, nil
local PAD_SELECT, PAD_RELEASE = 0.55, 0.25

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
local pageLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); pageLabel:SetPoint("CENTER", 0, -48)
local dragHint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall"); dragHint:SetPoint("BOTTOM", 0, 8)
local padHint = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall"); padHint:SetPoint("BOTTOM", 0, 22)

local slotButtons, activeSlots, cachedPreviewText = {}, {}, {}

local function SlotIndex(i) return (currentPage - 1) * NUM_SLOTS + i end

local function FireSlot(i)
    local idx = SlotIndex(i)
    local s = activeSlots[idx]
    if s then SEW:ExecuteSlot(s, cachedPreviewText[idx]) end
    SEW:HideWheel()
end

for i = 1, NUM_SLOTS do
    local a = (i - 1) * (2 * math.pi / NUM_SLOTS) - (math.pi / 2)
    local b = CreateFrame("Button", nil, f); b:SetSize(44, 44); b:SetPoint("CENTER", math.cos(a) * WHEEL_RADIUS, math.sin(a) * WHEEL_RADIUS)
    b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetAllPoints(); b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.highlight = b:CreateTexture(nil, "OVERLAY"); b.highlight:SetAllPoints(); b.highlight:SetTexture("Interface\\Buttons\\CheckButtonHilight"); b.highlight:SetBlendMode("ADD"); b.highlight:Hide()
    b.num = b:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall"); b.num:SetPoint("TOPLEFT", 2, -2); b.num:SetText(i)
    b:SetScript("OnClick", function() FireSlot(i) end)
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

local function NumPages()
    return (SEW.db and SEW.db.secondPage) and 2 or 1
end

function SEW:ApplyWheelPosition()
    f:ClearAllPoints()
    if SEW.db and SEW.db.pinPosition and SEW.db.wheelPos then
        local p = SEW.db.wheelPos; f:SetPoint(p.point or "CENTER", UIParent, p.relPoint or "CENTER", p.x or 0, p.y or 0); return
    end
    if SEW:PadActive() and SEW.db.padCenter then
        f:SetPoint("CENTER", UIParent, "CENTER", 0, 0); return
    end
    local s = UIParent:GetEffectiveScale(); local mx, my = GetCursorPosition()
    f:SetPoint("CENTER", UIParent, "BOTTOMLEFT", mx / s, my / s)
end
function SEW:ResetWheelPosition() f:ClearAllPoints(); f:SetPoint("CENTER", UIParent, "CENTER", 0, 0) end

function SEW:RefreshWheel()
    local prof, key = SEW.Contexts:GetProfile(SEW.Contexts:Detect())
    activeSlots = prof.slots; wipe(cachedPreviewText)
    if currentPage > NumPages() then currentPage = 1 end
    contextLabel:SetText(SEW.Contexts:Label(key) .. ((SEW.db and SEW.db.manualContext ~= "AUTO") and " [Fix]" or " [Auto]") .. ((SEW.db and SEW.db.pinPosition) and " [Pin]" or ""))
    previewLabel:SetText("")
    if NumPages() > 1 then
        pageLabel:SetText((SEW:PadActive() and SEW.T("Seite %d/%d (LB/RB)") or SEW.T("Seite %d/%d (Mausrad)")):format(currentPage, NumPages()))
    else
        pageLabel:SetText("")
    end
    for i = 1, NUM_SLOTS do
        local idx = SlotIndex(i)
        local s = activeSlots[idx] or {}
        local b = slotButtons[i]
        b.icon:SetTexture(s.icon or FALLBACK_ICON)
        cachedPreviewText[idx] = SEW:ResolveChatText(s)
        b.num:SetShown(SEW.db and SEW.db.numberKeys and true or false)
        b:Show()
    end
end

-- Zahlentasten 1–8 (nur außerhalb des Kampfes, damit Aktionsleisten im Kampf nicht blockiert werden)
local function SetKeyCapture(on)
    if on and SEW.db and SEW.db.numberKeys and not (InCombatLockdown and InCombatLockdown()) then
        f:EnableKeyboard(true)
        if f.SetPropagateKeyboardInput then pcall(f.SetPropagateKeyboardInput, f, true) end
    else
        f:EnableKeyboard(false)
    end
end

f:SetScript("OnKeyDown", function(self, key)
    local n = tonumber(key)
    local handled = false
    if n and n >= 1 and n <= NUM_SLOTS then
        handled = true
        FireSlot(n)
    elseif key == "ESCAPE" then
        handled = true
        SEW:HideWheel()
    end
    if self.SetPropagateKeyboardInput then pcall(self.SetPropagateKeyboardInput, self, not handled) end
end)

local function ChangePage(delta)
    if NumPages() < 2 then return end
    currentPage = currentPage - delta
    if currentPage < 1 then currentPage = NumPages() end
    if currentPage > NumPages() then currentPage = 1 end
    SEW:RefreshWheel()
end

f:EnableMouseWheel(true)
f:SetScript("OnMouseWheel", function(_, delta) ChangePage(delta) end)

-- =====================================================================
-- Controller (Gamepad): Stick wählt Slot, A löst aus, B schließt, LB/RB blättern
-- =====================================================================
local HAS_PAD = (C_GamePad ~= nil) and (f.EnableGamePadButton ~= nil) and (f.EnableGamePadStick ~= nil)

function SEW:PadActive()
    if not HAS_PAD or not (SEW.db and SEW.db.padEnabled) then return false end
    local v = GetCVar and GetCVar("GamePadEnable")
    return v == "1"
end

local function SetPadCapture(on)
    if not HAS_PAD then return end
    local want = on and SEW:PadActive() or false
    pcall(f.EnableGamePadButton, f, want)
    pcall(f.EnableGamePadStick, f, want)
    if not want then padSel = nil end
end

local function SetPadPropagate(self, propagate)
    if self.SetPropagateGamePadInput then pcall(self.SetPropagateGamePadInput, self, propagate) end
    if self.SetPropagateKeyboardInput then pcall(self.SetPropagateKeyboardInput, self, propagate) end
end

local function AngleToSlot(dx, dy)
    local ang = math.atan2(dy, dx) + (math.pi / 2); if ang < 0 then ang = ang + 2 * math.pi end
    local sec = (2 * math.pi) / NUM_SLOTS
    return math.floor((ang + sec / 2) / sec) % NUM_SLOTS + 1
end
SEW._AngleToSlot = AngleToSlot

local STICK_ALIAS = { Right = { Right = true, Camera = true }, Left = { Left = true, Movement = true } }

f:SetScript("OnGamePadStick", function(_, stick, x, y, len)
    local want = (SEW.db and SEW.db.padStick) or "Right"
    if not (STICK_ALIAS[want] and STICK_ALIAS[want][stick]) then return end
    len = len or math.sqrt((x or 0) ^ 2 + (y or 0) ^ 2)
    if len >= PAD_SELECT then
        padSel = AngleToSlot(x or 0, y or 0)
        lastMouseX, lastMouseY = GetCursorPosition()
    elseif len < PAD_RELEASE and SEW.db and SEW.db.padReleaseFires and padSel then
        local n = padSel; padSel = nil
        FireSlot(n)
    end
end)

f:SetScript("OnGamePadButtonDown", function(self, button)
    local handled = true
    if button == "PAD1" then
        if padSel then FireSlot(padSel) else handled = false end
    elseif button == "PAD2" then
        SEW:HideWheel()
    elseif button == "PADLSHOULDER" or button == "PADDLEFT" then
        ChangePage(1)
    elseif button == "PADRSHOULDER" or button == "PADDRIGHT" then
        ChangePage(-1)
    else
        handled = false
    end
    SetPadPropagate(self, not handled)
end)

function SEW:ShowWheel()
    optBtn:SetText("    " .. SEW.T("Optionen"))
    dragHint:SetText(SEW.T("Ziehen zum Verschieben | /sew config"))
    currentPage = 1
    padSel = nil
    padHint:SetText(SEW:PadActive() and SEW.T("Stick = wählen · A = auslösen · B = schließen") or "")
    SEW:ApplyWheelPosition(); SEW:RefreshWheel(); f:Show()
    SetKeyCapture(true)
    SetPadCapture(true)
    lastMouseX, lastMouseY = GetCursorPosition()
end
function SEW:HideWheel()
    SetKeyCapture(false)
    SetPadCapture(false)
    f:Hide(); previewLabel:SetText("")
    for i = 1, NUM_SLOTS do slotButtons[i].highlight:Hide() end
end
function SEW:ToggleWheel() if f:IsShown() then SEW:HideWheel() else SEW:ShowWheel() end end
function SEW:IsWheelShown() return f:IsShown() end

local hovered = nil
f:SetScript("OnUpdate", function()
    if padSel and lastMouseX then
        local mx, my = GetCursorPosition()
        if math.abs(mx - lastMouseX) + math.abs(my - lastMouseY) > 8 then padSel = nil end
    end
    local h = padSel or ((not optBtn:IsMouseOver()) and GetHoveredSlotIndex() or nil)
    hovered = h
    for i = 1, NUM_SLOTS do
        local s = activeSlots[SlotIndex(i)]
        if i == h and s then
            slotButtons[i].highlight:Show(); centerLabel:SetText(s.title or SEW.T("Slot")); previewLabel:SetText(cachedPreviewText[SlotIndex(i)] or "")
        else slotButtons[i].highlight:Hide() end
    end
    if not h then centerLabel:SetText("SmartWheel"); previewLabel:SetText("") end
end)

-- Taste: Standard = öffnen/schließen; mit "Halten & Loslassen" öffnet Drücken das Rad,
-- Loslassen löst den markierten Slot aus (ohne Markierung: schließen).
function SmartEmoteWheel_OnKeyDown(keystate)
    if SEW.db and SEW.db.holdMode then
        if keystate == "up" then
            if f:IsShown() then
                if hovered then FireSlot(hovered) else SEW:HideWheel() end
            end
        else
            if not f:IsShown() then SEW:ShowWheel() end
        end
        return
    end
    if keystate == "up" then return end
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
local lastDown = 0
toggleBtn:SetScript("OnClick", function(_, _, down)
    if down == nil then
        -- Client ohne Down/Up-Info: wie bisher einmal pro Druck umschalten
        local now = GetTime()
        if now - lastDown < 0.2 then return end
        lastDown = now
        SmartEmoteWheel_OnKeyDown("down")
        return
    end
    SmartEmoteWheel_OnKeyDown(down and "down" or "up")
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
