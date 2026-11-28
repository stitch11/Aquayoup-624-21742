-- Easy-TP : Le Maelstrom
-- Module separe : Easy-TP/modules/maelstrom.lua
-- Ordre de chargement dans Easy-TP.xml : newcontinents.lua, trefond.lua, vashjir.lua, maelstrom.lua
-- Ordre des onglets : Norfendre, Vashj’ir, Le Maelstrom, Trefond, Pandarie, Draenor
-- Destinations issues de db_worldsafelocs_21742.sql, limites de db_worldmaparea_21742.sql (m_ID 737).

local SRC_W, SRC_H = 1002, 668        -- taille de la carte WoW d'origine
local TILE_SRC = 256
local MAP_COLS, MAP_ROWS = 4, 3
local SCALE = 200 / TILE_SRC          -- meme echelle que les cartes d'origine d'Easy-TP (tuiles de 200 px)
local MAP_WIDTH = SRC_W * SCALE       -- ~783 : tient dans le cadre (fond visible : 794 x 574 px)
local MAP_HEIGHT = SRC_H * SCALE      -- ~522
local TOP_OFFSET = 0                  -- carte calee en haut a gauche du cadre, comme les cartes d'origine

local TAB_INDEX = 9
local TAB_TEXT = "Le Maelstrom"
local MAP_ID = 730                -- map par defaut des commandes .go
local MAP_FOLDER = "TheMaelstrom"         -- Interface\WorldMap\<dossier>\<dossier>1..12 (db_worldmaparea.m_areaName)

-- Limites de la carte en coordonnees monde (db_worldmaparea_21742)
--   horizontal = axe Y monde (Y positif = gauche) ; vertical = axe X monde (X positif = haut)
local BOUNDS = { left = 1556, right = 6, top = 1370, bottom = 337 }

-- Carte entierement revelee : lignes de db_worldmapoverlay_21742 (m_mapAreaID = 737)
--   { name = "NomTexture", w = largeur, h = hauteur, x = offsetX, y = offsetY }
local OVERLAYS = {
    -- Aucun overlay dans db_worldmapoverlay_21742 pour cette carte : rien a reveler
}

-- x, y, z = coordonnees de .go x y z <map> ; maximum 4 icones par zone.
local places = {
    { zone = "Le Maelstrom", name = "Le Maelstrom", x = 853, y = 1074, z = -11, icon = "ville_neutre", map = 730 },
}

local function worldToMap(wx, wy)
    local px = (BOUNDS.left - wy) / (BOUNDS.left - BOUNDS.right) * MAP_WIDTH
    local py = (BOUNDS.top - wx) / (BOUNDS.top - BOUNDS.bottom) * MAP_HEIGHT
    return px, py
end

local function sendTeleport(command)
    if ETP_GMChat then
        ETP_GMChat(command)
    else
        local editBox = DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.editBox
        if editBox then
            editBox:SetText(command)
            ChatEdit_SendText(editBox, false)
        end
    end
end

local function hideOtherPages()
    if onglet_re then onglet_re:Hide() end
    if onglet_ka then onglet_ka:Hide() end
    if onglet_ot then onglet_ot:Hide() end
    if onglet_nf then onglet_nf:Hide() end
    if ETP_pandariaPage then ETP_pandariaPage:Hide() end
    if ETP_draenorPage then ETP_draenorPage:Hide() end
end

local function addMapTiles(page)
    local baseTexture = "Interface\\WorldMap\\" .. MAP_FOLDER .. "\\" .. MAP_FOLDER
    for row = 0, MAP_ROWS - 1 do
        for col = 0, MAP_COLS - 1 do
            local pw = math.min(TILE_SRC, SRC_W - col * TILE_SRC)
            local ph = math.min(TILE_SRC, SRC_H - row * TILE_SRC)
            local tile = page:CreateTexture(nil, "BACKGROUND")
            tile:SetSize(pw * SCALE, ph * SCALE)
            tile:SetPoint("TOPLEFT", page, "TOPLEFT", col * TILE_SRC * SCALE, -row * TILE_SRC * SCALE)
            tile:SetTexture(baseTexture .. (row * MAP_COLS + col + 1))
            tile:SetTexCoord(0, pw / TILE_SRC, 0, ph / TILE_SRC)
        end
    end
end

local function nextPow2(n)
    local p = 16
    while p < n do p = p * 2 end
    return p
end

local function addOverlays(page)
    for _, o in ipairs(OVERLAYS) do
        local path = o.name
        if not string.find(path, "\\", 1, true) then
            path = "Interface\\WorldMap\\" .. MAP_FOLDER .. "\\" .. path
        end
        local wide = math.ceil(o.w / TILE_SRC)
        local tall = math.ceil(o.h / TILE_SRC)
        for j = 1, tall do
            for k = 1, wide do
                local pw = (k < wide) and TILE_SRC or (o.w % TILE_SRC)
                if pw == 0 then pw = TILE_SRC end
                local ph = (j < tall) and TILE_SRC or (o.h % TILE_SRC)
                if ph == 0 then ph = TILE_SRC end
                local fw = (pw == TILE_SRC) and TILE_SRC or nextPow2(pw)
                local fh = (ph == TILE_SRC) and TILE_SRC or nextPow2(ph)

                local t = page:CreateTexture(nil, "ARTWORK")
                t:SetSize(pw * SCALE, ph * SCALE)
                t:SetPoint("TOPLEFT", page, "TOPLEFT",
                    (o.x + TILE_SRC * (k - 1)) * SCALE,
                    -(o.y + TILE_SRC * (j - 1)) * SCALE)
                t:SetTexCoord(0, pw / fw, 0, ph / fh)
                t:SetTexture(path .. (((j - 1) * wide) + k))
            end
        end
    end
end

local function makePage()
    local page = CreateFrame("Frame", "ETP_maelstromPage", ETP_Frame)
    page:SetSize(MAP_WIDTH, MAP_HEIGHT)
    page:SetPoint("TOPLEFT", ETP_Frame, "TOPLEFT", 0, -TOP_OFFSET)
    if page.SetClipsChildren then page:SetClipsChildren(true) end
    page:Hide()

    addMapTiles(page)
    addOverlays(page)

    local title = page:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", page, "TOPLEFT", 8, -5)
    title:SetText(TAB_TEXT)

    local perZone = {}
    for _, place in ipairs(places) do
        perZone[place.zone] = (perZone[place.zone] or 0) + 1
        if perZone[place.zone] <= 4 then
            local px, py = worldToMap(place.x, place.y)
            local command = string.format(".go %s %s %s %d", place.x, place.y, place.z, place.map or MAP_ID)

            local button = CreateFrame("Button", nil, page)
            button:SetSize(24, 24)
            button:SetPoint("TOPLEFT", page, "TOPLEFT", px - 8, -(py - 8))
            button:SetNormalTexture("Interface\\AddOns\\Easy-TP\\images\\" .. place.icon)
            button:SetPushedTexture("Interface\\AddOns\\Easy-TP\\images\\pushed")
            button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")
            button:SetFrameLevel(page:GetFrameLevel() + 5)
            button:SetScript("OnClick", function() sendTeleport(command) end)
            button:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetText(place.name, 1, 1, 1)
                GameTooltip:AddLine(place.zone, 0.8, 0.8, 0.8, true)
                GameTooltip:AddLine("Cliquer pour se téléporter", 0.2, 1, 0.2, true)
                GameTooltip:Show()
            end)
            button:SetScript("OnLeave", function() GameTooltip:Hide() end)
        end
    end
    return page
end

local init = CreateFrame("Frame")
init:RegisterEvent("PLAYER_LOGIN")
init:SetScript("OnEvent", function()
    if not ETP_Frame or not ETP_FrameTab4 then return end

    local page = makePage()

    local tab = CreateFrame("Button", "ETP_FrameTab" .. TAB_INDEX, ETP_Frame, "CharacterFrameTabButtonTemplate")
    tab:SetID(TAB_INDEX)
    tab:SetText(TAB_TEXT)
    tab:SetPoint("LEFT", (ETP_FrameTab8 or ETP_FrameTab4), "RIGHT", -16, 0)
    tab:SetScript("OnClick", function()
        hideOtherPages()
        page:Show()
        PanelTemplates_SetTab(ETP_Frame, TAB_INDEX)
    end)

    -- L'onglet suivant (Trefond, sinon Pandarie) se place apres celui-ci
    local nextTab = ETP_FrameTab7 or ETP_FrameTab5
    if nextTab then
        nextTab:SetPoint("LEFT", tab, "RIGHT", -16, 0)
    end

    local n = 0
    for i = 1, 12 do
        if _G["ETP_FrameTab" .. i] then n = i end
    end
    PanelTemplates_SetNumTabs(ETP_Frame, n)

    -- Cache cette page quand un autre onglet est selectionne
    hooksecurefunc("PanelTemplates_SetTab", function(frame, id)
        if frame == ETP_Frame and id ~= TAB_INDEX then
            page:Hide()
        end
    end)
end)
