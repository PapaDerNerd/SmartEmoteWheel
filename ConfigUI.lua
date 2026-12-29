local _, SEW = ...

-- =====================================================================
--  SmartEmoteWheel – Optionen (v1.0.0)
--  Reiter: Slots | Eigene Kontexte | Automatik | Teilen | Allgemein
--  Alle Änderungen werden sofort übernommen.
-- =====================================================================

local T = SEW.T
local BD = BackdropTemplateMixin and "BackdropTemplate" or nil
local FALLBACK_ICON = "Interface\\Icons\\INV_Misc_Note_01"
local PER_PAGE = 8

local VOICE_CHOICES = {
    { value = nil,      label = "keine" },
    { value = "greet",  label = "Gruß" },
    { value = "bye",    label = "Abschied" },
    { value = "joke",   label = "Witz" },
    { value = "cheer",  label = "Jubel" },
    { value = "warCry", label = "Kriegsruf" },
    { value = "help",   label = "Hilfe" },
    { value = "heal",   label = "Heilung" },
    { value = "oom",    label = "OOM / Mana" },
}

local EMOTE_CHOICES = {
    { "HELLO", "Hallo" }, { "WAVE", "Winken" }, { "BYE", "Tschüss" }, { "BOW", "Verbeugen" },
    { "THANK", "Danke" }, { "CHEER", "Jubeln" }, { "CONGRATULATE", "Gratulieren" }, { "APPLAUD", "Applaus" },
    { "LAUGH", "Lachen" }, { "SILLY", "Witz" }, { "DANCE", "Tanzen" }, { "FLIRT", "Flirten" },
    { "KISS", "Kuss" }, { "DRINK", "Trinken" }, { "EAT", "Essen" }, { "SALUTE", "Salutieren" },
    { "NOD", "Nicken" }, { "NO", "Nein" }, { "POINT", "Zeigen" }, { "WAIT", "Warten" },
    { "FOLLOW", "Folgen" }, { "READY", "Bereit" }, { "CHARGE", "Angriff" }, { "ROAR", "Brüllen" },
    { "TAUNT", "Provozieren" }, { "INCOMING", "Incoming" }, { "FLEE", "Flucht" }, { "HELPME", "Hilfe" },
    { "HEALME", "Heilung" }, { "OOM", "Kein Mana" }, { "APOLOGIZE", "Sorry" }, { "CRY", "Weinen" },
}

local CATEGORIES = { "Alle", "Eigene", "Kampf", "Magie", "RP", "Handel", "Waffen", "Berufe" }

local selectedContext = "CITY_RP"
local selectedSlotIndex = 1
local slotPage = 1
local currentFilter, currentCat, gridPage = "", "Alle", 1
local GRID_COLS, GRID_ROWS, ICON_SIZE, ICON_GAP = 6, 8, 36, 6
local GRID_SIZE = GRID_COLS * GRID_ROWS

-- ---------------------------------------------------------------------
-- Hilfsfunktionen
-- ---------------------------------------------------------------------
local function Backdrop(frame, r, g, b, a)
    if frame.SetBackdrop then
        frame:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true, tileSize = 16, edgeSize = 16,
            insets = { left = 4, right = 4, top = 4, bottom = 4 },
        })
        frame:SetBackdropColor(r or 0.06, g or 0.06, b or 0.09, a or 0.92)
    end
end

local function Label(parent, text, x, y, font)
    local fs = parent:CreateFontString(nil, "OVERLAY", font or "GameFontNormal")
    fs:SetPoint("TOPLEFT", x, y)
    fs:SetText(text)
    return fs
end

local function EditBox(parent, x, y, w)
    local eb = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    eb:SetSize(w, 22)
    eb:SetPoint("TOPLEFT", x, y)
    eb:SetAutoFocus(false)
    eb:SetScript("OnEscapePressed", eb.ClearFocus)
    eb:SetScript("OnEnterPressed", eb.ClearFocus)
    return eb
end

local function Button(parent, text, w, h)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, h or 22)
    b:SetText(text)
    return b
end

local function CheckBox(parent, text, x, y)
    local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    cb:SetSize(24, 24)
    cb:SetPoint("TOPLEFT", x, y)
    cb.label = cb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    cb.label:SetPoint("LEFT", cb, "RIGHT", 2, 1)
    cb.label:SetText(text)
    return cb
end

local function Tooltip(widget, title, line)
    widget:HookScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(title, 1, 0.82, 0)
        if line then GameTooltip:AddLine(line, 0.9, 0.9, 0.9, true) end
        GameTooltip:Show()
    end)
    widget:HookScript("OnLeave", function() GameTooltip:Hide() end)
end

local function Trim(t) return ((t or ""):match("^%s*(.-)%s*$")) end

local function GetProfile()
    SEW.Contexts:EnsureSavedProfiles()
    local P = SEW:Profiles()
    if not P[selectedContext] then selectedContext = "WORLD" end
    return P[selectedContext]
end

local function GetSlot()
    return GetProfile().slots[selectedSlotIndex]
end

local function VoiceLabel(v)
    for _, c in ipairs(VOICE_CHOICES) do
        if c.value == v then return T(c.label) end
    end
    return v or T("keine")
end

local function EmoteLabel(token)
    for _, e in ipairs(EMOTE_CHOICES) do
        if e[1] == token then return T(e[2]) end
    end
    return nil
end

local function UpdateWheel()
    if SEW.RefreshWheel and SEW.IsWheelShown and SEW:IsWheelShown() then
        SEW:RefreshWheel()
    end
end

local cfg, Status, RefreshAll, RefreshSlots, RefreshEditor, RefreshGrid, RefreshContexts
local RefreshCustom, RefreshGeneral, RefreshAuto, RefreshShare
local built = false

local function Build()
cfg = CreateFrame("Frame", "SmartEmoteWheelConfigFrame", UIParent, BD)
cfg:SetSize(800, 650)
cfg:SetPoint("CENTER")
cfg:SetFrameStrata("DIALOG")
cfg:SetMovable(true)
cfg:SetClampedToScreen(true)
cfg:EnableMouse(true)
cfg:RegisterForDrag("LeftButton")
cfg:SetScript("OnDragStart", cfg.StartMoving)
cfg:SetScript("OnDragStop", cfg.StopMovingOrSizing)
cfg:Hide()
tinsert(UISpecialFrames, "SmartEmoteWheelConfigFrame")
if cfg.SetBackdrop then
    cfg:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = { left = 11, right = 12, top = 12, bottom = 11 },
    })
end

local title = cfg:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", 0, -16)
title:SetText(T("SmartEmoteWheel – Optionen") .. "  |cff888888v" .. SEW.VERSION .. "|r")

local closeBtn = CreateFrame("Button", nil, cfg, "UIPanelCloseButton")
closeBtn:SetPoint("TOPRIGHT", -5, -5)

local statusLabel = cfg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
statusLabel:SetPoint("BOTTOM", 0, 52)

Status = function(text)
    statusLabel:SetText(text or "")
end

-- ---------------------------------------------------------------------
-- Reiter
-- ---------------------------------------------------------------------
local panels, tabButtons = {}, {}
local TABS = { { "slots", "Slots" }, { "contexts", "Eigene Kontexte" }, { "auto", "Automatik" }, { "share", "Teilen" }, { "general", "Allgemein" } }
local activeTab = "slots"

local function NewPanel(key)
    local p = CreateFrame("Frame", nil, cfg)
    p:SetPoint("TOPLEFT", 0, -66)
    p:SetPoint("BOTTOMRIGHT", 0, 64)
    p:Hide()
    panels[key] = p
    return p
end

local popup = CreateFrame("Frame", nil, cfg, BD)
popup:SetFrameStrata("FULLSCREEN_DIALOG")
popup:EnableMouse(true)
popup:Hide()
Backdrop(popup, 0.05, 0.05, 0.08, 0.97)
popup.buttons = {}

local function SelectTab(key)
    activeTab = key
    for k, p in pairs(panels) do
        if k == key then p:Show() else p:Hide() end
    end
    for _, b in ipairs(tabButtons) do
        if b.key == key then b:LockHighlight() else b:UnlockHighlight() end
    end
    popup:Hide()
    Status("")
    if RefreshAll then RefreshAll() end
end

for i, t in ipairs(TABS) do
    local b = Button(cfg, T(t[2]), 140, 22)
    b:SetPoint("TOPLEFT", 20 + (i - 1) * 152, -38)
    b.key = t[1]
    b:SetScript("OnClick", function() SelectTab(t[1]) end)
    tabButtons[i] = b
end

local function ShowPopup(anchor, items, onPick)
    if popup:IsShown() and popup.anchor == anchor then popup:Hide(); return end
    popup.anchor = anchor
    local perCol, bw, bh = 12, 150, 18
    local cols = math.ceil(#items / perCol)
    for i, item in ipairs(items) do
        local b = popup.buttons[i]
        if not b then
            b = CreateFrame("Button", nil, popup)
            b:SetSize(bw, bh)
            b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            b.text:SetPoint("LEFT", 6, 0)
            b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
            popup.buttons[i] = b
        end
        local col = math.floor((i - 1) / perCol)
        local row = (i - 1) % perCol
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", 8 + col * bw, -8 - row * bh)
        b.text:SetText(item.text)
        b:SetScript("OnClick", function() popup:Hide(); onPick(item) end)
        b:Show()
    end
    for i = #items + 1, #popup.buttons do popup.buttons[i]:Hide() end
    popup:SetSize(16 + cols * bw, 16 + math.min(#items, perCol) * bh)
    popup:ClearAllPoints()
    popup:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -2)
    popup:Show()
end

-- =====================================================================
-- REITER "SLOTS"
-- =====================================================================
local sp = NewPanel("slots")

Label(sp, T("Kontexte"), 24, -6)
local ctxButtons = {}
local function GetCtxButton(i)
    if ctxButtons[i] then return ctxButtons[i] end
    local b = Button(sp, "", 145, 22)
    b:SetPoint("TOPLEFT", 20, -24 - (i - 1) * 24)
    b:SetScript("OnClick", function(self)
        selectedContext = self.key
        selectedSlotIndex = (slotPage - 1) * PER_PAGE + 1
        popup:Hide()
        RefreshAll()
    end)
    ctxButtons[i] = b
    return b
end
local ctxHint = sp:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
ctxHint:SetWidth(150)
ctxHint:SetJustifyH("LEFT")
ctxHint:SetText(T("|cff00ff00>|r = gerade aktiv"))

-- Slots (Seite 1/2), per Ziehen sortierbar
local slotBox = CreateFrame("Frame", nil, sp, BD)
slotBox:SetSize(300, 232)
slotBox:SetPoint("TOPLEFT", 178, -6)
Backdrop(slotBox)

local slotHeader = Label(slotBox, "", 12, -10, "GameFontNormal")
Label(slotBox, T("Klicken = bearbeiten, ziehen = sortieren"), 12, -26, "GameFontDisableSmall")
local pageBtns = {}
for p = 1, 2 do
    local b = Button(slotBox, T("Seite %d"):format(p), 64, 18)
    b:SetPoint("TOPRIGHT", -10 - (2 - p) * 66, -8)
    b:SetScript("OnClick", function()
        slotPage = p
        selectedSlotIndex = (p - 1) * PER_PAGE + 1
        RefreshSlots(); RefreshEditor(); RefreshGrid()
    end)
    pageBtns[p] = b
end

local slotButtons = {}
local dragFrom = nil
local dragIcon = CreateFrame("Frame", nil, UIParent)
dragIcon:SetSize(36, 36)
dragIcon:SetFrameStrata("TOOLTIP")
dragIcon.tex = dragIcon:CreateTexture(nil, "OVERLAY")
dragIcon.tex:SetAllPoints()
dragIcon.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
dragIcon:Hide()
dragIcon:SetScript("OnUpdate", function(self)
    local s = UIParent:GetEffectiveScale()
    local x, y = GetCursorPosition()
    self:ClearAllPoints()
    self:SetPoint("CENTER", UIParent, "BOTTOMLEFT", x / s, y / s)
end)

local function MoveSlot(from, to)
    local slots = GetProfile().slots
    if not slots[from] or not slots[to] or from == to then return end
    slots[from], slots[to] = slots[to], slots[from]
    selectedSlotIndex = to
    slotPage = math.floor((to - 1) / PER_PAGE) + 1
    Status("|cff00ff00" .. T("Slot %d und %d getauscht."):format(from, to) .. "|r")
    RefreshAll(); UpdateWheel()
end

for i = 1, PER_PAGE do
    local col = (i - 1) % 4
    local row = math.floor((i - 1) / 4)
    local b = CreateFrame("Button", nil, slotBox)
    b:SetSize(44, 44)
    b:SetPoint("TOPLEFT", 26 + col * 70, -48 - row * 80)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetAllPoints()
    b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.sel = b:CreateTexture(nil, "OVERLAY")
    b.sel:SetPoint("TOPLEFT", -4, 4)
    b.sel:SetPoint("BOTTOMRIGHT", 4, -4)
    b.sel:SetTexture("Interface\\Buttons\\CheckButtonHilight")
    b.sel:SetBlendMode("ADD")
    b.sel:Hide()
    b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    b.num = b:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
    b.num:SetPoint("TOPLEFT", 2, -2)
    b.name = slotBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.name:SetPoint("TOP", b, "BOTTOM", 0, -2)
    b.name:SetWidth(68)
    b.name:SetHeight(14)
    b:RegisterForDrag("LeftButton")
    b:SetScript("OnClick", function()
        selectedSlotIndex = (slotPage - 1) * PER_PAGE + i
        popup:Hide()
        RefreshSlots(); RefreshEditor(); RefreshGrid()
    end)
    b:SetScript("OnDragStart", function()
        dragFrom = (slotPage - 1) * PER_PAGE + i
        dragIcon.tex:SetTexture(b.icon:GetTexture())
        dragIcon:Show()
    end)
    b:SetScript("OnDragStop", function()
        dragIcon:Hide()
        local from = dragFrom
        dragFrom = nil
        if not from then return end
        for j = 1, PER_PAGE do
            if slotButtons[j]:IsMouseOver() then
                MoveSlot(from, (slotPage - 1) * PER_PAGE + j)
                return
            end
        end
    end)
    slotButtons[i] = b
end

local moveLeft = Button(slotBox, T("< Nach vorne"), 132, 20)
moveLeft:SetPoint("BOTTOMLEFT", 14, 10)
moveLeft:SetScript("OnClick", function()
    MoveSlot(selectedSlotIndex, (selectedSlotIndex - 2) % SEW.MAX_SLOTS + 1)
end)
local moveRight = Button(slotBox, T("Nach hinten >"), 132, 20)
moveRight:SetPoint("BOTTOMRIGHT", -14, 10)
moveRight:SetScript("OnClick", function()
    MoveSlot(selectedSlotIndex, selectedSlotIndex % SEW.MAX_SLOTS + 1)
end)

-- Slot bearbeiten
local editBox = CreateFrame("Frame", nil, sp, BD)
editBox:SetSize(300, 278)
editBox:SetPoint("TOPLEFT", 178, -242)
Backdrop(editBox)

local editHeader = Label(editBox, T("Slot bearbeiten"), 12, -10)

Label(editBox, T("Titel:"), 12, -36, "GameFontHighlightSmall")
local titleEdit = EditBox(editBox, 80, -31, 205)

Label(editBox, T("Emote:"), 12, -64, "GameFontHighlightSmall")
local emoteEdit = EditBox(editBox, 80, -59, 110)
local emoteListBtn = Button(editBox, T("Liste"), 86, 22)
emoteListBtn:SetPoint("TOPLEFT", 198, -59)

Label(editBox, T("Voice:"), 12, -92, "GameFontHighlightSmall")
local voiceBtn = Button(editBox, T("keine"), 205, 22)
voiceBtn:SetPoint("TOPLEFT", 76, -87)

Label(editBox, T("Chat-Text:"), 12, -120, "GameFontHighlightSmall")
local chatEdit = EditBox(editBox, 80, -115, 205)
chatEdit:SetMaxLetters(500)
Tooltip(chatEdit, T("Chat-Text"), T("Mehrere Varianten mit ## trennen – es wird zufällig eine gewählt. Platzhalter: %t Ziel, %n Name, %z Zone, %s Gebiet, %c Klasse, %r Volk, %l Stufe, %g Gilde."))

Label(editBox, T("Makro:"), 12, -148, "GameFontHighlightSmall")
local macroEdit = EditBox(editBox, 80, -143, 205)
macroEdit:SetMaxLetters(500)
Tooltip(macroEdit, T("Makro"), T("Slash-Befehle, die beim Klick ausgeführt werden, mehrere mit ## trennen (z. B. /wave ## /dance). Geschützte Befehle wie /cast oder /target sind für Addons gesperrt."))

Label(editBox, T("Symbol:"), 12, -176, "GameFontHighlightSmall")
local iconPreview = editBox:CreateTexture(nil, "ARTWORK")
iconPreview:SetSize(24, 24)
iconPreview:SetPoint("TOPLEFT", 76, -169)
iconPreview:SetTexCoord(0.07, 0.93, 0.07, 0.93)
local pathEdit = EditBox(editBox, 110, -170, 175)
Tooltip(pathEdit, T("Symbol-Pfad"), T("Eigener Texturpfad ohne Endung, z. B. Interface\\Icons\\INV_Misc_Gem_Ruby_01. Mit Enter übernehmen."))

local groupCheck = CheckBox(editBox, T("Gruppe/Raid"), 10, -196)
local sayCheck = CheckBox(editBox, T("Solo: /sagen"), 108, -196)
local targetCheck = CheckBox(editBox, T("Auf Ziel"), 206, -196)
Tooltip(groupCheck, T("Gruppe/Raid"), T("In einer Gruppe wird der Text im Gruppen- bzw. Raidchat gesendet."))
Tooltip(sayCheck, T("Solo: /sagen"), T("Ohne Gruppe (oder wenn Gruppe aus ist) wird der Text per /sagen gesendet."))
Tooltip(targetCheck, T("Auf Ziel"), T("Das Emote wird auf dein aktuelles Ziel ausgeführt (z. B. „winkt Grunzi zu“)."))

local previewText = editBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
previewText:SetPoint("TOPLEFT", 12, -226)
previewText:SetWidth(276)
previewText:SetHeight(44)
previewText:SetJustifyH("LEFT")
previewText:SetJustifyV("TOP")
previewText:SetTextColor(0.75, 0.95, 0.85)

titleEdit:SetScript("OnTextChanged", function(self)
    if not self:HasFocus() then return end
    local s = GetSlot(); if not s then return end
    local t = Trim(self:GetText())
    s.title = (t ~= "") and t or T("Slot")
    RefreshSlots(); UpdateWheel()
end)

local function ApplyEmote(token)
    local s = GetSlot(); if not s then return end
    s.emote = Trim(token):upper()
    if s.emote == "" then s.emote = nil end
    RefreshEditor(); UpdateWheel()
end
emoteEdit:SetScript("OnTextChanged", function(self)
    if not self:HasFocus() then return end
    local s = GetSlot(); if not s then return end
    local t = Trim(self:GetText()):upper()
    s.emote = (t ~= "") and t or nil
end)
emoteEdit:SetScript("OnEditFocusLost", function() RefreshEditor(); UpdateWheel() end)

emoteListBtn:SetScript("OnClick", function(self)
    local items = { { text = T("|cff999999(kein Emote)|r"), value = "" } }
    for _, e in ipairs(EMOTE_CHOICES) do
        items[#items + 1] = { text = T(e[2]) .. " |cff999999" .. e[1] .. "|r", value = e[1] }
    end
    ShowPopup(self, items, function(item) ApplyEmote(item.value) end)
end)

voiceBtn:SetScript("OnClick", function(self)
    local items = {}
    for _, c in ipairs(VOICE_CHOICES) do
        items[#items + 1] = { text = T(c.label), value = c.value }
    end
    ShowPopup(self, items, function(item)
        local s = GetSlot(); if not s then return end
        s.voiceCategory = item.value
        if s.voiceCategory and not s.chatGroup and not s.chatChannel then s.chatChannel = "SAY" end
        RefreshEditor(); UpdateWheel()
    end)
end)

chatEdit:SetScript("OnTextChanged", function(self)
    if not self:HasFocus() then return end
    local s = GetSlot(); if not s then return end
    s.chat = Trim(self:GetText())
    if s.chat == "" then s.chat = nil end
    if s.chat and not s.chatGroup and not s.chatChannel then
        s.chatChannel = "SAY"
        sayCheck:SetChecked(true)
    end
end)
chatEdit:SetScript("OnEditFocusLost", function() RefreshEditor(); UpdateWheel() end)

macroEdit:SetScript("OnTextChanged", function(self)
    if not self:HasFocus() then return end
    local s = GetSlot(); if not s then return end
    s.macro = Trim(self:GetText())
    if s.macro == "" then s.macro = nil end
end)
macroEdit:SetScript("OnEditFocusLost", function() RefreshEditor() end)

local function SetSlotIcon(path)
    local s = GetSlot(); if not s then return end
    s.icon = (path and path ~= "") and path or FALLBACK_ICON
    RefreshSlots(); RefreshEditor(); RefreshGrid(); UpdateWheel()
end
pathEdit:SetScript("OnEnterPressed", function(self)
    SetSlotIcon(Trim(self:GetText()))
    self:ClearFocus()
end)

groupCheck:SetScript("OnClick", function(self)
    local s = GetSlot(); if s then s.chatGroup = self:GetChecked() and true or nil end
    RefreshEditor()
end)
sayCheck:SetScript("OnClick", function(self)
    local s = GetSlot(); if s then s.chatChannel = self:GetChecked() and "SAY" or nil end
    RefreshEditor()
end)
targetCheck:SetScript("OnClick", function(self)
    local s = GetSlot(); if s then s.useTarget = self:GetChecked() and true or false end
end)

-- Symbol-Raster
local pickerBox = CreateFrame("Frame", nil, sp, BD)
pickerBox:SetSize(290, 514)
pickerBox:SetPoint("TOPLEFT", 488, -6)
Backdrop(pickerBox)

Label(pickerBox, T("Suche:"), 12, -14, "GameFontHighlightSmall")
local filterEdit = EditBox(pickerBox, 58, -9, 160)
local clearFilterBtn = Button(pickerBox, "X", 40, 20)
clearFilterBtn:SetPoint("LEFT", filterEdit, "RIGHT", 6, 0)

local catButtons = {}
for i, cat in ipairs(CATEGORIES) do
    local b = Button(pickerBox, T(cat), 66, 20)
    local col = (i - 1) % 4
    local row = math.floor((i - 1) / 4)
    b:SetPoint("TOPLEFT", 10 + col * 68, -38 - row * 22)
    b:SetScript("OnClick", function()
        currentCat = cat
        gridPage = 1
        RefreshGrid()
    end)
    catButtons[i] = b
end

local gridButtons = {}
for i = 1, GRID_SIZE do
    local col = (i - 1) % GRID_COLS
    local row = math.floor((i - 1) / GRID_COLS)
    local b = CreateFrame("Button", nil, pickerBox)
    b:SetSize(ICON_SIZE, ICON_SIZE)
    b:SetPoint("TOPLEFT", 20 + col * (ICON_SIZE + ICON_GAP), -88 - row * (ICON_SIZE + ICON_GAP))
    b.tex = b:CreateTexture(nil, "ARTWORK")
    b.tex:SetAllPoints()
    b.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.border = b:CreateTexture(nil, "OVERLAY")
    b.border:SetPoint("TOPLEFT", -3, 3)
    b.border:SetPoint("BOTTOMRIGHT", 3, -3)
    b.border:SetTexture("Interface\\Buttons\\CheckButtonHilight")
    b.border:SetBlendMode("ADD")
    b.border:Hide()
    b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    b:SetScript("OnEnter", function(self)
        if not self.item then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(T(self.item.label), 1, 0.82, 0)
        GameTooltip:AddLine(T(self.item.cat) or "", 0.6, 0.8, 1)
        GameTooltip:AddLine(self.item.path, 0.7, 0.7, 0.7, true)
        GameTooltip:AddLine(T("Klick: für Slot %d übernehmen"):format(selectedSlotIndex), 0.4, 1, 0.4)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    b:SetScript("OnClick", function(self)
        if self.item then
            SetSlotIcon(self.item.path)
            Status("|cff00ff00" .. T("Symbol „%s“ gesetzt."):format(T(self.item.label)) .. "|r")
        end
    end)
    gridButtons[i] = b
end

local prevPageBtn = Button(pickerBox, "<", 40, 20)
prevPageBtn:SetPoint("BOTTOMLEFT", 12, 10)
local nextPageBtn = Button(pickerBox, ">", 40, 20)
nextPageBtn:SetPoint("BOTTOMRIGHT", -12, 10)
local pageLabel = pickerBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
pageLabel:SetPoint("BOTTOM", 0, 15)

prevPageBtn:SetScript("OnClick", function() gridPage = gridPage - 1; RefreshGrid() end)
nextPageBtn:SetScript("OnClick", function() gridPage = gridPage + 1; RefreshGrid() end)
filterEdit:SetScript("OnTextChanged", function(self)
    currentFilter = self:GetText() or ""
    gridPage = 1
    RefreshGrid()
end)
clearFilterBtn:SetScript("OnClick", function()
    filterEdit:SetText("")
    filterEdit:ClearFocus()
end)
pickerBox:EnableMouseWheel(true)
pickerBox:SetScript("OnMouseWheel", function(_, delta)
    gridPage = gridPage - delta
    RefreshGrid()
end)

-- Untere Leiste (nur im Slots-Reiter)
local slotResetBtn = Button(sp, T("Slot Standard"), 130, 26)
slotResetBtn:SetPoint("BOTTOMLEFT", cfg, "BOTTOMLEFT", 20, 18)
slotResetBtn:SetScript("OnClick", function()
    local def = SEW.Contexts:GetDefault(selectedContext)
    if def and def.slots[selectedSlotIndex] then
        GetProfile().slots[selectedSlotIndex] = SEW.CopySlot(def.slots[selectedSlotIndex])
        Status("|cffffd100" .. T("Slot %d auf Standard gesetzt."):format(selectedSlotIndex) .. "|r")
        RefreshAll(); UpdateWheel()
    end
end)

local ctxResetBtn = Button(sp, T("Kontext Standard"), 150, 26)
ctxResetBtn:SetPoint("LEFT", slotResetBtn, "RIGHT", 8, 0)
ctxResetBtn:SetScript("OnClick", function()
    SEW.Contexts:ResetProfile(selectedContext)
    Status("|cffffd100" .. T("Kontext auf Standard gesetzt.") .. "|r")
    RefreshAll(); UpdateWheel()
end)
Tooltip(ctxResetBtn, T("Kontext Standard"), T("Setzt alle Slots dieses Kontexts (inkl. Reihenfolge) auf die Standardwerte zurück."))

-- =====================================================================
-- REITER "EIGENE KONTEXTE"
-- =====================================================================
local cp = NewPanel("contexts")
Label(cp, T("Eigene Kontexte"), 24, -6, "GameFontNormalLarge")
local cpInfo = cp:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
cpInfo:SetPoint("TOPLEFT", 24, -30)
cpInfo:SetWidth(750)
cpInfo:SetJustifyH("LEFT")
cpInfo:SetText(T("Eigene Kontexte werden nach Handel, Tot, Instanz und Kampf geprüft – aber vor Gruppe, Reiten, Berufe, Stadt und Welt. Die Slots bearbeitest du danach im Reiter „Slots“."))

local headerY = -62
Label(cp, T("An"), 24, headerY, "GameFontHighlightSmall")
Label(cp, T("Name"), 60, headerY, "GameFontHighlightSmall")
Label(cp, T("Bedingung"), 250, headerY, "GameFontHighlightSmall")
Label(cp, T("Wert (z. B. Zonenname)"), 450, headerY, "GameFontHighlightSmall")

local MAX_CUSTOM = 8
local customRows = {}
for i = 1, MAX_CUSTOM do
    local y = headerY - 20 - (i - 1) * 32
    local row = {}
    row.enabled = CheckBox(cp, "", 20, y)
    row.name = EditBox(cp, 62, y, 170)
    row.name:SetMaxLetters(30)
    row.cond = Button(cp, "", 190, 22)
    row.cond:SetPoint("TOPLEFT", 246, y)
    row.value = EditBox(cp, 452, y, 170)
    row.edit = Button(cp, T("Slots"), 60, 22)
    row.edit:SetPoint("TOPLEFT", 632, y)
    row.del = Button(cp, "X", 30, 22)
    row.del:SetPoint("TOPLEFT", 698, y)

    row.enabled:SetScript("OnClick", function(self)
        local c = row.data; if c then c.enabled = self:GetChecked() and true or false end
    end)
    row.name:SetScript("OnTextChanged", function(self)
        if not self:HasFocus() or not row.data then return end
        local t = Trim(self:GetText())
        if t ~= "" then row.data.name = t end
    end)
    row.value:SetScript("OnTextChanged", function(self)
        if not self:HasFocus() or not row.data then return end
        row.data.value = Trim(self:GetText())
    end)
    row.cond:SetScript("OnClick", function(self)
        local items = {}
        for _, k in ipairs(SEW.CustomConditions) do
            items[#items + 1] = { text = T(SEW.CustomConditionLabels[k]), value = k }
        end
        ShowPopup(self, items, function(item)
            if row.data then row.data.cond = item.value end
            RefreshCustom()
        end)
    end)
    row.edit:SetScript("OnClick", function()
        if row.data then
            selectedContext = row.data.key
            slotPage = 1; selectedSlotIndex = 1
            SelectTab("slots")
        end
    end)
    row.del:SetScript("OnClick", function()
        if row.data then
            SEW.Contexts:RemoveCustom(row.data.key)
            if selectedContext == row.data.key then selectedContext = "WORLD" end
            Status("|cffffd100" .. T("Kontext gelöscht.") .. "|r")
            RefreshCustom()
        end
    end)
    customRows[i] = row
end

local addCtxBtn = Button(cp, T("+ Neuer Kontext"), 160, 24)
addCtxBtn:SetPoint("TOPLEFT", 20, headerY - 20 - MAX_CUSTOM * 32 - 6)
addCtxBtn:SetScript("OnClick", function()
    if #SEW.Contexts:GetCustom() >= MAX_CUSTOM then
        Status("|cffff5555" .. T("Maximal %d eigene Kontexte."):format(MAX_CUSTOM) .. "|r")
        return
    end
    local c = SEW.Contexts:AddCustom(T("Neuer Kontext"))
    Status("|cff00ff00" .. T("Kontext „%s“ angelegt."):format(c.name) .. "|r")
    RefreshCustom()
end)

RefreshCustom = function()
    local list = SEW.Contexts:GetCustom()
    for i, row in ipairs(customRows) do
        local c = list[i]
        row.data = c
        local widgets = { row.enabled, row.name, row.cond, row.value, row.edit, row.del }
        for _, w in ipairs(widgets) do
            if c then w:Show() else w:Hide() end
        end
        if c then
            row.enabled:SetChecked(c.enabled and true or false)
            if not row.name:HasFocus() then row.name:SetText(c.name or "") end
            if not row.value:HasFocus() then row.value:SetText(c.value or "") end
            row.cond:SetText(T(SEW.CustomConditionLabels[c.cond] or c.cond))
            if c.cond == "ZONE" or c.cond == "TARGET" then row.value:Show() else row.value:Hide() end
        end
    end
end

-- =====================================================================
-- REITER "AUTOMATIK"
-- =====================================================================
local ap = NewPanel("auto")
Label(ap, T("Automatische Reaktionen"), 24, -6, "GameFontNormalLarge")
local apInfo = ap:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
apInfo:SetPoint("TOPLEFT", 24, -30)
apInfo:SetWidth(750)
apInfo:SetJustifyH("LEFT")
apInfo:SetText(T("Alles ist standardmäßig aus. Jede Reaktion hat 30 Sekunden Abklingzeit. Das Spiel erlaubt /sagen nur bei einem Tastendruck – automatische Reaktionen nutzen daher Emotes, Gruppenchat und Flüstern."))
local autoChecks = {}
for i, entry in ipairs(SEW.Auto.List) do
    local cb = CheckBox(ap, T(entry.label), 20, -64 - (i - 1) * 30)
    cb:SetScript("OnClick", function(self)
        SEW.db.auto = SEW.db.auto or {}
        SEW.db.auto[entry.key] = self:GetChecked() and true or false
    end)
    autoChecks[entry.key] = cb
end
RefreshAuto = function()
    for k, cb in pairs(autoChecks) do
        cb:SetChecked(SEW.db.auto and SEW.db.auto[k] and true or false)
    end
end

-- =====================================================================
-- REITER "TEILEN"
-- =====================================================================
local shp = NewPanel("share")
Label(shp, T("Profile teilen"), 24, -6, "GameFontNormalLarge")
local shInfo = shp:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
shInfo:SetPoint("TOPLEFT", 24, -30)
shInfo:SetWidth(750)
shInfo:SetJustifyH("LEFT")
shInfo:SetText(T("Exportieren erzeugt einen Code: markieren (Strg+A), kopieren (Strg+C) und z. B. in Discord teilen. Zum Importieren den Code einfügen (Strg+V) und einen Import-Knopf drücken."))

local scroll = CreateFrame("ScrollFrame", "SmartEmoteWheelShareScroll", shp, "UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT", 24, -96)
scroll:SetSize(720, 320)
local scrollBg = CreateFrame("Frame", nil, shp, BD)
scrollBg:SetPoint("TOPLEFT", scroll, -6, 6)
scrollBg:SetPoint("BOTTOMRIGHT", scroll, 26, -6)
Backdrop(scrollBg, 0, 0, 0, 0.6)
scrollBg:SetFrameLevel(math.max(1, (scroll:GetFrameLevel() or 2) - 1))
local codeBox = CreateFrame("EditBox", nil, scroll)
codeBox:SetMultiLine(true)
codeBox:SetAutoFocus(false)
codeBox:SetFontObject(ChatFontNormal or GameFontHighlightSmall)
codeBox:SetWidth(710)
codeBox:SetScript("OnEscapePressed", codeBox.ClearFocus)
scroll:SetScrollChild(codeBox)

local function ShowCode(code)
    codeBox:SetText(code)
    codeBox:SetFocus()
    codeBox:HighlightText()
end

local exCtxBtn = Button(shp, "", 250, 24)
exCtxBtn:SetPoint("TOPLEFT", 20, -62)
exCtxBtn:SetScript("OnClick", function()
    ShowCode(SEW.Share:Export("ctx", selectedContext))
    Status("|cff00ff00" .. T("Code erzeugt – jetzt mit Strg+C kopieren.") .. "|r")
end)
local exAllBtn = Button(shp, T("Alles exportieren"), 180, 24)
exAllBtn:SetPoint("LEFT", exCtxBtn, "RIGHT", 8, 0)
exAllBtn:SetScript("OnClick", function()
    ShowCode(SEW.Share:Export("all"))
    Status("|cff00ff00" .. T("Code erzeugt – jetzt mit Strg+C kopieren.") .. "|r")
end)

local imCtxBtn = Button(shp, "", 250, 24)
imCtxBtn:SetPoint("TOPLEFT", 20, -432)
imCtxBtn:SetScript("OnClick", function()
    local ok, msg = SEW.Share:Import(codeBox:GetText(), selectedContext)
    Status((ok and "|cff00ff00" or "|cffff5555") .. msg .. "|r")
    UpdateWheel()
end)
local imAllBtn = Button(shp, T("Alles importieren"), 180, 24)
imAllBtn:SetPoint("LEFT", imCtxBtn, "RIGHT", 8, 0)
imAllBtn:SetScript("OnClick", function()
    local ok, msg = SEW.Share:Import(codeBox:GetText())
    Status((ok and "|cff00ff00" or "|cffff5555") .. msg .. "|r")
    UpdateWheel()
end)
Tooltip(imAllBtn, T("Alles importieren"), T("Ersetzt alle Kontexte, die im Code enthalten sind, und die eigenen Kontexte."))
local clearCodeBtn = Button(shp, T("Leeren"), 90, 24)
clearCodeBtn:SetPoint("LEFT", imAllBtn, "RIGHT", 8, 0)
clearCodeBtn:SetScript("OnClick", function() codeBox:SetText(""); codeBox:SetFocus() end)

RefreshShare = function()
    local name = SEW.Contexts:Label(selectedContext)
    exCtxBtn:SetText(T("Exportieren: %s"):format(name))
    imCtxBtn:SetText(T("Importieren in: %s"):format(name))
end

-- =====================================================================
-- REITER "ALLGEMEIN"
-- =====================================================================
local gp = NewPanel("general")
Label(gp, T("Allgemein"), 24, -6, "GameFontNormalLarge")
local gen = {}
local function GenCheck(key, text, tip, y)
    local cb = CheckBox(gp, text, 20, y)
    cb:SetScript("OnClick", function(self)
        SEW.db[key] = self:GetChecked() and true or false
        UpdateWheel()
    end)
    if tip then Tooltip(cb, text, tip) end
    gen[key] = cb
    return cb
end
GenCheck("enableVoiceLines", T("Völker-Sprüche"), T("Slots mit Voice-Kategorie sagen einen zufälligen, zu Volk und Geschlecht passenden Spruch statt des festen Chat-Texts."), -36)
GenCheck("enableClassLines", T("Klassen-Sprüche untermischen"), T("Ab und zu kommt statt eines Völker-Spruchs ein Spruch passend zu deiner Klasse."), -62)
GenCheck("holdMode", T("Halten & Loslassen"), T("Taste gedrückt halten, auf einen Slot zeigen, loslassen = auslösen. Loslassen ohne Slot schließt das Rad."), -88)
GenCheck("numberKeys", T("Zahlentasten 1–8 bei offenem Rad"), T("Löst den Slot mit der Nummer aus. Funktioniert außerhalb des Kampfes, damit deine Aktionsleisten im Kampf nicht blockiert werden."), -114)
GenCheck("secondPage", T("Zweite Seite (Slots 9–16, Mausrad am Rad)"), T("Mit dem Mausrad über dem Rad zwischen Seite 1 und 2 wechseln."), -140)
GenCheck("pinPosition", T("Rad-Position fixieren"), T("An: Rad öffnet an der gespeicherten Stelle. Aus: am Mauszeiger."), -166)

-- Controller (rechte Spalte)
Label(gp, T("Controller"), 424, -6, "GameFontNormalLarge")
local function PadCheck(key, text, tip, y)
    local cb = CheckBox(gp, text, 420, y)
    cb:SetScript("OnClick", function(self)
        SEW.db[key] = self:GetChecked() and true or false
        UpdateWheel()
    end)
    if tip then Tooltip(cb, text, tip) end
    gen[key] = cb
    return cb
end
PadCheck("padEnabled", T("Controller-Steuerung"), T("Bei aktivem Gamepad (Optionen > Gamepad): Stick in eine Richtung = Slot wählen, A = auslösen, B = schließen, LB/RB oder Steuerkreuz links/rechts = Seite wechseln."), -36)
local stickCheck = CheckBox(gp, T("Rechten Stick verwenden (aus = linker)"), 420, -62)
stickCheck:SetScript("OnClick", function(self)
    SEW.db.padStick = self:GetChecked() and "Right" or "Left"
end)
Tooltip(stickCheck, T("Rechten Stick verwenden (aus = linker)"), T("Mit welchem Stick die Slots gewählt werden, solange das Rad offen ist."))
PadCheck("padCenter", T("Rad mittig öffnen (Controller)"), T("Mit Controller öffnet das Rad in der Bildschirmmitte statt am Mauszeiger (außer die Position ist fixiert)."), -88)
PadCheck("padReleaseFires", T("Stick loslassen = auslösen"), T("Schnell-Modus: Stick in Richtung drücken und loslassen löst den Slot sofort aus, ohne A."), -114)
local padStatus = gp:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
padStatus:SetPoint("TOPLEFT", 424, -146); padStatus:SetWidth(340); padStatus:SetJustifyH("LEFT")

local charCheck = CheckBox(gp, T("Eigenes Profil für diesen Charakter"), 20, -192)
Tooltip(charCheck, T("Eigenes Profil für diesen Charakter"), T("An: Dieser Charakter hat eigene Slots (beim ersten Einschalten werden die aktuellen kopiert). Aus: gemeinsames Profil aller Charaktere."))
charCheck:SetScript("OnClick", function(self)
    SEW:SetCharProfile(self:GetChecked())
    Status("|cff00ff00" .. (self:GetChecked() and T("Charakter-Profil aktiv.") or T("Gemeinsames Profil aktiv.")) .. "|r")
    UpdateWheel()
end)

local fixBtn = Button(gp, "", 240, 22)
fixBtn:SetPoint("TOPLEFT", 20, -230)
fixBtn:SetScript("OnClick", function()
    if SEW.db.manualContext == selectedContext then
        SEW.db.manualContext = "AUTO"
    else
        SEW.db.manualContext = selectedContext
    end
    RefreshAll(); UpdateWheel()
end)
Tooltip(fixBtn, T("Kontext im Rad"), T("Fixiert das Rad dauerhaft auf den gewählten Kontext oder schaltet zurück auf Automatik."))

local langBtn = Button(gp, "", 240, 22)
langBtn:SetPoint("TOPLEFT", 20, -258)
local LANG_ORDER = { "auto", "de", "en" }
local function LangName(v)
    if v == "de" then return T("Deutsch") end
    if v == "en" then return T("Englisch") end
    local eff = (GetLocale and GetLocale() == "deDE") and "de" or "en"
    return T("Auto") .. " (" .. (eff == "de" and "DE" or "EN") .. ")"
end
langBtn:SetScript("OnClick", function()
    local cur = SEW.db.language or "auto"
    local nextV = "auto"
    for i, v in ipairs(LANG_ORDER) do
        if v == cur then nextV = LANG_ORDER[i % #LANG_ORDER + 1] break end
    end
    SEW.db.language = nextV
    RefreshGeneral()
    Status("|cffffd100" .. T("Sprache geändert – bitte /reload eingeben.") .. "|r")
end)
Tooltip(langBtn, T("Sprache"), T("Sprache der Oberfläche und Sprüche. Auto = nach Spiel-Client. Wird nach /reload übernommen."))

local phInfo = gp:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
phInfo:SetPoint("TOPLEFT", 24, -300)
phInfo:SetWidth(740)
phInfo:SetJustifyH("LEFT")
phInfo:SetText(T("Platzhalter für Chat-Texte und Makros: %t Ziel, %n Name, %z Zone, %s Gebiet, %c Klasse, %r Volk, %l Stufe, %g Gilde. Mehrere Varianten mit ## trennen."))

RefreshGeneral = function()
    for k, cb in pairs(gen) do cb:SetChecked(SEW.db[k] and true or false) end
    charCheck:SetChecked(SEW.charDB and SEW.charDB.useOwn and true or false)
    if SEW.db.manualContext == selectedContext then
        fixBtn:SetText(T("Rad: zurück auf Auto"))
    else
        fixBtn:SetText(T("Rad fix: %s"):format(SEW.Contexts:Label(selectedContext)))
    end
    langBtn:SetText(T("Sprache: %s"):format(LangName(SEW.db.language or "auto")))
    stickCheck:SetChecked((SEW.db.padStick or "Right") == "Right")
    if not C_GamePad then
        padStatus:SetText("|cffff5555" .. T("Dieser Client bietet keine Gamepad-Funktionen.") .. "|r")
    elseif GetCVar and GetCVar("GamePadEnable") == "1" then
        padStatus:SetText("|cff00ff00" .. T("Gamepad ist im Spiel aktiv.") .. "|r " .. T("Taste fürs Rad: unten rechts auf „Taste“ klicken und den Pad-Knopf drücken."))
    else
        padStatus:SetText("|cffffd100" .. T("Gamepad ist im Spiel aus (ESC > Optionen > Gamepad).") .. "|r")
    end
end

-- =====================================================================
-- Taste (immer sichtbar)
-- =====================================================================
local keyBtn = Button(cfg, "", 230, 26)
keyBtn:SetPoint("BOTTOMRIGHT", -20, 18)
local capturing = false

local function UpdateKeyButton()
    if capturing then
        keyBtn:SetText("|cffffd100" .. T("Taste drücken... (ESC = Abbruch)") .. "|r")
    else
        local k = SEW.GetBoundKey and SEW:GetBoundKey()
        keyBtn:SetText(T("Taste: %s"):format(k and ("|cff00ff00" .. k .. "|r") or ("|cffff5555" .. T("nicht belegt") .. "|r")))
    end
end

local function StopCapture()
    capturing = false
    cfg:EnableKeyboard(false)
    cfg:SetScript("OnKeyDown", nil)
    if cfg.EnableGamePadButton then
        pcall(cfg.EnableGamePadButton, cfg, false)
        cfg:SetScript("OnGamePadButtonDown", nil)
    end
    UpdateKeyButton()
end

-- Pad-Knöpfe, die das Spiel als Shift/Strg/Alt nutzt, nicht als eigene Taste speichern
local function IsPadModifier(button)
    for _, cv in ipairs({ "GamePadEmulateShift", "GamePadEmulateCtrl", "GamePadEmulateAlt" }) do
        local v = GetCVar and GetCVar(cv)
        if v and v ~= "" and v ~= "NONE" and v == button then return true end
    end
    return false
end

keyBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
keyBtn:SetScript("OnClick", function(_, button)
    if button == "RightButton" then
        if SEW:SetWheelKey(nil) then Status("|cffffd100" .. T("Taste entfernt.") .. "|r") end
        StopCapture()
        return
    end
    capturing = true
    cfg:EnableKeyboard(true)
    cfg:SetScript("OnKeyDown", function(_, key)
        if key == "ESCAPE" then StopCapture(); return end
        if key == "LSHIFT" or key == "RSHIFT" or key == "LCTRL" or key == "RCTRL" or key == "LALT" or key == "RALT" then return end
        local combo = (IsAltKeyDown() and "ALT-" or "") .. (IsControlKeyDown() and "CTRL-" or "") .. (IsShiftKeyDown() and "SHIFT-" or "") .. key
        if SEW:SetWheelKey(combo) then
            Status("|cff00ff00" .. T("Taste %s gespeichert."):format(combo) .. "|r")
        end
        StopCapture()
    end)
    if cfg.EnableGamePadButton and C_GamePad then
        pcall(cfg.EnableGamePadButton, cfg, true)
        cfg:SetScript("OnGamePadButtonDown", function(_, button)
            if button == "PAD2" and not (IsShiftKeyDown() or IsControlKeyDown() or IsAltKeyDown()) then StopCapture(); return end
            if IsPadModifier(button) then return end
            local combo = (IsAltKeyDown() and "ALT-" or "") .. (IsControlKeyDown() and "CTRL-" or "") .. (IsShiftKeyDown() and "SHIFT-" or "") .. button
            if SEW:SetWheelKey(combo) then
                Status("|cff00ff00" .. T("Taste %s gespeichert."):format(combo) .. "|r")
            end
            StopCapture()
        end)
    end
    UpdateKeyButton()
end)
Tooltip(keyBtn, T("Taste für das Rad"), T("Linksklick: neue Taste drücken (auch mit Shift/Strg/Alt). Rechtsklick: Belegung entfernen. Die Taste öffnet/schließt das Rad, Slots per Linksklick auslösen."))
Tooltip(keyBtn, T("Controller"), T("Mit Gamepad: Knopf oder Kombination (z. B. mit LT/RT als Umschalter) drücken. B ohne Umschalter bricht ab."))

-- =====================================================================
-- Refresh
-- =====================================================================
RefreshContexts = function()
    local active = SEW.Contexts:Detect()
    local order = SEW.Contexts:GetOrder()
    for i, key in ipairs(order) do
        local b = GetCtxButton(i)
        b.key = key
        local label = SEW.Contexts:Label(key)
        if SEW.Contexts:IsCustom(key) then label = "|cff99ccff" .. label .. "|r" end
        if key == active then label = "|cff00ff00>|r " .. label end
        if SEW.db.manualContext == key then label = label .. " |cffffd100[Fix]|r" end
        b:SetText(label)
        if key == selectedContext then b:LockHighlight() else b:UnlockHighlight() end
        b:Show()
    end
    for i = #order + 1, #ctxButtons do ctxButtons[i]:Hide() end
    ctxHint:ClearAllPoints()
    ctxHint:SetPoint("TOPLEFT", sp, "TOPLEFT", 22, -28 - #order * 24)
end

RefreshSlots = function()
    local prof = GetProfile()
    slotHeader:SetText(T("Slots: |cffffffff%s|r"):format(SEW.Contexts:Label(selectedContext)))
    for p, b in ipairs(pageBtns) do
        if p == slotPage then b:LockHighlight() else b:UnlockHighlight() end
    end
    for i = 1, PER_PAGE do
        local idx = (slotPage - 1) * PER_PAGE + i
        local s = prof.slots[idx] or {}
        local b = slotButtons[i]
        b.icon:SetTexture(s.icon or FALLBACK_ICON)
        b.name:SetText(s.title or T("Slot"))
        b.num:SetText(idx)
        if idx == selectedSlotIndex then
            b.sel:Show(); b.name:SetTextColor(1, 0.82, 0)
        else
            b.sel:Hide(); b.name:SetTextColor(1, 1, 1)
        end
    end
end

RefreshEditor = function()
    local s = GetSlot() or {}
    editHeader:SetText(T("Slot %d bearbeiten"):format(selectedSlotIndex))
    if not titleEdit:HasFocus() then titleEdit:SetText(s.title or "") end
    if not emoteEdit:HasFocus() then emoteEdit:SetText(s.emote or "") end
    if not chatEdit:HasFocus() then chatEdit:SetText(s.chat or "") end
    if not macroEdit:HasFocus() then macroEdit:SetText(s.macro or "") end
    if not pathEdit:HasFocus() then
        pathEdit:SetText(s.icon or "")
        pathEdit:SetCursorPosition(0)
    end
    iconPreview:SetTexture(s.icon or FALLBACK_ICON)
    voiceBtn:SetText(VoiceLabel(s.voiceCategory))
    local eLabel = s.emote and EmoteLabel(s.emote)
    emoteListBtn:SetText(eLabel or T("Liste"))
    groupCheck:SetChecked(s.chatGroup and true or false)
    sayCheck:SetChecked(s.chatChannel == "SAY")
    targetCheck:SetChecked(s.useTarget ~= false)

    local parts = {}
    if s.emote then parts[#parts + 1] = "/" .. s.emote:lower() end
    local text
    if SEW.db.enableVoiceLines and s.voiceCategory then
        text = T("Zufallsspruch (%s)"):format(VoiceLabel(s.voiceCategory))
    elseif s.chat then
        local lines = SEW:SplitLines(s.chat)
        text = "„" .. (SEW:FillPlaceholders(lines[1] or "") or "") .. "“"
        if #lines > 1 then text = text .. " " .. T("(+%d Varianten)"):format(#lines - 1) end
    end
    if text then
        local where = {}
        if s.chatGroup then where[#where + 1] = T("Gruppe") end
        if s.chatChannel == "SAY" then where[#where + 1] = T("/sagen") end
        if #where == 0 then
            text = text .. " |cffff5555" .. T("(kein Kanal gewählt)") .. "|r"
        else
            text = text .. " -> " .. table.concat(where, " / ")
        end
        parts[#parts + 1] = text
    end
    if s.macro then parts[#parts + 1] = T("Makro") end
    previewText:SetText(T("Beim Klick: %s"):format((#parts > 0) and table.concat(parts, "  +  ") or ("|cff999999" .. T("nichts") .. "|r")))
end

local function GetFilteredIcons()
    local list, needle = {}, (currentFilter or ""):lower()
    for _, item in ipairs(SEW.IconPresets or {}) do
        local catOk = (currentCat == "Alle") or (item.cat == currentCat)
        local txtOk = needle == ""
            or (item.label and item.label:lower():find(needle, 1, true))
            or (item.label and T(item.label):lower():find(needle, 1, true))
            or (item.path and item.path:lower():find(needle, 1, true))
        if catOk and txtOk then list[#list + 1] = item end
    end
    return list
end

RefreshGrid = function()
    for i, b in ipairs(catButtons) do
        if CATEGORIES[i] == currentCat then b:LockHighlight() else b:UnlockHighlight() end
    end
    local list = GetFilteredIcons()
    local pages = math.max(1, math.ceil(#list / GRID_SIZE))
    if gridPage > pages then gridPage = pages end
    if gridPage < 1 then gridPage = 1 end
    local cur = (GetSlot() or {}).icon
    local start = (gridPage - 1) * GRID_SIZE
    for i = 1, GRID_SIZE do
        local b, item = gridButtons[i], list[start + i]
        b.item = item
        if item then
            b.tex:SetTexture(item.path)
            if item.path == cur then b.border:Show() else b.border:Hide() end
            b:Show()
        else
            b:Hide()
        end
    end
    pageLabel:SetText(T("Seite %d/%d  (%d Symbole)"):format(gridPage, pages, #list))
    prevPageBtn:SetEnabled(gridPage > 1)
    nextPageBtn:SetEnabled(gridPage < pages)
end

RefreshAll = function()
    if not SEW.db.secondPage and slotPage == 2 then
        slotPage = 1
        if selectedSlotIndex > PER_PAGE then selectedSlotIndex = 1 end
    end
    if selectedSlotIndex > SEW.MAX_SLOTS then selectedSlotIndex = 1 end
    pageBtns[2]:SetEnabled(SEW.db.secondPage and true or false)
    if activeTab == "slots" then
        RefreshContexts(); RefreshSlots(); RefreshEditor(); RefreshGrid()
    elseif activeTab == "contexts" then
        RefreshCustom()
    elseif activeTab == "auto" then
        RefreshAuto()
    elseif activeTab == "share" then
        RefreshShare()
    elseif activeTab == "general" then
        RefreshGeneral()
    end
    UpdateKeyButton()
end

cfg:SetScript("OnHide", function()
    popup:Hide()
    if capturing then StopCapture() end
    UpdateWheel()
end)

SelectTab("slots")
end -- Build

function SEW:ToggleConfig()
    if not built then Build(); built = true end
    if cfg:IsShown() then
        cfg:Hide()
    else
        SEW.Contexts:EnsureSavedProfiles()
        local active = SEW.Contexts:Detect()
        if SEW:Profiles()[active] then selectedContext = active end
        selectedSlotIndex = 1
        slotPage = 1
        Status("")
        RefreshAll()
        cfg:Show()
    end
end
