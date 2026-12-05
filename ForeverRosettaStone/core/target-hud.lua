local _, Addon = ...

local trackerHooks = setmetatable({}, { __mode = "k" })
local castStarts = { UNIT_SPELLCAST_START = true, UNIT_SPELLCAST_CHANNEL_START = true, UNIT_SPELLCAST_EMPOWER_START = true }
local castStops = { UNIT_SPELLCAST_STOP = true, UNIT_SPELLCAST_CHANNEL_STOP = true, UNIT_SPELLCAST_EMPOWER_STOP = true,
    UNIT_SPELLCAST_FAILED = true, UNIT_SPELLCAST_INTERRUPTED = true }

local function Readable(value, kind)
    return (not issecretvalue or not issecretvalue(value))
        and (not canaccessallvalues or canaccessallvalues(value))
        and type(value) == kind
end

local function Key(text)
    if not Readable(text, "string") then return end
    return text:gsub("|[cC]%x%x%x%x%x%x%x%x", ""):gsub("|[rR]", "")
        :gsub("\194\160", " "):gsub("%s+", " "):match("^%s*(.-)%s*$")
end

local function ReplaceIfFits(font, source, target)
    if not font or not font.GetStringHeight or not Readable(target, "string") or target == "" then return end
    local original = font:GetText()
    if not Key(source) or Key(original) ~= Key(source) or original == target then return end
    local height = font:GetStringHeight()
    if not Readable(height, "number") or height <= 0 then return end
    font:SetText(target)
    local current = font:GetStringHeight()
    -- Native layout has already reserved space for the source line.
    if not Readable(current, "number") or current > height then font:SetText(original) end
end

local function CanEdit(frame)
    return frame and not frame:IsForbidden() and not (InCombatLockdown() and frame:IsProtected())
end

local function FinnishFeature(id)
    return Addon.lifecycle == "ready" and Addon:GetTargetLocale() == "fiFI" and Addon:IsFeatureEnabled(id)
end

local function TranslateTrackerHeader(tracker)
    for _, row in ipairs({
        { tracker, "QUESTS_LABEL" },
        { ObjectiveTrackerFrame, "TRACKER_ALL_OBJECTIVES" },
    }) do
        local frame, key = row[1], row[2]
        if CanEdit(frame) and frame.Header then
            ReplaceIfFits(frame.Header.Text, _G[key], Addon:GetClientLabel(key, "fiFI"))
        end
    end
end

local function UpdateTracker(tracker, block)
    if not FinnishFeature("questTrackerTooltip") or not CanEdit(block)
        or block.parentModule ~= tracker or not Addon:IsReadableEntityID(block.id)
        or type(block.usedLines) ~= "table" then return end

    TranslateTrackerHeader(tracker)
    local target = ForeverRosettaStoneDB:GetQuest(block.id, "fiFI")
    local source = ForeverRosettaStoneDB:GetQuest(block.id, GetLocale())
    if target and source and target.title then
        local title = Addon:FormatQuestText(target.title, block.id, "fiFI")
        local visible = block.HeaderText and Key(block.HeaderText:GetText())
        local prefix, rest
        if visible then prefix, rest = visible:match("^(%[%d+%]%s+)(.+)$") end
        if title and rest and rest == Key(source.title) then
            ReplaceIfFits(block.HeaderText, visible, prefix .. title)
        else
            ReplaceIfFits(block.HeaderText, source.title, title)
        end
    end

    local translations = {}
    for _, row in ipairs(Addon:GetProgressLines(block.id)) do
        local native = Key(row.native)
        if native and native ~= "" then
            local label, count
            if row.translated ~= row.native then
                label, count = row.translated:match("^(.-): (%d+/%d+)$")
            end
            local text = label and (count .. " " .. label) or row.translated
            local prior = translations[native]
            translations[native] = (prior == nil or prior == text) and text or false
        end
    end
    for index, line in pairs(block.usedLines) do
        if type(index) == "number" and line.used and not line:IsForbidden() and line.Text then
            local native = line.Text:GetText()
            local text = translations[Key(native)]
            ReplaceIfFits(line.Text, native, text)
        end
    end
end

local function HookQuestTracker()
    local tracker = QuestObjectiveTracker
    if not tracker or trackerHooks[tracker] or type(tracker.DoQuestObjectives) ~= "function" then return end
    local ok = pcall(hooksecurefunc, tracker, "DoQuestObjectives", function(self, block)
        -- Client presets and third-party trackers may use other widgets.
        pcall(UpdateTracker, self, block)
    end)
    if ok then trackerHooks[tracker] = true end
end

local function Label(frame, anchor, font, x, y)
    local label = frame:CreateFontString(nil, "OVERLAY", font)
    label:SetPoint("CENTER", UIParent, anchor, x, y)
    label:Hide()
    return label
end

function Addon:InstallTargetHUD()
    HookQuestTracker()
    local frame = self:NewFrame("Frame", nil, UIParent)
    local zoneLabel = Label(frame, "TOP", "GameFontNormalLarge", 0, -180)
    local castLabel = Label(frame, "BOTTOM", "GameFontNormal", 0, 174)
    local lastPlace, zoneVersion, activeCast = nil, 0, nil
    local generation = self.generation

    local function RefreshTracker()
        HookQuestTracker()
        local tracker = QuestObjectiveTracker
        if tracker and type(tracker.MarkDirty) == "function" and not InCombatLockdown() then
            pcall(tracker.MarkDirty, tracker)
        end
    end

    hooksecurefunc(self, "RefreshFeatures", function()
        if generation ~= self.generation then return end
        RefreshTracker()
        if not FinnishFeature("minimapLocationTooltip") then zoneLabel:Hide() end
        if not FinnishFeature("spellTooltip") then castLabel:Hide() end
    end)

    for _, event in ipairs({ "ADDON_LOADED", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED",
        "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA" }) do frame:RegisterEvent(event) end
    for event in pairs(castStarts) do pcall(frame.RegisterUnitEvent, frame, event, "player") end
    for event in pairs(castStops) do pcall(frame.RegisterUnitEvent, frame, event, "player") end

    frame:SetScript("OnEvent", function(_, event, unit, castID, spellID)
        if generation ~= self.generation then return end
        if event == "ADDON_LOADED" or event == "PLAYER_REGEN_ENABLED" or event == "PLAYER_ENTERING_WORLD" then
            RefreshTracker()
        elseif castStarts[event] then
            if unit ~= "player" then return end
            local name = FinnishFeature("spellTooltip") and self:IsReadableEntityID(spellID)
                and ForeverRosettaStoneDB:GetSpellName(spellID, "fiFI")
            activeCast = Readable(castID, "string") and castID or nil
            if not name then castLabel:Hide(); return end
            local bar = PlayerCastingBarFrame
            if bar and not bar:IsForbidden() and bar:IsVisible() then
                castLabel:ClearAllPoints()
                castLabel:SetPoint("TOP", bar, "BOTTOM", 0, -4)
            end
            castLabel:SetText(name)
            castLabel:Show()
        elseif castStops[event] then
            if unit == "player" and (not activeCast or not Readable(castID, "string") or castID == activeCast) then
                castLabel:Hide()
                activeCast = nil
            end
        elseif FinnishFeature("minimapLocationTooltip") then
            local location = ForeverRosettaStoneDB:GetPlayerLocation("fiFI")
            local place = location and ((location.subzone and location.subzone.name) or (location.zone and location.zone.name))
            if place == lastPlace then return end
            lastPlace, zoneVersion = place, zoneVersion + 1
            if not place then zoneLabel:Hide(); return end
            zoneLabel:SetText(place)
            zoneLabel:Show()
            local shown = zoneVersion
            C_Timer.After(3, function()
                if shown == zoneVersion then zoneLabel:Hide() end
            end)
        end
    end)
    RefreshTracker()
end
