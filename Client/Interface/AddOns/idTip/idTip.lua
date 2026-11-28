
-- IDTip - TrinityCore 6.2.4
-- Reception des informations PNJ depuis le serveur

IDTip_Learned = IDTip_Learned or {}

if RegisterAddonMessagePrefix then
    RegisterAddonMessagePrefix("IDTIP")
end

local npcInfo = {}

local learnFrame = CreateFrame("Frame")
learnFrame:RegisterEvent("CHAT_MSG_ADDON")
learnFrame:SetScript("OnEvent", function(self, event, prefix, msg)
    if prefix ~= "IDTIP" then return end

    local e, ai, script, unitClass, spell1, spawn = strsplit(";", msg)
    local real = tonumber(e)

    if not real then return end

    npcInfo[real] = {
        smart = (ai == "SmartAI"),
        script = script,
        unitClass = tonumber(unitClass),
        spell1 = tonumber(spell1),
        spawn = tonumber(spawn)
    }

    local trunc = bit.band(real, 0x7FFFFF)
    if trunc ~= real then
        IDTip_Learned[trunc] = real
    end
end)

local hooksecurefunc, select, UnitBuff, UnitDebuff, UnitAura,
      UnitGUID, GetGlyphSocketInfo, tonumber, strfind =
      hooksecurefunc, select, UnitBuff, UnitDebuff, UnitAura,
      UnitGUID, GetGlyphSocketInfo, tonumber, strfind

local types = {
    spell       = "SpellID:",
    item        = "ItemID:",
    glyph       = "GlyphID:",
    unit        = "NPC ID:",
    quest       = "QuestID:",
    talent      = "TalentID:",
    achievement = "AchievementID:",
    ability     = "AbilityID:",
    currency    = "CurrencyID:",
    smartai     = "SmartAI:",
    script      = "Script core:",
    unitClass   = "Classe:",
    spell1      = "Spell1:",
    guid        = "GUID:"
}

local classNames = {
    [1] = "Guerrier",
    [2] = "Paladin",
    [4] = "Voleur",
    [8] = "Moine / Mage"
}

local function addLine(tooltip, id, type, color)
    local found = false
    local label = color and ("|cff" .. color .. type .. "|r") or type

    for i = 1, 20 do
        local frame = _G[tooltip:GetName() .. "TextLeft" .. i]
        local text

        if frame then
            text = frame:GetText()
        end

        if text and (text == type or text == label) then
            found = true
            break
        end
    end

    if not found then
        tooltip:AddDoubleLine(label, "|cff" .. (color or "ffffff") .. tostring(id))
        tooltip:Show()
    end
end

-- Hyperlinks
local function onSetHyperlink(self, link)
    local type, id = string.match(link, "^(%a+):(%d+)")
    if not type or not id then return end

    if type == "spell" or type == "enchant" or type == "trade" then
        addLine(self, id, types.spell)
    elseif type == "glyph" then
        addLine(self, id, types.glyph)
    elseif type == "talent" then
        addLine(self, id, types.talent)
    elseif type == "quest" then
        addLine(self, id, types.quest)
    elseif type == "achievement" then
        addLine(self, id, types.achievement)
    elseif type == "item" then
        addLine(self, id, types.item)
    elseif type == "currency" then
        addLine(self, id, types.currency)
    end
end

hooksecurefunc(ItemRefTooltip, "SetHyperlink", onSetHyperlink)
hooksecurefunc(GameTooltip, "SetHyperlink", onSetHyperlink)

-- Spells
hooksecurefunc(GameTooltip, "SetUnitBuff", function(self, ...)
    local id = select(11, UnitBuff(...))
    if id then addLine(self, id, types.spell) end
end)

hooksecurefunc(GameTooltip, "SetUnitDebuff", function(self, ...)
    local id = select(11, UnitDebuff(...))
    if id then addLine(self, id, types.spell) end
end)

hooksecurefunc(GameTooltip, "SetUnitAura", function(self, ...)
    local id = select(11, UnitAura(...))
    if id then addLine(self, id, types.spell) end
end)

hooksecurefunc("SetItemRef", function(link, ...)
    local id = tonumber(link:match("spell:(%d+)"))
    if id then addLine(ItemRefTooltip, id, types.spell) end
end)

GameTooltip:HookScript("OnTooltipSetSpell", function(self)
    local id = select(3, self:GetSpell())
    if id then addLine(self, id, types.spell) end
end)

-- NPCs
local function addNPCLines(self, unit)
    if not unit then return end

    local guid = UnitGUID(unit) or ""
    local id = tonumber(guid:match("-(%d+)-%x+$"), 10)

    if not id or guid:match("%a+") == "Player" then
        return
    end

    local smart, script, known = false, nil, false
    local unitClass, spell1, spawn

    local d = IDTip_Data and IDTip_Data[id]

    if IDTip_Data then
        known = true

        if d then
            local real, s, sc = strsplit(";", d)
            id = tonumber(real) or id
            smart = (s == "1")
            script = sc
        end
    else
        id = IDTip_Learned[id] or id

        local info = npcInfo[id]

        if info then
            known = true
            smart = info.smart
            script = info.script
            unitClass = info.unitClass
            spell1 = info.spell1
            spawn = info.spawn
        end
    end

    addLine(GameTooltip, id, types.unit, "00ff00")
    
    if unitClass and classNames[unitClass] then
        addLine(GameTooltip, classNames[unitClass], types.unitClass)
    end

    if spell1 and spell1 ~= 0 then
        addLine(GameTooltip, spell1, types.spell1)
    end

    if known then
        addLine(GameTooltip, smart and "Oui" or "Non", types.smartai)
        addLine(GameTooltip,
            (script and script ~= "") and script or "Non",
            types.script)
    end

    if spawn then addLine(GameTooltip, spawn, types.guid, "ff8000") end
end

GameTooltip:HookScript("OnTooltipSetUnit", function(self)
    if C_PetBattles.IsInBattle() then return end

    local unit = select(2, self:GetUnit())

    if not unit and UnitExists("mouseover")
        and GetMouseFocus() == WorldFrame then
        unit = "mouseover"
    end

    addNPCLines(self, unit)
end)

-- Rattrapage du mouseover
local npcFrame = CreateFrame("Frame")
npcFrame:RegisterEvent("UPDATE_MOUSEOVER_UNIT")

npcFrame:SetScript("OnEvent", function()
    if C_PetBattles.IsInBattle() then return end

    C_Timer.After(0.05, function()
        if GameTooltip:IsShown()
            and GetMouseFocus() == WorldFrame
            and UnitExists("mouseover") then

            addNPCLines(GameTooltip, "mouseover")
        end
    end)
end)

-- Items
local function attachItemTooltip(self)
    local link = select(2, self:GetItem())

    if link then
        local id = select(3, strfind(link,
            "^|%x+|Hitem:(%-?%d+):(%d+):(%d+):(%d+):(%d+):(%d+):(%-?%d+):(%-?%d+)"))

        if id == "0" and TradeSkillFrame ~= nil
            and TradeSkillFrame:IsVisible() then

            if (GetMouseFocus():GetName()) == "TradeSkillSkillIcon" then
                id = GetTradeSkillItemLink(
                    TradeSkillFrame.selectedSkill):match("item:(%d+):") or nil
            else
                for i = 1, 8 do
                    if (GetMouseFocus():GetName()) == "TradeSkillReagent" .. i then
                        id = GetTradeSkillReagentItemLink(
                            TradeSkillFrame.selectedSkill, i):match("item:(%d+):") or nil
                        break
                    end
                end
            end
        end

        if id then
            addLine(self, id, types.item)
        end
    end
end

GameTooltip:HookScript("OnTooltipSetItem", attachItemTooltip)
ItemRefTooltip:HookScript("OnTooltipSetItem", attachItemTooltip)
ItemRefShoppingTooltip1:HookScript("OnTooltipSetItem", attachItemTooltip)
ItemRefShoppingTooltip2:HookScript("OnTooltipSetItem", attachItemTooltip)
ShoppingTooltip1:HookScript("OnTooltipSetItem", attachItemTooltip)
ShoppingTooltip2:HookScript("OnTooltipSetItem", attachItemTooltip)

-- Glyphs
hooksecurefunc(GameTooltip, "SetGlyph", function(self, ...)
    local id = select(4, GetGlyphSocketInfo(...))
    if id then addLine(self, id, types.glyph) end
end)

hooksecurefunc(GameTooltip, "SetGlyphByID", function(self, id)
    if id then addLine(self, id, types.glyph) end
end)

-- Achievement Frame Tooltips
local f = CreateFrame("frame")

f:RegisterEvent("ADDON_LOADED")
f:SetScript("OnEvent", function(_, _, what)
    if what == "Blizzard_AchievementUI" then
        for i, button in ipairs(AchievementFrameAchievementsContainer.buttons) do
            button:HookScript("OnEnter", function()
                GameTooltip:SetOwner(button, "ANCHOR_NONE")
                GameTooltip:SetPoint("TOPLEFT", button, "TOPRIGHT", 0, 0)
                addLine(GameTooltip, button.id, types.achievement)
                GameTooltip:Show()
            end)

            button:HookScript("OnLeave", function()
                GameTooltip:Hide()
            end)
        end
    end
end)

-- Pet battle buttons
hooksecurefunc("PetBattleAbilityButton_OnEnter", function(self)
    local petIndex = C_PetBattles.GetActivePet(LE_BATTLE_PET_ALLY)

    if self:GetEffectiveAlpha() > 0 then
        local id = select(1, C_PetBattles.GetAbilityInfo(
            LE_BATTLE_PET_ALLY, petIndex, self:GetID()))

        if id then
            local oldText = PetBattlePrimaryAbilityTooltip.Description:GetText(id)
            PetBattlePrimaryAbilityTooltip.Description:SetText(
                oldText .. "\r\r" .. types.ability ..
                "|cffffffff " .. id .. "|r")
        end
    end
end)

-- Pet battle auras
hooksecurefunc("PetBattleAura_OnEnter", function(self)
    local parent = self:GetParent()

    local id = select(1, C_PetBattles.GetAuraInfo(
        parent.petOwner, parent.petIndex, self.auraIndex))

    if id then
        local oldText = PetBattlePrimaryAbilityTooltip.Description:GetText(id)
        PetBattlePrimaryAbilityTooltip.Description:SetText(
            oldText .. "\r\r" .. types.ability ..
            "|cffffffff " .. id .. "|r")
    end
end)

-- Currencies
hooksecurefunc(GameTooltip, "SetCurrencyToken", function(self, index)
    local id = tonumber(string.match(
        GetCurrencyListLink(index), "currency:(%d+)"))

    if id then addLine(self, id, types.currency) end
end)

hooksecurefunc(GameTooltip, "SetCurrencyByID", function(self, id)
    if id then addLine(self, id, types.currency) end
end)

hooksecurefunc(GameTooltip, "SetCurrencyTokenByID", function(self, id)
    if id then addLine(self, id, types.currency) end
end)
