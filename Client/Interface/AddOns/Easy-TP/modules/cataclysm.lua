-- Easy-TP : destinations Cataclysm -> Warlords of Draenor sur Royaumes de l'Est et Kalimdor
-- Module separe : Easy-TP/modules/cataclysm.lua
-- A charger apres royaumesest.lua et kalimdor.lua (les constantes ETP_... y sont definies).
-- Les commandes viennent des constantes de royaumesest.lua / kalimdor.lua : une seule source.
-- Limites des cartes : db_worldmaparea_21742 (m_ID 14 = Azeroth, m_ID 13 = Kalimdor).
-- Les cartes de onglet_re / onglet_ka font 800 x 600 px (4 x 3 tuiles de 200 px) depuis le coin haut-gauche.

local MAP_WIDTH, MAP_HEIGHT = 800, 600
local ICON_SIZE = 11
local MAX_PER_ZONE = 4

local continents = {
    {
        frame = "onglet_re",
        bounds = { left = 18171, right = -22569, top = 11176, bottom = -15973 },   -- Azeroth
        places = {
            { zone = "Ruines de Gilnéas", name = "Quartier général avancé", const = "ETP_GILNEAS_QG", icon = "ville_neutre" },
            { zone = "Ruines de Gilnéas", name = "Pierrebraise", const = "ETP_GILNEAS_PIERREBRAISE", icon = "ville_neutre" },

            { zone = "Hautes-terres du Crépuscule", name = "Grim Batol", const = "ETP_HTC_GRIMBATOL", icon = "instance" },
            { zone = "Hautes-terres du Crépuscule", name = "Citadelle du Crépuscule", const = "ETP_HTC_CITADELLE", icon = "instance" },
            { zone = "Hautes-terres du Crépuscule", name = "Redoute Vermillon", const = "ETP_HTC_VERMILLON", icon = "ville_neutre" },
            { zone = "Hautes-terres du Crépuscule", name = "Port Gueule-de-dragon", const = "ETP_HTC_GUEULEDRAGON", icon = "ville_neutre" },

            { zone = "Terres foudroyées", name = "Porte des Ténèbres (Draenor)", const = "ETP_TF_PORTEWOD", icon = "ville_neutre" },
            { zone = "Terres foudroyées", name = "Camp d’invasion (Alliance)", const = "ETP_TF_INVASION_ALLIANCE", icon = "ville_alliance" },
            { zone = "Terres foudroyées", name = "Camp d’invasion (Horde)", const = "ETP_TF_INVASION_HORDE", icon = "ville_horde" },
            { zone = "Terres foudroyées", name = "Confins Rouges", const = "ETP_TF_CONFINSROUGES", icon = "ville_neutre" },

            { zone = "Gorge des Vents brûlants", name = "Escarbilles", const = "ETP_GVB_ESCARBILLES", icon = "ville_neutre" },
            { zone = "Gorge des Vents brûlants", name = "Mer de Braises", const = "ETP_GVB_MERBRAISES", icon = "ville_neutre" },
            { zone = "Gorge des Vents brûlants", name = "Près de Rochenoire", const = "ETP_GVB_PRESROCHENOIRE", icon = "ville_neutre" },

            { zone = "Steppes ardentes", name = "Est-centre", const = "ETP_SA_ESTCENTRE", icon = "ville_neutre" },

            { zone = "Terres ingrates", name = "Quai", const = "ETP_TI_QUAI", icon = "ville_neutre" },
            { zone = "Terres ingrates", name = "Falaise", const = "ETP_TI_FALAISE", icon = "ville_neutre" },
            { zone = "Terres ingrates", name = "Mer Interdite", const = "ETP_TI_MERINTERDITE", icon = "ville_neutre" },

            { zone = "Marais des Chagrins", name = "Bassin des Larmes", const = "ETP_MC_BASSINLARMES", icon = "ville_neutre" },
            { zone = "Maleterres de l’Ouest", name = "Zone d’Argent", const = "ETP_MO_ZONEARGENT", icon = "ville_neutre" },
        },
    },
    {
        frame = "onglet_ka",
        bounds = { left = 17066, right = -19733, top = 12799, bottom = -11733 },   -- Kalimdor
        places = {
            { zone = "Mont Hyjal", name = "Aessina", const = "ETP_HYJAL_AESSINA", icon = "ville_neutre" },
            { zone = "Mont Hyjal", name = "Aviana", const = "ETP_HYJAL_AVIANA", icon = "ville_neutre" },
            { zone = "Mont Hyjal", name = "Cratère", const = "ETP_HYJAL_CRATERE", icon = "ville_neutre" },
            { zone = "Mont Hyjal", name = "Cercle d’Ascendance", const = "ETP_HYJAL_ASCENDANCE", icon = "ville_neutre" },

            { zone = "Uldum", name = "Cime du Vortex", const = "ETP_ULDUM_VORTEX", icon = "instance" },
            { zone = "Uldum", name = "Cité perdue des Tol’vir", const = "ETP_ULDUM_TOLVIR", icon = "instance" },
            { zone = "Uldum", name = "Salles des Origines", const = "ETP_ULDUM_ORIGINES", icon = "instance" },
            { zone = "Uldum", name = "Trône des quatre vents", const = "ETP_ULDUM_QUATREVENTS", icon = "instance" },

            { zone = "Tarides du Sud", name = "Camp Taurajo", const = "ETP_TS_TAURAJO", icon = "ville_neutre" },
            { zone = "Tarides du Sud", name = "Fort-Triomphe", const = "ETP_TS_FORTTRIOMPHE", icon = "ville_neutre" },
            { zone = "Tarides du Sud", name = "Halte de Pierre-feu", const = "ETP_TS_PIERREFEU", icon = "ville_neutre" },
            { zone = "Tarides du Sud", name = "Kraal de Tranchebauge", const = "ETP_TS_KRAAL", icon = "ville_neutre" },

            { zone = "Tarides du Nord", name = "Cavernes des Lamentations", const = "ETP_TN_LAMENTATIONS", icon = "ville_neutre" },

            { zone = "Mille pointes", name = "Haut-Perchoir", const = "ETP_MP_HAUTPERCHOIR", icon = "ville_neutre" },
            { zone = "Mille pointes", name = "Base des Marteaux du crépuscule", const = "ETP_MP_MARTEAUX", icon = "ville_neutre" },
            { zone = "Mille pointes", name = "Cime de Noir-Nuage", const = "ETP_MP_NOIRNUAGE", icon = "ville_neutre" },
            { zone = "Mille pointes", name = "Redoute des mers du Sud", const = "ETP_MP_MERSSUD", icon = "ville_neutre" },

            { zone = "Azshara", name = "Porte d’Azshara", const = "ETP_AZS_PORTE", icon = "ville_neutre" },
            { zone = "Azshara", name = "Valormok", const = "ETP_AZS_VALORMOK", icon = "ville_horde" },
            { zone = "Azshara", name = "Palais des plaisirs de Gallywix", const = "ETP_AZS_GALLYWIX", icon = "ville_neutre" },
            { zone = "Azshara", name = "Cime des Arcanes", const = "ETP_AZS_ARCANES", icon = "ville_neutre" },

            { zone = "Durotar", name = "Îles de l’Écho", const = "ETP_DUROTAR_ECHO", icon = "ville_horde" },
            { zone = "Sombrivage", name = "Rocher de Gary", const = "ETP_SOMBRIVAGE_GARY", icon = "ville_neutre" },
            { zone = "Gangrebois", name = "Val Grêlé", const = "ETP_GANGREBOIS_GRELE", icon = "ville_neutre" },
            { zone = "Gangrebois", name = "Village de Gangrepatte", const = "ETP_GANGREBOIS_GANGREPATTE", icon = "ville_neutre" },
            { zone = "Berceau-de-l’Hiver", name = "Crête supérieure de la gorge", const = "ETP_HIVER_CRETE", icon = "ville_neutre" },
            { zone = "Orneval", name = "Grève de Zoram", const = "ETP_ORNEVAL_ZORAM", icon = "ville_neutre" },
            { zone = "Féralas", name = "Camp Ataya (Horde)", const = "ETP_FERALAS_ATAYA", icon = "ville_horde" },
            { zone = "Féralas", name = "Repos du Rêveur (Alliance)", const = "ETP_FERALAS_REVEUR", icon = "ville_alliance" },
            { zone = "Marécage d’Âprefange", name = "Tourbière du Ver", const = "ETP_APREFANGE_VER", icon = "ville_neutre" },
            { zone = "Serres-Rocheuses", name = "Surplomb du val Calciné", const = "ETP_SERRES_CALCINE", icon = "ville_neutre" },
            { zone = "Tanaris", name = "Pointe sud", const = "ETP_TANARIS_POINTESUD", icon = "ville_neutre" },
        },
    },
}

-- Extrait x et y de ".go x y z map"
local function parseGo(command)
    if type(command) ~= "string" then return nil end
    local x, y = string.match(command, "%.go%s+(-?[%d%.]+)%s+(-?[%d%.]+)")
    if not x then return nil end
    return tonumber(x), tonumber(y)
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

local function addIcons(continent)
    local page = _G[continent.frame]
    if not page then return end
    local b = continent.bounds
    local perZone = {}

    for _, place in ipairs(continent.places) do
        local command = _G[place.const]
        local wx, wy = parseGo(command)
        perZone[place.zone] = (perZone[place.zone] or 0) + 1

        if wx and perZone[place.zone] <= MAX_PER_ZONE then
            -- axe horizontal = Y monde (Y positif a gauche), axe vertical = X monde (X positif en haut)
            local px = (b.left - wy) / (b.left - b.right) * MAP_WIDTH
            local py = (b.top - wx) / (b.top - b.bottom) * MAP_HEIGHT

            local button = CreateFrame("Button", nil, page)
            button:SetSize(ICON_SIZE, ICON_SIZE)
            button:SetPoint("TOPLEFT", page, "TOPLEFT", px - ICON_SIZE / 2, -(py - ICON_SIZE / 2))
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
end

local init = CreateFrame("Frame")
init:RegisterEvent("PLAYER_LOGIN")
init:SetScript("OnEvent", function()
    for _, continent in ipairs(continents) do
        addIcons(continent)
    end
end)
