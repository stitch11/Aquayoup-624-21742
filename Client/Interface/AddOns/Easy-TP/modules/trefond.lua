-- Easy-TP : Trefond (Deepholm)
-- Module separe : Easy-TP/modules/trefond.lua
-- A charger APRES newcontinents.lua dans le .xml / .toc.
-- Destinations issues de db_worldsafelocs_21742.sql (map 646).
-- Onglet place juste apres Norfendre ; Pandarie et Draenor sont decales a droite.

----------------------------------------------------------------------------------------
-- TAILLE DE LA CARTE
-- La vraie carte WoW fait 1002 x 668 px (grille de 4 x 3 tuiles de 256 px, recadree).
-- On l'affiche a l'echelle des cartes d'origine d'Easy-TP (tuiles de 200 px) => ~783 x 522 px.
----------------------------------------------------------------------------------------
local SRC_W, SRC_H = 1002, 668
local TILE_SRC = 256
local MAP_COLS, MAP_ROWS = 4, 3
local SCALE = 200 / TILE_SRC          -- meme echelle que les cartes d'origine d'Easy-TP (tuiles de 200 px)
local MAP_WIDTH = SRC_W * SCALE       -- ~783 : tient dans le cadre (fond visible : 794 x 574 px)
local MAP_HEIGHT = SRC_H * SCALE      -- ~522
local TOP_OFFSET = 0                  -- carte calee en haut a gauche du cadre, comme les cartes d'origine

local TAB_INDEX = 7
local MAP_ID = 646
local DEEPHOLM_WMA_ID = 640

----------------------------------------------------------------------------------------
-- CARTE ENTIEREMENT REVELEE
-- Les zones "non explorees" sont des overlays (WorldMapOverlay) non dessines par defaut.
-- Remplissez OVERLAYS avec les lignes de la table db_worldmapoverlay_21742 (m_mapAreaID = 640).
-- Voir la requete SQL fournie dans la reponse. Chaque entree :
--   { name = "NomTexture", w = largeur, h = hauteur, x = offsetX, y = offsetY }
----------------------------------------------------------------------------------------
local OVERLAYS = {
    { name = "TempleOfEarth",      w = 355, h = 345, x = 287, y = 177 },  -- Temple de la Terre
    { name = "CrimsonExpanse",     w = 462, h = 400, x = 540, y = 12  },  -- Étendues cramoisies
    { name = "DeathwingsFall",     w = 454, h = 343, x = 549, y = 297 },  -- Chute de Aile de mort
    { name = "NeedlerockChasm",    w = 378, h = 359, x = 20,  y = 0   },  -- Gouffre de Rochepointe
    { name = "NeedlerockSlag",     w = 370, h = 285, x = 0,   y = 146 },  -- Scories de Rochepointe
    { name = "ScouredReach",       w = 516, h = 287, x = 448, y = 0   },  -- Étendue ravagée
    { name = "StoneHearth",        w = 371, h = 354, x = 0,   y = 314 },  -- Âtrepierre
    { name = "StormsFuryWreckage", w = 292, h = 285, x = 458, y = 383 },  -- Épave de la Fureur de la tempête
    { name = "ThePaleRoost",       w = 467, h = 273, x = 85,  y = 0   },  -- Le Perchoir pâle
    { name = "TherazanesThrone",   w = 274, h = 156, x = 434, y = 0   },  -- Trône de Therazane
    { name = "TheShatteredField",  w = 430, h = 230, x = 141, y = 438 },  -- Le champ Brisé
    { name = "TwilightOverlook",   w = 411, h = 248, x = 570, y = 420 },  -- Surplomb du Crépuscule
    { name = "TwilightTerrace",    w = 237, h = 198, x = 297, y = 384 },  -- Terrasse du Crépuscule
    { name = "TempleOfEarth",      w = 355, h = 345, x = 472, y = 186 },  --  Précipice du Crépuscule

}

----------------------------------------------------------------------------------------
-- LIMITES DE LA CARTE EN COORDONNEES MONDE (db_worldmaparea_21742, m_ID 640, map 646)
--   horizontal de la carte = axe Y monde (Y positif = ouest = gauche)
--   vertical   de la carte = axe X monde (X positif = nord   = haut)
----------------------------------------------------------------------------------------
local BOUNDS = {
    left   =  3052,
    right  = -2047,
    top    =  2795,
    bottom = -604,
}

local function worldToMap(wx, wy)
    local px = (BOUNDS.left - wy) / (BOUNDS.left - BOUNDS.right) * MAP_WIDTH
    local py = (BOUNDS.top - wx) / (BOUNDS.top - BOUNDS.bottom) * MAP_HEIGHT
    return px, py
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- x, y, z = coordonnees monde de la commande .go x y z 646 .
-- dx , dy position de l'icon : decalage par rapport au lieu de TP
------------------------------------------------------------------------------------------------------------------------------------------------------------------
local data = {
    title = "Trefond",
    places = {  
        { zone = "Temple de la Terre", name = "Temple de la Terre", x = 973, y = 515, z = -47, dx = -5, dy = -30, icon = "ville_neutre" },
        { zone = "Temple de la Terre", name = "Cœur-de-Pierre", x = 1023, y = 644, z = 158, icon = "instance" },
        { zone = "Temple de la Terre", name = "Le Tréfonds (centre)", x = 841, y = 487, z = -60,dx = -8, dy = 5, icon = "ville_neutre" },
        { zone = "Centre et est", name = "Terrasse du Crépuscule", x = 184, y = 828, z = 56,dx = -8, dy = -5, icon = "ville_neutre" },
        { zone = "Centre et est", name = "Surplomb du Crépuscule", x = 9, y = -174, z = 206, icon = "ville_neutre" },
        { zone = "Ouest", name = "Champ brisé", x = 126, y = 1502, z = 222, icon = "ville_neutre" },
         { zone = "StoneHearth", name = "Porte de Lorthuna",  x = 1419.68, y = 42, z = -87, icon = "ville_neutre" },
        { zone = "Ouest", name = "Front ravagé", x = 653, y = 1828, z = 339, icon = "ville_neutre" },         
        { zone = "Ouest", name = "Gouffre de Rochepointe", x = 1259, y = 1645, z = 177, icon = "ville_neutre" },
        { zone = "Nord", name = "Flèches frissonnantes", x = 1979, y = 516, z = 38, icon = "ville_neutre" },
        { zone = "Centre et est", name = "Étendues cramoisies", x = 1005, y = -862, z = 286, icon = "ville_neutre" },
        { zone = "Centre et est", name = "Marécage Argenté supérieur", x = 573, y = -516, z = 159, icon = "ville_neutre" },
        { zone = "Centre et est", name = "Précipice du Crépuscule", x = 1665, y = -73, z = 37, icon = "ville_neutre" },
        { zone = "TherazanesThrone", name = "Trône de Therazane", x = 2352, y = 190, z = 182,dx = 1,dy = 15, icon = "ville_neutre" },



     },
}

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

-- Demande au client le nom reel du dossier de carte (WorldMapArea 748 = Deepholm)
local function resolveMapFolder()
    local base = "Deepholm"
    if SetMapByID and GetMapInfo then
        if pcall(SetMapByID, DEEPHOLM_WMA_ID) then
            local name = GetMapInfo()
            if name and name ~= "" then base = name end
        end
        if SetMapToCurrentZone then SetMapToCurrentZone() end
    end
    return base
end

-- Tuiles de base : grille 4 x 3 de 256 px, recadree a 1002 x 668, mise a l'echelle
local function addMapTiles(page, folder)
    local baseTexture = "Interface\\WorldMap\\" .. folder .. "\\" .. folder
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

-- Overlays : meme algorithme que WorldMapFrame (tuiles de 256 px), toutes dessinees = carte revelee
local function addOverlays(page, folder)
    for _, o in ipairs(OVERLAYS) do
        local path = o.name
        if not string.find(path, "\\", 1, true) then
            path = "Interface\\WorldMap\\" .. folder .. "\\" .. path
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
    local page = CreateFrame("Frame", "ETP_trefondPage", ETP_Frame)
    page:SetSize(MAP_WIDTH, MAP_HEIGHT)
    page:SetPoint("TOPLEFT", ETP_Frame, "TOPLEFT", 0, -TOP_OFFSET)
    if page.SetClipsChildren then page:SetClipsChildren(true) end
    page:Hide()

    local folder = resolveMapFolder()
    addMapTiles(page, folder)
    addOverlays(page, folder)

    local title = page:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", page, "TOPLEFT", 8, -5)
    title:SetText(data.title)

    local perZone = {}
    for _, place in ipairs(data.places) do
        perZone[place.zone] = (perZone[place.zone] or 0) + 1
        if perZone[place.zone] <= 4 then
            		local px, py = worldToMap(place.x, place.y)
				px = px + (place.dx or 0)
				py = py + (place.dy or 0)
            local command = string.format(".go %s %s %s %d", place.x, place.y, place.z, MAP_ID)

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

    -- Onglet Trefond, ancre juste apres Norfendre (tab 4)
    local tab = CreateFrame("Button", "ETP_FrameTab" .. TAB_INDEX, ETP_Frame, "CharacterFrameTabButtonTemplate")
    tab:SetID(TAB_INDEX)
    tab:SetText("Trefond")
    tab:SetPoint("LEFT", ETP_FrameTab4, "RIGHT", -16, 0)
    tab:SetScript("OnClick", function()
        hideOtherPages()
        page:Show()
        PanelTemplates_SetTab(ETP_Frame, TAB_INDEX)
    end)

    -- Decale Pandarie (tab 5) apres Trefond ; Draenor (tab 6) suit deja Pandarie
    if ETP_FrameTab5 then
        ETP_FrameTab5:SetPoint("LEFT", tab, "RIGHT", -16, 0)
    end

    PanelTemplates_SetNumTabs(ETP_Frame, ETP_FrameTab6 and 7 or 5)

    -- Cache la page Trefond quand un autre onglet est selectionne
    hooksecurefunc("PanelTemplates_SetTab", function(frame, id)
        if frame == ETP_Frame and id ~= TAB_INDEX then
            page:Hide()
        end
    end)
end)
