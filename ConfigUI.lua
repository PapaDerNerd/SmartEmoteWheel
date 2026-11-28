local _, SEW = ...

-- =====================================================================
--  SmartEmoteWheel – Optionen (Layout v0.8.0)
--  Links: Kontexte + Allgemein | Mitte: 8 Slots (ziehen = sortieren) +
--  Slot-Bearbeitung | Rechts: Symbol-Raster mit Kategorien
--  Alle Änderungen werden sofort übernommen.
-- =====================================================================

local T = SEW.T
local BD = BackdropTemplateMixin and "BackdropTemplate" or nil
local FALLBACK_ICON = "Interface\\Icons\\INV_Misc_Note_01"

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
local currentFilter, currentCat, gridPage = "", "Alle", 1
local GRID_COLS, GRID_ROWS, ICON_SIZE, ICON_GAP = 6, 7, 36, 6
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
    return SEW.db.profiles[selectedContext] or SEW.db.profiles.WORLD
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
    if SEW.RefreshWheel and SmartEmoteWheelFrame and SmartEmoteWheelFrame:IsShown() then
        SEW:RefreshWheel()
    end
end

-- ---------------------------------------------------------------------
-- Hauptfenster
-- ---------------------------------------------------------------------
local cfg, Status, RefreshAll, RefreshSlots, RefreshEditor, RefreshGrid, RefreshContexts
local built = false

local function Build()
cfg = CreateFrame("Frame", "SmartEmoteWheelConfigFrame", UIParent, BD)
cfg:SetSize(800, 600)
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
title:SetText(T("SmartEmoteWheel – Optionen"))

local closeBtn = CreateFrame("Button", nil, cfg, "UIPanelCloseButton")
closeBtn:SetPoint("TOPRIGHT", -5, -5)

local statusLabel = cfg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
statusLabel:SetPoint("BOTTOM", 0, 52)

Status = function(text)
    statusLabel:SetText(text or "")
end


-- ---------------------------------------------------------------------
-- Popup-Auswahlliste (für Emote und Voice)
-- ---------------------------------------------------------------------
local popup = CreateFrame("Frame", nil, cfg, BD)
popup:SetFrameStrata("FULLSCREEN_DIALOG")
popup:EnableMouse(true)
popup:Hide()
Backdrop(popup, 0.05, 0.05, 0.08, 0.97)
popup.buttons = {}
popup.anchor = nil

local function ShowPopup(anchor, items, onPick)
    if popup:IsShown() and popup.anchor == anchor then popup:Hide(); return end
    popup.anchor = anchor
    local perCol, bw, bh = 12, 112, 18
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

-- ---------------------------------------------------------------------
-- LINKS: Kontexte + Allgemein
-- ---------------------------------------------------------------------
Label(cfg, T("Kontexte"), 24, -46)
local ctxButtons = {}
for i, key in ipairs(SEW.ContextOrder) do
    local b = Button(cfg, key, 145, 24)
    b:SetPoint("TOPLEFT", 20, -64 - (i - 1) * 26)
    b.key = key
    b:SetScript("OnClick", function()
        selectedContext = key
        selectedSlotIndex = 1
        popup:Hide()
        RefreshAll()
    end)
    ctxButtons[i] = b
end

local ctxHint = cfg:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
ctxHint:SetPoint("TOPLEFT", 22, -330)
ctxHint:SetWidth(145)
ctxHint:SetJustifyH("LEFT")
ctxHint:SetText(T("|cff00ff00>|r = gerade aktiv"))

Label(cfg, T("Allgemein"), 24, -352)
local voiceCheck = CheckBox(cfg, T("Völker-Sprüche"), 20, -370)
voiceCheck:SetScript("OnClick", function(self)
    SEW.db.enableVoiceLines = self:GetChecked() and true or false
    RefreshEditor(); UpdateWheel()
end)
Tooltip(voiceCheck, T("Völker-Sprüche"), T("Slots mit Voice-Kategorie sagen einen zufälligen, zu Volk und Geschlecht passenden Spruch statt des festen Chat-Texts."))

local pinCheck = CheckBox(cfg, T("Rad-Position fixieren"), 20, -394)
pinCheck:SetScript("OnClick", function(self)
    SEW.db.pinPosition = self:GetChecked() and true or false
end)
Tooltip(pinCheck, T("Rad-Position fixieren"), T("An: Rad öffnet an der gespeicherten Stelle. Aus: am Mauszeiger."))

local fixBtn = Button(cfg, "", 145, 22)
fixBtn:SetPoint("TOPLEFT", 20, -424)
fixBtn:SetScript("OnClick", function()
    if SEW.db.manualContext == selectedContext then
        SEW.db.manualContext = "AUTO"
    else
        SEW.db.manualContext = selectedContext
    end
    RefreshContexts(); UpdateWheel()
end)
Tooltip(fixBtn, T("Kontext im Rad"), T("Fixiert das Rad dauerhaft auf den gewählten Kontext oder schaltet zurück auf Automatik."))

local langBtn = Button(cfg, "", 145, 22)
langBtn:SetPoint("TOPLEFT", 20, -450)
local LANG_ORDER = { "auto", "de", "en" }
local function LangName(v)
    if v == "de" then return T("Deutsch") end
    if v == "en" then return T("Englisch") end
    local eff = (GetLocale and GetLocale() == "deDE") and "de" or "en"
    return T("Auto") .. " (" .. (eff == "de" and "DE" or "EN") .. ")"
end
local function UpdateLangButton()
    langBtn:SetText(T("Sprache: %s"):format(LangName(SEW.db.language or "auto")))
end
langBtn.Update = UpdateLangButton
langBtn:SetScript("OnClick", function()
    local cur = SEW.db.language or "auto"
    local nextV = "auto"
    for i, v in ipairs(LANG_ORDER) do
        if v == cur then nextV = LANG_ORDER[i % #LANG_ORDER + 1] break end
    end
    SEW.db.language = nextV
    UpdateLangButton()
    Status("|cffffd100" .. T("Sprache geändert – bitte /reload eingeben.") .. "|r")
end)
Tooltip(langBtn, T("Sprache"), T("Sprache der Oberfläche und Sprüche. Auto = nach Spiel-Client. Wird nach /reload übernommen."))
cfg.langBtn = langBtn

-- ---------------------------------------------------------------------
-- MITTE oben: 8 Slots, per Ziehen sortierbar
-- ---------------------------------------------------------------------
local slotBox = CreateFrame("Frame", nil, cfg, BD)
slotBox:SetSize(300, 232)
slotBox:SetPoint("TOPLEFT", 178, -46)
Backdrop(slotBox)

local slotHeader = Label(slotBox, "", 12, -10, "GameFontNormal")
Label(slotBox, T("Klicken = bearbeiten, ziehen = sortieren"), 12, -26, "GameFontDisableSmall")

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
    Status("|cff00ff00" .. T("Slot %d und %d getauscht."):format(from, to) .. "|r")
    RefreshAll(); UpdateWheel()
end

for i = 1, 8 do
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
    b.num:SetText(i)
    b.name = slotBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.name:SetPoint("TOP", b, "BOTTOM", 0, -2)
    b.name:SetWidth(68)
    b.name:SetHeight(14)
    b:RegisterForDrag("LeftButton")
    b:SetScript("OnClick", function()
        selectedSlotIndex = i
        popup:Hide()
        RefreshSlots(); RefreshEditor(); RefreshGrid()
    end)
    b:SetScript("OnDragStart", function()
        dragFrom = i
        dragIcon.tex:SetTexture(b.icon:GetTexture())
        dragIcon:Show()
    end)
    b:SetScript("OnDragStop", function()
        dragIcon:Hide()
        local from = dragFrom
        dragFrom = nil
        if not from then return end
        for j = 1, 8 do
            if slotButtons[j]:IsMouseOver() then
                MoveSlot(from, j)
                return
            end
        end
    end)
    slotButtons[i] = b
end

local moveLeft = Button(slotBox, T("< Nach vorne"), 132, 20)
moveLeft:SetPoint("BOTTOMLEFT", 14, 10)
moveLeft:SetScript("OnClick", function()
    MoveSlot(selectedSlotIndex, (selectedSlotIndex - 2) % 8 + 1)
end)
local moveRight = Button(slotBox, T("Nach hinten >"), 132, 20)
moveRight:SetPoint("BOTTOMRIGHT", -14, 10)
moveRight:SetScript("OnClick", function()
    MoveSlot(selectedSlotIndex, selectedSlotIndex % 8 + 1)
end)

-- ---------------------------------------------------------------------
-- MITTE unten: Slot bearbeiten
-- ---------------------------------------------------------------------
local editBox = CreateFrame("Frame", nil, cfg, BD)
editBox:SetSize(300, 236)
editBox:SetPoint("TOPLEFT", 178, -284)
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

Label(editBox, T("Symbol:"), 12, -148, "GameFontHighlightSmall")
local iconPreview = editBox:CreateTexture(nil, "ARTWORK")
iconPreview:SetSize(24, 24)
iconPreview:SetPoint("TOPLEFT", 76, -141)
iconPreview:SetTexCoord(0.07, 0.93, 0.07, 0.93)
local pathEdit = EditBox(editBox, 110, -142, 175)
Tooltip(pathEdit, T("Symbol-Pfad"), T("Eigener Texturpfad ohne Endung, z. B. Interface\\Icons\\INV_Misc_Gem_Ruby_01. Mit Enter übernehmen."))

local groupCheck = CheckBox(editBox, T("Gruppe/Raid"), 10, -168)
local sayCheck = CheckBox(editBox, T("Solo: /sagen"), 108, -168)
local targetCheck = CheckBox(editBox, T("Auf Ziel"), 206, -168)
Tooltip(groupCheck, T("Gruppe/Raid"), T("In einer Gruppe wird der Text im Gruppen- bzw. Raidchat gesendet."))
Tooltip(sayCheck, T("Solo: /sagen"), T("Ohne Gruppe (oder wenn Gruppe aus ist) wird der Text per /sagen gesendet."))
Tooltip(targetCheck, T("Auf Ziel"), T("Das Emote wird auf dein aktuelles Ziel ausgeführt (z. B. „winkt Grunzi zu“)."))

local previewText = editBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
previewText:SetPoint("TOPLEFT", 12, -198)
previewText:SetWidth(276)
previewText:SetHeight(30)
previewText:SetJustifyH("LEFT")
previewText:SetJustifyV("TOP")
previewText:SetTextColor(0.75, 0.95, 0.85)

-- Eingaben sofort übernehmen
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

-- ---------------------------------------------------------------------
-- RECHTS: Symbol-Raster mit Kategorien und Filter
-- ---------------------------------------------------------------------
local pickerBox = CreateFrame("Frame", nil, cfg, BD)
pickerBox:SetSize(290, 474)
pickerBox:SetPoint("TOPLEFT", 488, -46)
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

-- ---------------------------------------------------------------------
-- UNTEN: Zurücksetzen + Taste
-- ---------------------------------------------------------------------
local slotResetBtn = Button(cfg, T("Slot Standard"), 130, 26)
slotResetBtn:SetPoint("BOTTOMLEFT", 20, 18)
slotResetBtn:SetScript("OnClick", function()
    local def = SEW.DefaultProfiles[selectedContext]
    if def and def.slots[selectedSlotIndex] then
        GetProfile().slots[selectedSlotIndex] = SEW.CopySlot(def.slots[selectedSlotIndex])
        Status("|cffffd100" .. T("Slot %d auf Standard gesetzt."):format(selectedSlotIndex) .. "|r")
        RefreshAll(); UpdateWheel()
    end
end)

local ctxResetBtn = Button(cfg, T("Kontext Standard"), 150, 26)
ctxResetBtn:SetPoint("LEFT", slotResetBtn, "RIGHT", 8, 0)
ctxResetBtn:SetScript("OnClick", function()
    SEW.Contexts:ResetProfile(selectedContext)
    Status("|cffffd100" .. T("Kontext auf Standard gesetzt.") .. "|r")
    RefreshAll(); UpdateWheel()
end)
Tooltip(ctxResetBtn, T("Kontext Standard"), T("Setzt alle 8 Slots dieses Kontexts (inkl. Reihenfolge) auf die Standardwerte zurück."))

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
    UpdateKeyButton()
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
    UpdateKeyButton()
end)
Tooltip(keyBtn, T("Taste für das Rad"), T("Linksklick: neue Taste drücken (auch mit Shift/Strg/Alt). Rechtsklick: Belegung entfernen. Die Taste öffnet/schließt das Rad, Slots per Linksklick auslösen."))

-- ---------------------------------------------------------------------
-- Refresh
-- ---------------------------------------------------------------------
function RefreshContexts()
    local active = SEW.Contexts:Detect()
    for _, b in ipairs(ctxButtons) do
        local label = SEW.Contexts:Label(b.key)
        if b.key == active then label = "|cff00ff00>|r " .. label end
        if SEW.db.manualContext == b.key then label = label .. " |cffffd100[Fix]|r" end
        b:SetText(label)
        if b.key == selectedContext then b:LockHighlight() else b:UnlockHighlight() end
    end
    local prof = GetProfile()
    if SEW.db.manualContext == selectedContext then
        fixBtn:SetText(T("Rad: zurück auf Auto"))
    else
        fixBtn:SetText(T("Rad fix: %s"):format(SEW.Contexts:Label(selectedContext)))
    end
    voiceCheck:SetChecked(SEW.db.enableVoiceLines and true or false)
    pinCheck:SetChecked(SEW.db.pinPosition and true or false)
    if cfg.langBtn then cfg.langBtn.Update() end
end

function RefreshSlots()
    local prof = GetProfile()
    slotHeader:SetText(T("Slots: |cffffffff%s|r"):format(SEW.Contexts:Label(selectedContext)))
    for i = 1, 8 do
        local s = prof.slots[i] or {}
        local b = slotButtons[i]
        b.icon:SetTexture(s.icon or FALLBACK_ICON)
        b.name:SetText(s.title or T("Slot"))
        if i == selectedSlotIndex then
            b.sel:Show(); b.name:SetTextColor(1, 0.82, 0)
        else
            b.sel:Hide(); b.name:SetTextColor(1, 1, 1)
        end
    end
end

function RefreshEditor()
    local s = GetSlot() or {}
    editHeader:SetText(T("Slot %d bearbeiten"):format(selectedSlotIndex))
    if not titleEdit:HasFocus() then titleEdit:SetText(s.title or "") end
    if not emoteEdit:HasFocus() then emoteEdit:SetText(s.emote or "") end
    if not chatEdit:HasFocus() then chatEdit:SetText(s.chat or "") end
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

    -- Vorschau, was beim Auslösen passiert
    local parts = {}
    if s.emote then parts[#parts + 1] = "/" .. s.emote:lower() end
    local text
    if SEW.db.enableVoiceLines and s.voiceCategory then
        text = T("Zufallsspruch (%s)"):format(VoiceLabel(s.voiceCategory))
    elseif s.chat then
        text = "„" .. s.chat .. "“"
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

function RefreshGrid()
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

function RefreshAll()
    RefreshContexts()
    RefreshSlots()
    RefreshEditor()
    RefreshGrid()
    UpdateKeyButton()
end

cfg:SetScript("OnHide", function()
    popup:Hide()
    if capturing then StopCapture() end
    UpdateWheel()
end)

end -- Build

function SEW:ToggleConfig()
    if not built then Build(); built = true end
    if cfg:IsShown() then
        cfg:Hide()
    else
        SEW.Contexts:EnsureSavedProfiles()
        -- beim Öffnen direkt den gerade aktiven Kontext zeigen
        local active = SEW.Contexts:Detect()
        if SEW.db.profiles[active] then selectedContext = active end
        selectedSlotIndex = 1
        Status("")
        RefreshAll()
        cfg:Show()
    end
end
