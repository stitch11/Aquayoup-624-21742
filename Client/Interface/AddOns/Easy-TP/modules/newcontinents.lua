-- Easy-TP : Pandarie et Draenor
-- Destinations issues de db_worldsafelocs_21742.sql.
-- Projection des icones calculee avec les limites continentales de db_worldmaparea_21742.sql.
-- Les modules des quatre continents d'origine ne sont pas modifies.
local pages = {}
local tabButtons = {}
-- La carte WoW d'origine fait 1002 x 668 px (grille 4 x 3 de tuiles de 256 px, recadree).
-- Elle est affichee a l'echelle des cartes d'origine d'Easy-TP (tuiles de 200 px) : ~783 x 522 px,
-- ce qui tient dans le cadre (fond visible : 794 x 574 px).
local SRC_W, SRC_H = 1002, 668
local TILE_SRC = 256
local MAP_COLS, MAP_ROWS = 4, 3
local SCALE = 200 / TILE_SRC                    -- 0.78125
local MAP_WIDTH = SRC_W * SCALE                 -- ~783
local MAP_HEIGHT = SRC_H * SCALE                -- ~522
local TOP_OFFSET = 0
-- Les coordonnees x / y des destinations sont exprimees dans cette meme grille (tuiles de 200 px)
local COORD_SCALE = 1

local destinations = {
    pandaria = {
        title = "Pandarie",
        texture = "Interface\\WorldMap\\Pandaria\\Pandaria",
        places = {
        { zone = "Forêt de Jade", name = "Village de Rosée-de-Miel (départ Horde)", command = ".go 3062.59 -639.76 233 870", x = 465.4, y = 180.9, icon = "ville_horde" },
        { zone = "Forêt de Jade", name = "Temple du Serpent de Jade", command = ".go 1030 -2259 155 870", x = 520, y = 265, icon = "instance" },
        { zone = "Vallée des Quatre vents", name = "Village Micolline", command = ".go -82 585 165 870", x = 405.5, y = 349.5, icon = "ville_neutre" },
        { zone = "Vallée des Quatre vents", name = "Village de Chasse-Pierre", command = ".go -373.32 1999.26 125 870", x = 334.2, y = 352.0, icon = "ville_neutre" },
        { zone = "Krasarang", name = "Guet de Zhu", command = ".go -391 -759 121 870", x = 479.5, y = 360.5, icon = "ville_neutre" },
        { zone = "Krasarang", name = "Temple de la Grue rouge", command = ".go -1515 1152 16 870", x = 369.4, y = 425.6, icon = "ville_neutre" },
        { zone = "Sommet de Kun-Lai", name = "Village de Binan", command = ".go 1847 367 482 870", x = 414.1, y = 248.2, icon = "ville_neutre" },
        { zone = "Sommet de Kun-Lai", name = "Monastère des Pandashan", command = ".go 3615.10 2544.14 771 870", x = 306.8, y = 152.2, icon = "instance" },
        { zone = "Terres de l’Angoisse", name = "Terres de l’Angoisse - Zan'vess", command = ".go -1250 4139 61 870", x = 225.8, y = 410.3, icon = "ville_neutre" },
        { zone = "Terres de l’Angoisse", name = "Terres de l’Angoisse - Pierres murmurantes", command = ".go -1564 4796 84 870", x = 195.0, y = 427.2, icon = "ville_neutre" },
        { zone = "Steppes de Tanglong", name = "Campement des Osuls", command = ".go 2764 3170.42 449 870",  x = 275.0, y = 191.0, icon = "ville_neutre" },
        { zone = "Steppes de Tanglong", name = "Temple de Niuzao - L'arbre creux", command = ".go 1361.21 5018.35 112.91 870", x = 196.6, y = 271.0, icon = "instance" },
        { zone = "Val de l’Éternel printemps", name = "Sanctuaire de l’Alliance : Les Sept-Etoiles", command = ".go 913.13 276.37 514.02 870", x = 415.4, y = 298.3, icon = "ville_alliance" },
        { zone = "Val de l’Éternel printemps", name = "Sanctuaire de la Horde : Les Deux-Lunes" , command = ".go 1549.78 951.10 481 870", x = 389, y = 266, icon = "ville_horde" },
         { zone = "Val de l’Éternel printemps", name = "Palais Mogu'shan" , command = ".go 1197.51 651.06 349.40 870", x = 401, y = 280, icon = "instance" },
        { zone = "Sommet de Kun-Lai", name = "L'escalier doré Nord", command = ".go 1801.06 1362.92 470 870", x = 367.0, y = 245, icon = "ville_neutre" },
        { zone = "Val de l’Éternel printemps", name = "L'escalier doré Sud", command = ".go 1669.66 1362.88 455 870", x = 363.0, y = 261, icon = "ville_neutre" },
        { zone = "Île du Temps figé", name = "Accostage Tushui", command = ".go -891.55 -4642.54 5.5 870", x = 676, y = 385.0, icon = "ville_alliance" },
        { zone = "Île du Temps figé", name = "Accostage Huojin", command = ".go -370 -4621 2 870", x = 678.0, y = 358.0, icon = "ville_horde" },
       { zone = "Forêt de Jade", name = "Village de Pao'don (départ Alliance)", command = ".go  -296.12 -1756.25 63 870", x = 521.2, y = 361.5, icon = "ville_alliance" },
       { zone = "Forêt de Jade", name = "Village de Fleur-de-l'Aurore", command = ".go 1475.11 -1802.01 240 870", x = 513.2, y = 240, icon = "ville_neutre" },
       { zone = "L'Escalier Dérobé", name = "Taverne dans les Brumes", command = ".go 754.24 -210.22 399 870", x = 447, y = 302, icon = "ville_neutre" },
       { zone = "Vallée des Quatre vents", name = "Ferme de Pang", command = ".go 533.61 -659.30 257 870", x = 466, y = 312, icon = "ville_neutre" },
       { zone = "Vallée des Quatre vents", name = "Les champs Soyeux", command = ".go -422.71 230.59 169 870", x = 423, y = 368, icon = "ville_neutre" },
       { zone = "Vallée des Quatre vents", name = "Brasserie Brume-D'Orage", command = ".go -593.57 1129.105 140 870", x = 370, y = 361, icon = "ville_neutre" },
       { zone = "Vallée des Quatre vents", name = "Safari de Nesingwary", command = ".go -1048.29 2033.07 151 870", x = 333, y = 385, icon = "ville_neutre" },
       { zone = "Etendues sauvages de Krasarang", name = "Halte de la domination", command = ".go -2029.77 2449.26 9", x = 312, y = 448, icon = "ville_horde" },
       { zone = "Etendues sauvages de Krasarang", name = "Territoire du Lion", command = ".go -1185.98 -1120.1 9 870", x = 498, y = 394, icon = "ville_alliance" },
       { zone = "Terres de l'Angoisse", name = "Coeur de la peur", command = ".go 177.07 4004.36 242 870", x = 240, y = 340, icon = "instance" },
       { zone = "Terres de l'Angoisse", name = "Klaxx'vess", command = ".go 212.40 3332.22 213.93 870", x = 269, y = 327, icon = "ville_neutre" },
       { zone = "Val de l’Éternel printemps", name = "Porte du Soleil couchant" , command = ".go 958.82 2172.40 298 870", x = 323, y = 288, icon = "ville_neutre" },
	  { zone = "Steppes de Tanglong", name = "Temple de Niuzao" , command = ".go 2035.48 4548.29 135 870", x = 200, y = 233, icon = "ville_neutre" },
	  { zone = "Steppes de Tanglong", name = "Dao Shan'ze" , command = ".go 3915.84 5473.75 174 870", x = 156, y = 135, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Pic de la Sérénité" , command = ".go 3818.08 1794.03 952 870", x = 370, y = 138, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Tombe des Secrets" , command = ".go 3596.80 1494.63 822 870", x = 358, y = 155, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Village de Monofu" , command = ".go 3074.58 1211.30 655 870", x = 378, y = 171, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Temple du Tigre blanc" , command = ".go 3602.56 559.01 617 870", x = 413, y = 158, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Province de Zouchin" , command = ".go 4232.63 889.28 130 870", x = 396, y = 115, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "L'ile du Jugement" , command = ".go 5010.92 206.61 67 870", x = 430, y = 86, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Ile des Géants" , command = ".go 5751.23 1223 8 870", x = 384, y = 36, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Village de Binan" , command = ".go 1810.64 347.95 480 870", x = 411, y = 244, icon = "ville_neutre" },
	  { zone = "Sommet de Kun-Lai", name = "Repos du vent de l'Ouest" , command = ".go 2114.20 1444 489 870", x = 372, y = 234, icon = "ville_alliance" },

 
       { zone = "Forêt de Jade", name = "Ile Front-du-vent", command = ".go  2180.11 -3124.30 42 870", x = 590, y = 210, icon = "ville_neutre" },

         
        },
    },
    draenor = {
        title = "Draenor",
        texture = "Interface\\WorldMap\\Draenor\\Draenor",
        places = {
        
        { zone = "Jungle de Tanaan", name = "Porte des ténèbres (map générale)", command = ".go 4065.46 -2420.41 96 1116", x = 498, y = 225, icon = "ville_neutre" },
        { zone = "Jungle de Tanaan", name = "Porte des ténèbres (map Scénario Alliance/Horde)", command = ".go 4065.46 -2420.41 96 1265  ", x = 498, y = 240, icon = "ville_neutre" },
        { zone = "A'shran", name = "Bastion des Boucliers-des-Tempetes", command = ".go 4003 -4094 59 1116", x = 580, y = 248, icon = "ville_alliance" },
        { zone = "A'shran", name = "Tour de Pluie-de-Graise", command = ".go 4845.91 -4219 36 1116", x = 567, y = 212, icon = "ville_horde" },
        { zone = "A'shran", name = "Village de Vol'mar", command = ".go 4237.27 -1456.33 79 1116", x = 475, y = 230, icon = "ville_horde" },
        { zone = "A'shran", name = "Village Guet du Lion", command = ".go 3910.62 -1325.30 90 1116", x = 472, y = 267, icon = "ville_alliance" },
        { zone = "A'shran", name = "Citadelle des Flammes infernales", command = ".go 4112.25 -806.56 10 1116", x = 433, y = 250, icon = "ville_neutre" },
        { zone = "A'shran", name = "Trone de Kil'jaeden", command = ".go 5169.34 -1205.36 364 1116", x = 467, y = 205, icon = "ville_neutre" },
        { zone = "A'shran", name = "Port de Fort-de-Fer", command = ".go 4419.89 -400.48 30 1116", x = 439, y = 232, icon = "ville_neutre" },
        { zone = "A'shran", name = "Temple de Sha'naar", command = ".go 3564.24 209.33 141 1116", x = 408, y = 270, icon = "ville_neutre" },
         { zone = "A'shran", name = "Ruines de Kra'nak", command = ".go 4618.42 469 234 1116", x = 404, y = 222, icon = "ville_neutre" },
         { zone = "A'shran", name = "Front de fer", command = ".go 3882.40 774.67 149 1116", x = 392, y = 258, icon = "ville_neutre" },
         { zone = "Talador", name = "Fort Wrynn", command = ".go 3578 1642.23 172 1116", x = 363, y = 268, icon = "ville_alliance" },
         { zone = "Talador", name = "Tuurem", command = ".go 2928.45 2206.93 112 1116", x = 342, y = 288, icon = "ville_neutre" },
         { zone = "Talador", name = "Fierté de Vol'jin", command = ".go 3252.50 1590.49 164 1116", x = 372, y = 286, icon = "ville_horde" },
         { zone = "Talador", name = "Aruuna", command = ".go 2764.55 1291 191 1116", x = 378, y = 302, icon = "ville_alliance" },
         { zone = "Talador", name = "Auchindoun", command = ".go 1471.51 3113.59 96 1116", x = 308, y = 337, icon = "instance" },
         { zone = "Talador", name = "Shattrath", command = ".go 3032.17 2852 69 1116", x = 312, y = 289, icon = "ville_neutre" },
         { zone = "Nagrand", name = "Wor'var", command = ".go 3242.3 4594.2 147 1116", x = 264, y = 283, icon = "ville_horde" },
         { zone = "Nagrand", name = "Trone des éléments", command = ".go 4136.78 5255 63 1116", x = 240, y = 244, icon = "ville_neutre" },
         { zone = "Nagrand", name = "Poste de garde de Mok'gol", command = ".go 3678.3 6761.73 12 1116", x = 188, y = 257, icon = "ville_neutre" },
         { zone = "Nagrand", name = "Port Poind-de-Fer", command = ".go 2095.49 7091.37 5 1116", x = 182, y = 315, icon = "ville_neutre" },
         { zone = "Nagrand", name = "Poste Telaari", command = ".go 2568.66 5813.44 103 1116", x = 234, y = 303, icon = "ville_alliance" },
         { zone = "Nagrand", name = "Portes de Grommashar", command = ".go 2343.24 5040 214 1116 ", x = 252, y = 314, icon = "ville_neutre" },
         { zone = "Nagrand", name = "Cognefort", command = ".go 3472 7414.5 31 1116 ", x = 157, y = 270, icon = "instance" },
         { zone = "Flèched'Arak", name = "Tombe-Hache", command = ".go -412.5 2247.56 25 1116 ", x = 345, y = 407, icon = "ville_horde" },
         { zone = "Flèched'Arak", name = "Fief de l'amiral Taylor", command = ".go -634.25 2324.17 32 1116 ", x = 351, y = 444, icon = "ville_neutre" },
         { zone = "Flèched'Arak", name = "Port-Austral", command = ".go -1121 2325.74 2 1116 ", x = 363, y = 458, icon = "ville_alliance" },
         { zone = "Flèched'Arak", name = "Poste de Sifflepince", command = ".go -2250.80 1205.37 5 1116", x = 382, y = 480, icon = "ville_horde" },
         { zone = "Flèched'Arak", name = "Boulonnerie de Sifflepince", command = ".go -1521.13 904.94 4 1116", x = 391, y = 450, icon = "ville_neutre" },
         { zone = "Flèched'Arak", name = "Repos de Lithic", command = ".go -37.40 1123.18 80 1116", x = 385, y = 400, icon = "ville_neutre" },
         { zone = "Flèched'Arak", name = "Skettis", command = ".go 904.45 1515.24 318 1116", x = 380, y = 368, icon = "ville_neutre" },
         { zone = "Vallée d'Ombrelune", name = "Village de Gul'var", command = ".go 1397.2 895.82 119 1116", x = 388, y = 340, icon = "ville_neutre" },
         { zone = "Vallée d'Ombrelune", name = "Forteresse de l'Angoisse", command = ".go 904.98 -12.31 51 1116", x = 426, y = 365, icon = "ville_neutre" },
         { zone = "Vallée d'Ombrelune", name = "Shaz'gul", command = ".go -4.21 -328 61 1116", x = 437, y = 400, icon = "ville_neutre" },
         { zone = "Vallée d'Ombrelune", name = "Perchoir de Sombreflux ", command = ".go -1636.82 -1798.76 10 1116", x = 485, y = 445, icon = "ville_neutre" },
         { zone = "Vallée d'Ombrelune", name = "Temple de Karabor", command = ".go 580.128 -2387 98 1116", x = 500, y = 370, icon = "ville_alliance" },
         { zone = "Vallée d'Ombrelune", name = "Autel de Sha'tar", command = ".go 1489.71 -1882.9 70 1116", x = 485, y = 332, icon = "ville_alliance" },
         { zone = "Vallée d'Ombrelune", name = "Cime de l'Exilé", command = ".go 1515.90 -857.62 46 1116", x = 447, y = 326, icon = "ville_alliance" },
         { zone = "Vallée d'Ombrelune", name = "Accostage du Brunant", command = ".go 2401.43 539.63 7 1116", x = 400, y = 315, icon = "ville_alliance" },
         { zone = "Vallée d'Ombrelune", name = "Chutelune (Fief A2)", command = ".go 1630.67 101.72 70 1116", x = 415, y = 332, icon = "ville_alliance" },
        { zone = "Vallée d'Ombrelune", name = "Les Terres sacrées d’Ombrelune", command = ".go 766.85 129.62 9.5 1116", x = 422, y = 378, icon = "instance" },

         { zone = "Gorgrond", name = "Sources de l'Aube-Eternelle", command = ".go 5151.73 1577.45 77 1116", x = 366, y = 215, icon = "ville_neutre" },
         { zone = "Gorgrond", name = "Ruines du Premier bastion", command = ".go 5170.33 1064.37 95 1116", x = 387, y = 208, icon = "ville_neutre" },
         { zone = "Gorgrond", name = "L'Enchevetrement", command = ".go 5673.23 407 99 1116", x = 409, y = 192, icon = "ville_neutre" },
         { zone = "Gorgrond", name = "Guet des betes", command = ".go 5772.58 1311.4 108 1116", x = 372, y = 190, icon = "ville_horde" },
         { zone = "Gorgrond", name = "La Haute-Route", command = ".go 6318 739.31 116 1116", x = 393, y = 173, icon = "ville_alliance" },
         { zone = "Gorgrond", name = "Séjour de la Flore éternelle", command = ".go 7111.16 193.15 146 1116", x = 420, y = 144, icon = "instance" },
         { zone = "Gorgrond", name = "Corne-Brisée", command = ".go 8326 90.68 83 1116", x = 426, y = 100, icon = "ville_neutre" },
         { zone = "Gorgrond", name = "Le quai de Fer", command = ".go 8856 1377.56 98 1116", x = 369, y = 80, icon = "instance" },
         { zone = "Gorgrond", name = "Passe de Gorgrond", command = ".go 5325.10 2124.93 171", x = 348, y = 200, icon = "ville_neutre" },
         { zone = "Crete de Givrefeu", name = "Atelier de siège de Fer", command = ".go 5836.54 2294.25 157 1116", x = 342, y = 177, icon = "ville_neutre" },
         { zone = "Crete de Givrefeu", name = "Séjour du Loup", command = ".go 5872.44 2981.73 186 1116", x = 316, y = 190, icon = "ville_horde" },
         { zone = "Crete de Givrefeu", name = "Grom'gar", command = ".go 5614.56 3771.65 115 1116", x = 295, y = 195, icon = "ville_neutre" },
         { zone = "Crete de Givrefeu", name = "Colline de Triste-Givre", command = ".go 6288.24 3428.45 147 1116", x = 303, y = 170, icon = "ville_horde" },
         { zone = "Crete de Givrefeu", name = "Trépas-du-Colosse", command = ".go 7181.68 3874.99 94 1116", x = 289, y = 140, icon = "ville_neutre" },
         { zone = "Crete de Givrefeu", name = "Falaises Fureur-de-Pierre", command = ".go 7245.33 4551.20 172 1116 ", x = 265, y = 126, icon = "ville_neutre" },
         { zone = "Crete de Givrefeu", name = "Charnier de la Balafre-de-Glace", command = ".go 7809.42 5873.73 75 1116 ", x = 215, y = 115, icon = "ville_neutre" },
         { zone = "Crete de Givrefeu", name = "Citadelle de Flèchelame", command = ".go 6737.75 6002.15 252 1116   ", x = 210, y = 155, icon = "ville_horde" },
         { zone = "Crete de Givrefeu", name = "Wor'gol", command = ".go 5936.89 6165.84 67 1116", x = 208, y = 187, icon = "ville_horde" },
         { zone = "Crete de Givrefeu", name = "Avant-poste Croc-de-Pierre", command = ".go 6141.49 5116.43 133 1116", x = 244, y = 180, icon = "ville_horde" },
         { zone = "Crete de Givrefeu", name = "La combe Sauvage", command = ".go 6876.35 4588.30 195 1116  ", x = 258, y = 152, icon = "ville_neutre" },
         { zone = "Crete de Givrefeu", name = "Mur-de-Givre (Fief H2)", command = ".go 5866.85 4474.99 119 1116 ", x = 262, y = 190, icon = "ville_horde" },


         },
    },
}

local function hideAllPages()
    if onglet_re then onglet_re:Hide() end
    if onglet_ka then onglet_ka:Hide() end
    if onglet_ot then onglet_ot:Hide() end
    if onglet_nf then onglet_nf:Hide() end
    if pages.pandaria then pages.pandaria:Hide() end
    if pages.draenor then pages.draenor:Hide() end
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

local function addMapTiles(page, baseTexture)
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

local function makePage(key, tabIndex, tabText, anchorTo)
    local data = destinations[key]
    local page = CreateFrame("Frame", "ETP_" .. key .. "Page", ETP_Frame)
    page:SetSize(MAP_WIDTH, MAP_HEIGHT)
    page:SetPoint("TOPLEFT", ETP_Frame, "TOPLEFT", 0, -TOP_OFFSET)
    page:Hide()
    addMapTiles(page, data.texture)

    local title = page:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", page, "TOPLEFT", 8, -5)
    title:SetText(data.title)

    for _, place in ipairs(data.places) do
        local button = CreateFrame("Button", nil, page)
        local iconSize = 16
        button:SetSize(iconSize, iconSize)
        button:SetPoint("TOPLEFT", page, "TOPLEFT", place.x * COORD_SCALE - iconSize / 2, -(place.y * COORD_SCALE - iconSize / 2))
        button:SetNormalTexture("Interface\\AddOns\\Easy-TP\\images\\" .. place.icon)
        button:SetPushedTexture("Interface\\AddOns\\Easy-TP\\images\\pushed")
        button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")
        button:SetFrameLevel(page:GetFrameLevel() + 5)
        button:SetScript("OnClick", function() sendTeleport(place.command) end)
        button:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(place.name, 1, 1, 1)
            GameTooltip:AddLine(place.zone, 0.8, 0.8, 0.8, true)
            GameTooltip:AddLine("Cliquer pour se téléporter", 0.2, 1, 0.2, true)
            GameTooltip:Show()
        end)
        button:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end

    local tab = CreateFrame("Button", "ETP_FrameTab" .. tabIndex, ETP_Frame, "CharacterFrameTabButtonTemplate")
    tab:SetID(tabIndex)
    tab:SetText(tabText)
    tab:SetPoint("LEFT", anchorTo, "RIGHT", -16, 0)
    tab:SetScript("OnClick", function()
        hideAllPages()
        page:Show()
        PanelTemplates_SetTab(ETP_Frame, tabIndex)
    end)
    tabButtons[tabIndex] = tab
    pages[key] = page
end

local init = CreateFrame("Frame")
init:RegisterEvent("PLAYER_LOGIN")
init:SetScript("OnEvent", function()
    if not ETP_Frame or not ETP_FrameTab4 then return end
    makePage("pandaria", 5, "Pandarie", ETP_FrameTab4)
    makePage("draenor", 6, "Draenor", tabButtons[5])
    PanelTemplates_SetNumTabs(ETP_Frame, 6)

    -- Cache Pandarie / Draenor quand un autre onglet est sélectionné
    local pageTab = { pandaria = 5, draenor = 6 }
    hooksecurefunc("PanelTemplates_SetTab", function(frame, id)
        if frame ~= ETP_Frame then return end
        for key, tabId in pairs(pageTab) do
            if pages[key] and tabId ~= id then pages[key]:Hide() end
        end
    end)
end)