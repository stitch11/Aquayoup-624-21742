-- Easy-TP : Vashj’ir
-- Module separe : Easy-TP/modules/vashjir.lua
-- Ordre de chargement dans Easy-TP.xml : newcontinents.lua, trefond.lua, vashjir.lua, maelstrom.lua
-- Ordre des onglets : Norfendre, Vashj’ir, Le Maelstrom, Trefond, Pandarie, Draenor
-- Destinations issues de db_worldsafelocs_21742.sql, limites de db_worldmaparea_21742.sql (m_ID 613).

local SRC_W, SRC_H = 1002, 668        -- taille de la carte WoW d'origine
local TILE_SRC = 256
local MAP_COLS, MAP_ROWS = 4, 3
local SCALE = 200 / TILE_SRC          -- meme echelle que les cartes d'origine d'Easy-TP (tuiles de 200 px)
local MAP_WIDTH = SRC_W * SCALE       -- ~783 : tient dans le cadre (fond visible : 794 x 574 px)
local MAP_HEIGHT = SRC_H * SCALE      -- ~522
local TOP_OFFSET = 0                  -- carte calee en haut a gauche du cadre, comme les cartes d'origine

local TAB_INDEX = 8
local TAB_TEXT = "Vashj’ir"
local MAP_ID = 0                -- map par defaut des commandes .go
local MAP_FOLDER = "Vashjir"         -- Interface\WorldMap\<dossier>\<dossier>1..12 (db_worldmaparea.m_areaName)

-- Limites de la carte en coordonnees monde (db_worldmaparea_21742)
--   horizontal = axe Y monde (Y positif = gauche) ; vertical = axe X monde (X positif = haut)
local BOUNDS = { left = 8754, right = 1808, top = -3720, bottom = -8352 }

-- Carte entierement revelee : lignes de db_worldmapoverlay_21742 (m_mapAreaID = 613)
--   { name = "NomTexture", w = largeur, h = hauteur, x = offsetX, y = offsetY }
local OVERLAYS = {
    -- Aucun overlay dans db_worldmapoverlay_21742 pour cette carte : rien a reveler
}

-- x, y, z = coordonnees de .go x y z <map> .
local places = {
    { zone = "Étendues Scintillantes", name = "Ilo a la surface : Départ de Alliance", x = -5321 , y =  3913, z =  6, icon = "ville_alliance" },
    { zone = "Étendues Scintillantes", name = "Ilo a la surface : Départ de la Horde", x = -5656 , y =  3724, z =  6, icon = "ville_horde" },
    { zone = "Forêt de Kelp’thar", name = "Balafre du Contrebandier", x = -4581 , y =  3486, z =  -101, icon = "ville_alliance" },
    { zone = "Forêt de Kelp’thar", name = "Le Fend-les-flots (épave)", x =-4446 , y =  3815, z =  -80, icon = "ville_alliance" },
    { zone = "Forêt de Kelp’thar", name = "La Giène immortelle (épave)", x =-4612 , y =  3980, z =   -68, icon = "ville_horde" },
    { zone = "Forêt de Kelp’thar", name = "L'Etreinte", x =-5418 , y =  3494, z =  -71, icon = "ville_neutre" },
    { zone = "", name = "Chambre du Clair-obscur", x = -5233 , y =  3980 , z = -16, icon = "ville_neutre" },
    { zone = "Etendues Chatoyantes", name = "Creux des Flots argentés", x =  -6113,y = 4289,z = -347, icon = "ville_neutre" },
    { zone = "Etendues Chatoyantes", name = "Nespirah",  x = -6372, y = 4116,z = -435, icon = "ville_neutre" },
    { zone = "Etendues Chatoyantes", name = "Ruines de Vashj'ir",  x=-6518 , y= 4698, z= -552, icon = "ville_neutre" },
    { zone = "Etendues Chatoyantes", name = "Le reflus Tranquille",  x = -6606, y = 4304, z = -562, icon = "ville_alliance" },
    { zone = "", name = "Le repos de la Légion",  x =  -6781, y = 4205, z = -479, icon = "ville_horde" },
    { zone = "", name = "Crète de Biel'aran",  x = -7334, y = 4203, z = -230, icon = "ville_neutre" },

    { zone = "Forêt de Kelp’thar", name = "Première terrasse de varech", x = -4630, y = 3796, z = -119, icon = "ville_neutre" },
    { zone = "Forêt de Kelp’thar", name = "Terrasse de varech moyenne", x = -5001, y = 3444, z = -126, icon = "ville_neutre" },
    { zone = "Étendues Scintillantes", name = "Saillie des Vrykuls", x = -7227, y = 4284, z = -274, icon = "ville_neutre" },
    { zone = "Étendues Scintillantes", name = "Tranchée des Flots argentés", x = -6118, y = 4113, z = -508, icon = "ville_neutre" },
    { zone = "Étendues Scintillantes", name = "Ruines centrales", x = -6800, y = 4561, z = -604, icon = "ville_neutre" },
    { zone = "Profondeurs abyssales", name = "Gueule des abysses (Trône des Marées)", x = -5587, y = 5456, z = -1799, icon = "instance" },
    { zone = "Profondeurs abyssales", name = "Cœur-de-Pierre", x = 845, y = 991, z = 319, icon = "instance" },


--  { zone = "Profondeurs abyssales", name = "Fin de Korthun", x = -6820, y = 6121, z = -616, icon = "pushed" },
--  { zone = "Profondeurs abyssales", name = "Visage de Mariana", x = -6296, y = 6046, z = -788, icon = "pushed" },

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
    local page = CreateFrame("Frame", "ETP_vashjirPage", ETP_Frame)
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
            button:SetSize(16, 16)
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
    tab:SetPoint("LEFT", ETP_FrameTab4, "RIGHT", -16, 0)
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
