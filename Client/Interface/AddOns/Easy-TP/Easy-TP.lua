--############################################################################################
--	Titre       : Easy-Addon pour Easy-Mangos
--	Fichier     : Easy-Addon.lua
--	Version     : 3.3.x
--	Auteur      : Merwein
--############################################################################################

-- Raccourci slash
SLASH_ETP1 = "/easy"
SlashCmdList["ETP"] = function()
	ETP_Frame_OnShow();
end

-- On show 
function ETP_Frame_OnShow()
	if (ETP_Frame:IsShown() ) then
		ETP_Frame:Hide();
	else
		ETP_Frame:Show();
	end
end

-- Fermeture automatique de la fenetre apres une teleportation (mettre false pour la garder ouverte)
ETP_CLOSE_AFTER_TELEPORT = true

-- Commandes qui deplacent le joueur : .go ..., .tele ..., .recall
local function ETP_IsTeleportCommand(texte)
	if type(texte) ~= "string" then return false end
	local t = string.lower(texte)
	return string.find(t, "^%s*%.go%s") ~= nil
		or string.find(t, "^%s*%.tele%s") ~= nil
		or string.find(t, ".recall", 1, true) ~= nil
end

-- Lancement des commandes GM en Tchat
function ETP_GMChat(ETP_Texte)
	local editBox = DEFAULT_CHAT_FRAME.editBox;
	DEFAULT_CHAT_FRAME.editBox:SetText(ETP_Texte);
	ChatEdit_SendText(editBox, false);
	if ETP_CLOSE_AFTER_TELEPORT and ETP_Frame and ETP_IsTeleportCommand(ETP_Texte) then
		ETP_Frame:Hide();
	end
end

--				Fonction Tooltips
-- texte : contenu du tooltip ; owner : frame survolee (GetMouseFocus par defaut)
function ETP_Tooltip(texte, owner)
    owner = owner or GetMouseFocus();
    if not owner then return end
    GameTooltip:SetOwner(owner, "ANCHOR_TOPRIGHT");
    GameTooltip:SetText(texte, 1, 1, 1, 1, true);
    GameTooltip:Show();
end

-- Fonctions speciales
ETP_RECALL = "/g .recall";

-- Selection automatique de l'onglet correspondant a la zone du joueur.
-- Ordre des onglets : 1 Royaumes de l'Est, 2 Kalimdor, 3 Outreterre, 4 Norfendre,
-- 5 Pandarie, 6 Draenor, 7 Trefond, 8 Vashj'ir, 9 Maelstrom.
-- L'ancienne frame d'un onglet (onglet_re / onglet_ka) est remplacee par la nouvelle page quand elle existe.
ETP_DEBUG = false  -- mettre true pour afficher dans le chat le continent et la zone detectes

local ETP_TAB_PAGES = {
    [1] = { "ETP_azerothPage", "onglet_re" },
    [2] = { "ETP_kalimdorPage", "onglet_ka" },
    [3] = { "onglet_ot" },
    [4] = { "onglet_nf" },
    [5] = { "ETP_pandariaPage" },
    [6] = { "ETP_draenorPage" },
    [7] = { "ETP_trefondPage" },
    [8] = { "ETP_vashjirPage" },
    [9] = { "ETP_maelstromPage" },
}

-- Index de continent renvoye par GetCurrentMapContinent() sur un client 6.x :
-- 1 Kalimdor, 2 Royaumes de l'Est, 3 Outreterre, 4 Norfendre, 5 Maelstrom, 6 Pandarie, 7 Draenor.
-- (Attention : 1 et 2 sont inverses par rapport a l'ordre des onglets d'Easy-TP.)
local ETP_CONTINENT_TAB = { [1] = 2, [2] = 1, [3] = 3, [4] = 4, [6] = 5, [7] = 6 }

local ETP_lastTab = 4
if hooksecurefunc then
    hooksecurefunc("PanelTemplates_SetTab", function(frame, id)
        if frame == ETP_Frame and id then ETP_lastTab = id end
    end)
end

local function ETP_LowerZone(s)
    if not s then return "" end
    return string.lower(s)
end

local function ETP_ZoneHasAny(zone, names)
    for _, name in ipairs(names) do
        if string.find(zone, name, 1, true) then return true end
    end
    return false
end

local function ETP_SelectTab(tab)
    if not tab or not ETP_TAB_PAGES[tab] then return end
    if PanelTemplates_SetTab then PanelTemplates_SetTab(ETP_Frame, tab) end

    -- masque toutes les pages, puis affiche celle de l'onglet (la nouvelle page prime sur l'ancienne frame)
    for _, names in pairs(ETP_TAB_PAGES) do
        for _, name in ipairs(names) do
            local page = _G[name]
            if page then page:Hide() end
        end
    end
    for _, name in ipairs(ETP_TAB_PAGES[tab]) do
        local page = _G[name]
        if page then page:Show(); return end
    end
end

function ETP_SelectPlayerContinent()
    if SetMapToCurrentZone then SetMapToCurrentZone() end

    local continent = GetCurrentMapContinent and GetCurrentMapContinent() or 0
    local zone = ETP_LowerZone(GetRealZoneText and GetRealZoneText() or "")
    local zone2 = ETP_LowerZone(GetZoneText and GetZoneText() or "")
    local subzone = ETP_LowerZone(GetSubZoneText and GetSubZoneText() or "")
    local allZones = zone .. " " .. zone2 .. " " .. subzone

    if ETP_DEBUG then
        print("|cffFFFF00Easy-TP|r continent=" .. tostring(continent) .. " zone=" .. zone .. " / " .. zone2 .. " / " .. subzone)
    end

    local isDeepholm = ETP_ZoneHasAny(allZones, {"tréfonds", "trefonds", "deepholm"})
    -- Vashj'ir peut etre renvoye par le client comme une zone des Royaumes de l'Est.
    -- Ajouter les noms localises courants, notamment "Forêt de varech" en français.
-- Detection de Vashj'ir uniquement depuis la zone principale
local vashjirZones = zone .. " " .. zone2

-- Exception ciblee pour Vashj'ir uniquement
local vashjirZones = zone .. " " .. zone2

-- Detection specifique de Vashj'ir
local isVashjir = ETP_ZoneHasAny(zone .. " " .. zone2, {
    "vashj",
    "varech",
    "kelp'thar",
    "kelpthar",
    "étendues chatoyantes",
    "etendues chatoyantes",
    "étendues scintillantes",
    "etendues scintillantes",
    "shimmering expanse",
    "crête nagegouffre",
    "crete nagegouffre",
    "abyssal depths",
    "profondeurs abyssales",
    "chambre du clair-obscur"
})

    -- 1) Cartes particulieres decoupees dans un continent.
    -- Le nom de la zone prime sur le continent : Vashj'ir peut retourner continent = 2.
    if isVashjir then ETP_SelectTab(8); return end
    if isDeepholm then ETP_SelectTab(7); return end

    -- 2) Continent donne par l'API de la carte
    if continent == 5 then ETP_SelectTab(9); return end   -- Maelstrom, Kezan, iles Perdues
    local tab = ETP_CONTINENT_TAB[continent]
    if tab then ETP_SelectTab(tab); return end

    -- 3) Continent inconnu (donjon, scenario, champ de bataille...) : reconnaissance par le nom de la zone
    if ETP_ZoneHasAny(allZones, {"draenor", "tanaan", "givrefeu", "frostfire", "gorgrond", "talador", "arak", "ombrelune", "shadowmoon valley"}) then
        ETP_SelectTab(6); return
    end
    if ETP_ZoneHasAny(allZones, {"forêt de jade", "foret de jade", "jade forest", "quatre vents", "four winds", "krasarang", "kun-lai", "kun lai", "tanglong", "townlong", "angoisse", "dread wastes", "éternel printemps", "eternel printemps", "eternal blossoms", "temps figé", "temps fige", "timeless isle", "escalier dérobé", "escalier derobe", "veiled stair"}) then
        ETP_SelectTab(5); return
    end
    if ETP_ZoneHasAny(allZones, {"maelstrom", "maëlstrom", "kezan", "îles perdues", "iles perdues", "lost isles"}) then
        ETP_SelectTab(9); return
    end

    -- 4) Rien de reconnu : on garde le dernier onglet utilise
    ETP_SelectTab(ETP_lastTab)
end

-- Agrandissement et positionnement du cadre principal uniquement.
-- Aucun zoom, molette ou deplacement individuel des cartes n'est applique.
local ETP_FrameLayout = CreateFrame("Frame")
ETP_FrameLayout:RegisterEvent("PLAYER_LOGIN")
ETP_FrameLayout:SetScript("OnEvent", function()
    if not ETP_Frame then return end
    ETP_Frame:SetScale(1.25)
    local uiHeight = UIParent:GetHeight() or 768
    local visibleHeight = (ETP_Frame:GetHeight() or 550) * 1.25
    local topSpace = math.max(0, (uiHeight - visibleHeight) / 2)
    ETP_Frame:ClearAllPoints()
    ETP_Frame:SetPoint("CENTER", UIParent, "CENTER", 0, topSpace / 2)
    -- ETP_SelectPlayerContinent() est appelee par le OnShow de ETP_Frame dans Easy-TP.xml
end)
