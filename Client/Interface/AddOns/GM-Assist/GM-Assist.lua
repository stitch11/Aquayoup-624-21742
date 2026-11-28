local W, TITLE_H, ROW = 190, 22, 26

local function Cmd(c) SendChatMessage(c, "SAY") end

-- Masque dans le chat les reponses systeme des commandes lues par l'addon (affichees dans ses fenetres)
local muteUntil = 0
local function Mute(sec) muteUntil = math.max(muteUntil, GetTime() + sec) end
ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", function() return GetTime() < muteUntil end)

-- Localisation (frFR, enUS, deDE, esES)
local TR = {
frFR = { phaseTip="0 ou 152 à 195", size="Taille", phase="Phase", copyId="Copier ID", copyGuid="Copier GUID", noTarget="Aucune cible.", noId="Pas d'ID pour ce type de cible (%s).", noMob="Aucun mob sélectionné.", static="Statique", name="Nom", equip="Equipement", orig="Original", life="Vie", lifeFmt="base %s / max %s / actuelle %s", noTF="non reçu (ligne Type Flags absente de .npc info)", spawnFmt="Full %s / Restant %s", no="non", auraType="Type d'aura", noReply="Aucune réponse.", lvlQ="Combien de niveaux ?", notifyQ="Message à notifier :", speed="Speed", hp="Hp", honor="Ho", gold="Or", notify="Notify", mount="Monte", prof="Métier", rep="Réput", sun="Soleil", rain="Pluie", snow="Neige", storm="Tempête", resetAll="Reset tout", level="Niveau", repTitle="Réputation", tipEK="Pour Royaumes de l'est, en Kalimdor et dans le Tréfonds", tipNorth="Pour Norfendre", tipPand="Pour Pandarie", tipDra="Pour Draenor", movies="Films (Movie.dbc)", cineHint="Le joueur doit parfois être au bon endroit :", startAll="Lancer Tout", stopAll="Arrêter tout", reset="Reset", empty="Aucune donnée : générez le fichier GM-Assist-Events.lua (requête SQL sur game_event).", noEv="%d ligne(s), aucun event reconnu", evDone="Event : terminé.", evSend="Event : envoi en cours...", evQ="Event : %d commande(s) à envoyer.", active="Actif", inactive="Inactif", occ="Occurrence : %s   Durée : %s", manual="Pas de planning (start_time = 0) : lancement manuel", ended="Terminé (end_time dépassé)", endedS="Terminé", startsIn="Commence dans %s", endsIn="Fini dans %s", since="Commence depuis %s", d="j", h="h", m="min",
  profs={"Alchimie","Archéologie","Calligraphie","Couture","Cuisine","Dépeçage","Enchantement","Forge","Herboristerie","Ingénierie","Joaillerie","Minage","Pêche","Secourisme","Travail du cuir"},
  lv={"Apprenti","Compagnon","Expert","Artisan","Maître","Grand maître","Illustre grand maître","Maître zen","Maître de Draenor"} },
enUS = { phaseTip="0 or 152 to 195", size="Size", phase="Phase", copyId="Copy ID", copyGuid="Copy GUID", noTarget="No target.", noId="No ID for this target type (%s).", noMob="No mob selected.", static="Static", name="Name", equip="Equipment", orig="Original", life="Health", lifeFmt="base %s / max %s / current %s", noTF="not received (Type Flags line missing from .npc info)", spawnFmt="Full %s / Remaining %s", no="no", auraType="Aura type", noReply="No response.", lvlQ="How many levels?", notifyQ="Message to announce:", speed="Speed", hp="Hp", honor="Ho", gold="Gold", notify="Notify", mount="Mount", prof="Profession", rep="Rep", sun="Sun", rain="Rain", snow="Snow", storm="Storm", resetAll="Reset all", level="Level", repTitle="Reputation", tipEK="For Eastern Kingdoms, Kalimdor and Deepholm", tipNorth="For Northrend", tipPand="For Pandaria", tipDra="For Draenor", movies="Movies (Movie.dbc)", cineHint="The player must sometimes be in the right place:", startAll="Start all", stopAll="Stop all", reset="Reset", empty="No data: generate the GM-Assist-Events.lua file (SQL query on game_event).", noEv="%d line(s), no event recognized", evDone="Event: done.", evSend="Event: sending...", evQ="Event: %d command(s) to send.", active="Active", inactive="Inactive", occ="Occurrence: %s   Duration: %s", manual="No schedule (start_time = 0): manual start", ended="Ended (end_time passed)", endedS="Ended", startsIn="Starts in %s", endsIn="Ends in %s", since="Started %s ago", d="d", h="h", m="min",
  profs={"Alchemy","Archaeology","Inscription","Tailoring","Cooking","Skinning","Enchanting","Blacksmithing","Herbalism","Engineering","Jewelcrafting","Mining","Fishing","First Aid","Leatherworking"},
  lv={"Apprentice","Journeyman","Expert","Artisan","Master","Grand Master","Illustrious Grand Master","Zen Master","Draenor Master"} },
deDE = { phaseTip="0 oder 152 bis 195", size="Größe", phase="Phase", copyId="ID kopieren", copyGuid="GUID kopieren", noTarget="Kein Ziel.", noId="Keine ID für diesen Zieltyp (%s).", noMob="Kein Mob ausgewählt.", static="Statisch", name="Name", equip="Ausrüstung", orig="Original", life="Leben", lifeFmt="Basis %s / max %s / aktuell %s", noTF="nicht erhalten (Zeile Type Flags fehlt in .npc info)", spawnFmt="Voll %s / Verbleibend %s", no="nein", auraType="Aurentyp", noReply="Keine Antwort.", lvlQ="Wie viele Stufen?", notifyQ="Zu meldende Nachricht:", speed="Tempo", hp="Hp", honor="Eh", gold="Gold", notify="Notify", mount="Reittier", prof="Beruf", rep="Ruf", sun="Sonne", rain="Regen", snow="Schnee", storm="Sturm", resetAll="Alles zurücksetzen", level="Stufe", repTitle="Ruf", tipEK="Für Östliche Königreiche, Kalimdor und Tiefenheim", tipNorth="Für Nordend", tipPand="Für Pandaria", tipDra="Für Draenor", movies="Filme (Movie.dbc)", cineHint="Der Spieler muss manchmal am richtigen Ort sein:", startAll="Alle starten", stopAll="Alle stoppen", reset="Reset", empty="Keine Daten: Datei GM-Assist-Events.lua erzeugen (SQL-Abfrage auf game_event).", noEv="%d Zeile(n), kein Event erkannt", evDone="Event: beendet.", evSend="Event: Senden läuft...", evQ="Event: %d Befehl(e) zu senden.", active="Aktiv", inactive="Inaktiv", occ="Intervall: %s   Dauer: %s", manual="Kein Zeitplan (start_time = 0): manueller Start", ended="Beendet (end_time überschritten)", endedS="Beendet", startsIn="Beginnt in %s", endsIn="Endet in %s", since="Begann vor %s", d="T", h="Std", m="Min",
  profs={"Alchimie","Archäologie","Inschriftenkunde","Schneiderei","Kochkunst","Kürschnerei","Verzauberkunst","Schmiedekunst","Kräuterkunde","Ingenieurskunst","Juwelenschleifen","Bergbau","Angeln","Erste Hilfe","Lederverarbeitung"},
  lv={"Lehrling","Geselle","Experte","Fachmann","Meister","Großmeister","Illustrer Großmeister","Zen-Meister","Meister von Draenor"} },
esES = { phaseTip="0 o 152 a 195", size="Tamaño", phase="Fase", copyId="Copiar ID", copyGuid="Copiar GUID", noTarget="Sin objetivo.", noId="No hay ID para este tipo de objetivo (%s).", noMob="Ningún mob seleccionado.", static="Estático", name="Nombre", equip="Equipo", orig="Original", life="Vida", lifeFmt="base %s / máx %s / actual %s", noTF="no recibido (falta la línea Type Flags en .npc info)", spawnFmt="Total %s / Restante %s", no="no", auraType="Tipo de aura", noReply="Sin respuesta.", lvlQ="¿Cuántos niveles?", notifyQ="Mensaje a notificar:", speed="Veloc.", hp="Hp", honor="Ho", gold="Oro", notify="Notify", mount="Montura", prof="Profesión", rep="Rep", sun="Sol", rain="Lluvia", snow="Nieve", storm="Tormenta", resetAll="Reiniciar todo", level="Nivel", repTitle="Reputación", tipEK="Para Reinos del Este, Kalimdor e Infralar", tipNorth="Para Rasganorte", tipPand="Para Pandaria", tipDra="Para Draenor", movies="Películas (Movie.dbc)", cineHint="El jugador a veces debe estar en el lugar correcto:", startAll="Iniciar todo", stopAll="Detener todo", reset="Reset", empty="Sin datos: genera el archivo GM-Assist-Events.lua (consulta SQL en game_event).", noEv="%d línea(s), ningún evento reconocido", evDone="Evento: terminado.", evSend="Evento: envío en curso...", evQ="Evento: %d comando(s) por enviar.", active="Activo", inactive="Inactivo", occ="Repetición: %s   Duración: %s", manual="Sin planificación (start_time = 0): inicio manual", ended="Finalizado (end_time superado)", endedS="Finalizado", startsIn="Empieza en %s", endsIn="Termina en %s", since="Empezó hace %s", d="d", h="h", m="min",
  profs={"Alquimia","Arqueología","Inscripción","Sastrería","Cocina","Desuello","Encantamiento","Herrería","Botánica","Ingeniería","Joyería","Minería","Pesca","Primeros auxilios","Peletería"},
  lv={"Aprendiz","Oficial","Experto","Artesano","Maestro","Gran maestro","Gran maestro ilustre","Maestro zen","Maestro de Draenor"} },
}
TR.esMX = TR.esES
-- Langue : recopier ici la valeur de ForceClientLangue (worldserver.conf), ex. "frFR".
-- nil = langue du client (le conf n'est pas lisible depuis un addon)
local FORCE_LANG = nil
local LANG = FORCE_LANG or GetLocale()
LANG = ({ fr = "frFR", en = "enUS", de = "deDE", es = "esES" })[LANG] or LANG
local S = TR[LANG] or TR.enUS
-- Lignes {cle, fr, en, de, es} -> {cle, texte dans la langue choisie}
local LI = ({ frFR = 2, enUS = 3, deDE = 4, esES = 5, esMX = 5 })[LANG] or 3
local function Loc(rows)
    local o = {}
    for i, r in ipairs(rows) do o[i] = { r[1], r[LI] } end
    return o
end

local BRIGHT = 0.35 -- éclaircissement des fonds colorés (0 à 1)
local GREENBG = {0, 0.35, 0} -- fond vert des boutons (texte vert aussi, gere dans Btn/SetOn)
local DEFAULT_BG = {0.5, 0.55, 0.1} -- vert olive : fond des boutons sans couleur (Move, Die...) et du titre

-- Fond de titre avec le même rendu que les boutons
local function TintTitle(frame, c)
    local t = frame:CreateTexture(nil, "BACKGROUND")
    t:SetAllPoints()
    t:SetTexture(0.55, 0.55, 0.55, 1)
    t:SetVertexColor(c[1], c[2], c[3])
    local ov = frame:CreateTexture(nil, "BORDER")
    ov:SetAllPoints()
    ov:SetTexture(c[1], c[2], c[3], 1)
    ov:SetBlendMode("ADD")
    ov:SetAlpha(BRIGHT)
end

-- Fenetre principale
local f = CreateFrame("Frame", "GMAssistFrame", UIParent)
f:SetSize(W, TITLE_H + 488)
f:SetPoint("CENTER")
f:SetMovable(true)
f:SetClampedToScreen(true)
f:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8X8",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 16, edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})
f:SetBackdropColor(0.04, 0.04, 0.06, 0.97)

-- Titre (deplace la fenetre)
local title = CreateFrame("Frame", nil, f)
title:SetPoint("TOPLEFT", f, "TOPLEFT", 4, -4)
title:SetPoint("TOPRIGHT", f, "TOPRIGHT", -4, -4)
title:SetHeight(TITLE_H)
title:EnableMouse(true)
title:RegisterForDrag("LeftButton")
title:SetScript("OnDragStart", function() f:StartMoving() end)
title:SetScript("OnDragStop", function() f:StopMovingOrSizing() end)
TintTitle(title, DEFAULT_BG)
local tt = title:CreateFontString(nil, "OVERLAY", "GameFontNormal")
tt:SetPoint("CENTER", title, "CENTER", -8, 0)
tt:SetText("|cffffff00GM-Assist|r")

-- Contenu
local content = CreateFrame("Frame", nil, f)
content:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, 0)
content:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -4, 4)

-- Bouton replier/deplier
local fold = CreateFrame("Button", nil, title, "UIPanelButtonTemplate")
fold:SetSize(20, 18)
fold:SetPoint("RIGHT", title, "RIGHT", -2, 0)
fold:SetText("-")
local folded = false
fold:SetScript("OnClick", function()
    folded = not folded
        local l, t = f:GetLeft(), f:GetTop()
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", l, t)
    if folded then
        content:Hide()
        f:SetHeight(TITLE_H + 8)
        fold:SetText("+")
    else
        content:Show()
        f:SetHeight(TITLE_H + 488)
        fold:SetText("-")
    end
end)

-- Creation de bouton : colonne 0 = pleine largeur, 1/2 = demi-largeur
local row = 0
local curBg = nil
local function Tint(b, c)
    local ov = b:CreateTexture(nil, "ARTWORK", nil, 1)
    ov:SetPoint("TOPLEFT", b, "TOPLEFT", 3, -3)
    ov:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -3, 3)
    ov:SetTexture(c[1], c[2], c[3], 1)
    ov:SetBlendMode("ADD")
    ov:SetAlpha(BRIGHT)
    local found = false
    for _, k in ipairs({"Left", "Middle", "Right"}) do
        local t = b[k]
        if t then
            found = true
            t:SetDesaturated(true)
            t:SetVertexColor(c[1], c[2], c[3])
        end
    end
    if not found then
        local nt = b:GetNormalTexture()
        if nt then
            nt:SetDesaturated(true)
            nt:SetVertexColor(c[1], c[2], c[3])
        end
    end
    b.Retint = function(_, c2)
        ov:SetTexture(c2[1], c2[2], c2[3], 1)
        for _, k in ipairs({"Left", "Middle", "Right"}) do
            if b[k] then b[k]:SetVertexColor(c2[1], c2[2], c2[3]) end
        end
        if not found then
            local n2 = b:GetNormalTexture()
            if n2 then n2:SetVertexColor(c2[1], c2[2], c2[3]) end
        end
    end
end
Tint(fold, DEFAULT_BG)
local function Btn(text, col, fn, rows)
    rows = rows or 1
    local b = CreateFrame("Button", nil, content, "UIPanelButtonTemplate")
    Tint(b, curBg or DEFAULT_BG)
    local y = -6 - row * ROW
    if col == 0 then
        b:SetSize(170, rows * ROW - 2)
        b:SetPoint("TOPLEFT", content, "TOPLEFT", 8, y)
    else
        b:SetSize(83, 24)
        b:SetPoint("TOPLEFT", content, "TOPLEFT", col == 1 and 8 or 95, y)
    end
    if curBg == GREENBG then text = "|cff00ff00"..text.."|r" end
    b:SetText(text)
    b:SetScript("OnClick", fn)
    if col == 0 or col == 2 then row = row + rows end
    return b
end

-- Champs numeriques (valeur courante + Entree pour appliquer)
local gmaFields = {}
local function RefreshFields()
    for _, f in ipairs(gmaFields) do
        if not f:HasFocus() then f:SetText(f.prefix..f.get()) end
    end
end
local function Field(prefix, col, get, apply, blank)
    local e = CreateFrame("EditBox", nil, content)
    e:SetAutoFocus(false)
    e:SetFontObject(GameFontHighlightSmall)
    e:SetTextColor(1, 1, 1)
    e:SetTextInsets(4, 2, 0, 0)
    e:SetSize(83, 22)
    e:SetPoint("TOPLEFT", content, "TOPLEFT", col == 1 and 8 or 95, -7 - row * ROW)
    local bg = e:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetTexture(0, 0, 0, 1)
    e.prefix, e.get, e.blank = prefix.." ", get, blank
    e:SetScript("OnEditFocusGained", function(self)
        self:SetText(self.blank and "" or tostring(self.get()))
        self:HighlightText()
    end)
    e:SetScript("OnEditFocusLost", function(self)
        self:HighlightText(0, 0)
        self:SetText(self.prefix..self.get())
    end)
    e:SetScript("OnEnterPressed", function(self)
        local n = tonumber(self:GetText():match("%-?[%d%.]+"))
        if n then
            apply(n)
            C_Timer.After(0.5, RefreshFields)
            C_Timer.After(1.5, RefreshFields)
        end
        self:ClearFocus()
    end)
    e:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    e:SetText(e.prefix..get())
    table.insert(gmaFields, e)
    if col == 0 or col == 2 then row = row + 1 end
    return e
end

local function CurSpeed()
    local _, run = GetUnitSpeed("player")
    return math.floor((run or 7) / 7 * 100 + 0.5) / 100
end
local function CurHonor() return select(2, GetCurrencyInfo(392)) or 0 end
local function CurGold() return math.floor(GetMoney() / 10000) end

-- Donnees cible
local function GetTargetData()
    local guid = UnitGUID("target")
    if not guid then
        print("|cffff0000"..S.noTarget.."|r")
        return nil
    end
    local unitType, _, _, _, _, id = strsplit("-", guid)
    return guid, unitType, tonumber(id)
end

-- Copie via zone de saisie du chat
local function ShowText(txt)
    ChatFrame_OpenChat(txt)
    C_Timer.After(0.1, function()
        local box = ChatEdit_GetActiveWindow()
        if box then
            box:SetFocus()
            box:HighlightText()
        end
    end)
end

-- Lecture du guid DB via .npc info
local waiting = nil
local waitingGob = nil
local ev = CreateFrame("Frame")
ev:RegisterEvent("CHAT_MSG_SYSTEM")
ev:SetScript("OnEvent", function(self, event, msg)
    if waitingGob then
        local gg = msg:match("GUID:%s*(%d+)")
        if gg then
            local cbg = waitingGob
            waitingGob = nil
            cbg(gg, msg:match("%sID:%s*(%d+)"))
        end
    end
    if not waiting then return end
    local g = msg:match("[Gg][Uu][Ii][Dd]:%s*(%d+)")
    if g then
        local cb = waiting
        waiting = nil
        cb(g)
    end
end)

-- Popup generique : demande un nombre, puis appelle data.fn(n)
StaticPopupDialogs["GMA_NUM"] = {
    text = "%s",
    button1 = OKAY,
    button2 = CANCEL,
    hasEditBox = 1,
    maxLetters = 9,
    editBoxWidth = 100,
    OnShow = function(self, data)
        self.editBox:SetText(tostring(data.def or 1))
        self.editBox:HighlightText()
        self.editBox:SetFocus()
    end,
    OnAccept = function(self, data)
        local n = tonumber(self.editBox:GetText())
        if n then data.fn(data.dec and n or math.floor(n)) end
    end,
    EditBoxOnEnterPressed = function(self)
        local p = self:GetParent()
        local n = tonumber(self:GetText())
        if n then p.data.fn(p.data.dec and n or math.floor(n)) end
        p:Hide()
    end,
    EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
    timeout = 0,
    whileDead = 1,
    hideOnEscape = 1,
    preferredIndex = 3,
}
local function AskNumber(label, def, fn, dec)
    StaticPopup_Show("GMA_NUM", label, nil, { def = def, fn = fn, dec = dec })
end

curBg = {0, 0.35, 0}
-- 1. Copier ID (vert)
local function Flash(b, ok) -- fond vert clair (ok) ou rouge pendant 1 s
    b:Retint(ok and {0.55, 0.95, 0.55} or {0.9, 0.1, 0.1})
    C_Timer.After(1, function() b:Retint({0, 0.35, 0}) end)
end
local cidBtn, cgBtn
cidBtn = Btn("|cff00ff00NPC ID|r", 1, function()
    local guid, unitType, id = GetTargetData()
    if not guid then Flash(cidBtn, false) return end
    if not id then
        print("|cffff0000"..S.noId:format(tostring(unitType)).."|r")
        Flash(cidBtn, false)
        return
    end
    ShowText(tostring(id))
    Flash(cidBtn, true)
end)

-- 2. Copier GUID (orange)
cgBtn = Btn("|cffff8000NPC Guid|r", 2, function()
    if not UnitGUID("target") then
        print("|cffff0000"..S.noTarget.."|r")
        Flash(cgBtn, false)
        return
    end
    local cb
    cb = function(g) ShowText(g); Flash(cgBtn, true) end
    waiting = cb
    C_Timer.After(3, function()
        if waiting == cb then waiting = nil; Flash(cgBtn, false) end
    end)
    Mute(1.3)
    Cmd(".npc info")
end)

-- Gob ID / Gob Guid (gameobject cible, via .gobject target)
local oidBtn, ogBtn
local function ObjCopy(btn, useId)
    local cb
    cb = function(g, id)
        local v = useId and id or g
        if v then ShowText(v); Flash(btn, true) else Flash(btn, false) end
    end
    waitingGob = cb
    C_Timer.After(3, function()
        if waitingGob == cb then waitingGob = nil; Flash(btn, false) end
    end)
    Mute(1.3)
    Cmd(".gobject target")
end
oidBtn = Btn("|cff00ff00Gob ID|r", 1, function() ObjCopy(oidBtn, true) end)
ogBtn = Btn("|cffff8000Gob Guid|r", 2, function() ObjCopy(ogBtn, false) end)

-- Infobulles des boutons de copie
local function Tip(b, txt)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(txt, 1, 1, 1)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
end
Tip(cidBtn, "Copier l'id du mob dans le chat pour un Copier/Coller")
Tip(cgBtn, "Copier le Guid du mob dans le chat pour un Copier/Coller")
Tip(oidBtn, "Copier l'id du GameObject dans le chat pour un Copier/Coller")
Tip(ogBtn, "Copier le Guid du GameObject dans le chat pour un Copier/Coller")

curBg = nil
-- 5. Die/Respawn
Btn("Die/Respawn", 0, function()
    if UnitExists("target") and not UnitIsPlayer("target") then
        if UnitIsDead("target") then
            Cmd(".respawn")
        else
            Cmd(".die")
        end
    else
        Cmd(".respawn all")
    end
end)

-- 5b. Move : deplace le mob cible a ma position
local function IsMobTarget()
    if UnitExists("target") and not UnitIsPlayer("target") then return true end
    print("|cffff0000"..S.noMob.."|r")
    return false
end

local ShowInfo, FmtAura -- definis plus bas (fenetre d'info)
Btn("Move", 1, function()
    if IsMobTarget() then Cmd(".npc move") end
end)
Btn("Aura", 2, function() ShowInfo("Aura", ".list aura", FmtAura) end)

-- Ouverture des fenetres : a droite si GM-Assist est a gauche de l'ecran, sinon a gauche
local wins = {}
-- Fenetre plus haute que la principale : alignee sur le bas, sinon sur le haut
local function PlaceWin(win)
    local cx = f:GetCenter()
    local v = (win:GetHeight() > f:GetHeight()) and "BOTTOM" or "TOP"
    win:ClearAllPoints()
    if cx and cx < UIParent:GetWidth() / 2 then
        win:SetPoint(v.."LEFT", f, v.."RIGHT", 0, 0)
    else
        win:SetPoint(v.."RIGHT", f, v.."LEFT", 0, 0)
    end
end
local function ToggleWin(win)
    if win:IsShown() then win:Hide() return end
    for _, w in ipairs(wins) do w:Hide() end
    PlaceWin(win)
    win:SetScript("OnSizeChanged", function(self) if self:IsShown() then PlaceWin(self) end end)
    win:Show()
end

-- 5c. Spawndist : fenetre de choix
local sf = CreateFrame("Frame", "GMAssistSpawnFrame", UIParent)
sf:SetSize(W, TITLE_H + 9 * ROW + 14)
sf:SetPoint("TOPLEFT", f, "TOPRIGHT", 0, 0)
sf:SetMovable(true)
sf:SetClampedToScreen(true)
sf:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8X8",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 16, edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})
sf:SetBackdropColor(0.04, 0.04, 0.06, 0.97)
sf:Hide()
table.insert(wins, sf)

local stitle = CreateFrame("Frame", nil, sf)
stitle:SetPoint("TOPLEFT", sf, "TOPLEFT", 4, -4)
stitle:SetPoint("TOPRIGHT", sf, "TOPRIGHT", -4, -4)
stitle:SetHeight(TITLE_H)
stitle:EnableMouse(true)
stitle:RegisterForDrag("LeftButton")
stitle:SetScript("OnDragStart", function() sf:StartMoving() end)
stitle:SetScript("OnDragStop", function() sf:StopMovingOrSizing() end)
local sbg = stitle:CreateTexture(nil, "BACKGROUND")
sbg:SetAllPoints()
sbg:SetTexture(0, 0.35, 0, 1)
local stt = stitle:CreateFontString(nil, "OVERLAY", "GameFontNormal")
stt:SetPoint("CENTER", stitle, "CENTER", 0, 0)
stt:SetText("|cffffff00Spawndist|r")
local sclose = CreateFrame("Button", nil, stitle, "UIPanelButtonTemplate")
sclose:SetSize(20, 18)
sclose:SetPoint("RIGHT", stitle, "RIGHT", -2, 0)
sclose:SetText("X")
sclose:SetScript("OnClick", function() sf:Hide() end)

local function SetSpawn(dist)
    if IsMobTarget() then
        if dist == 0 then
            Cmd(".npc set movetype stay")
            Cmd(".npc set spawndist 0")
        else
            Cmd(".npc set spawndist "..dist)
            Cmd(".npc set movetype random")
        end
    end
end

local choices = { 0, 5, 10, 15, 20, 25, 50, 100, 200 }
for i, d in ipairs(choices) do
    local b = CreateFrame("Button", nil, sf, "UIPanelButtonTemplate")
    Tint(b, DEFAULT_BG)
    b:SetSize(170, 24)
    b:SetPoint("TOPLEFT", sf, "TOPLEFT", 10, -TITLE_H - 10 - (i - 1) * ROW)
    b:SetText(d == 0 and S.static or ("spawndist "..d))
    b:SetScript("OnClick", function() SetSpawn(d) end)
end

Btn("Spawndist", 0, function() ToggleWin(sf) end)

-- 5d. Npc Info / Gob target : fenetre de resultat
local inf = CreateFrame("Frame", "GMAssistInfoFrame", UIParent)
inf:SetSize(380, 470)
inf:SetPoint("TOPLEFT", f, "TOPRIGHT", 0, 0)
inf:SetMovable(true)
inf:SetClampedToScreen(true)
inf:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8X8",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 16, edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})
inf:SetBackdropColor(0.04, 0.04, 0.06, 0.97)
inf:Hide()
table.insert(wins, inf)

local ititle = CreateFrame("Frame", nil, inf)
ititle:SetPoint("TOPLEFT", inf, "TOPLEFT", 4, -4)
ititle:SetPoint("TOPRIGHT", inf, "TOPRIGHT", -4, -4)
ititle:SetHeight(TITLE_H)
ititle:EnableMouse(true)
ititle:RegisterForDrag("LeftButton")
ititle:SetScript("OnDragStart", function() inf:StartMoving() end)
ititle:SetScript("OnDragStop", function() inf:StopMovingOrSizing() end)
local ibg = ititle:CreateTexture(nil, "BACKGROUND")
ibg:SetAllPoints()
ibg:SetTexture(0.5, 0.55, 0.1, 1)
local itt = ititle:CreateFontString(nil, "OVERLAY", "GameFontNormal")
itt:SetPoint("CENTER", ititle, "CENTER", 0, 0)
local iclose = CreateFrame("Button", nil, ititle, "UIPanelButtonTemplate")
iclose:SetSize(20, 18)
iclose:SetPoint("RIGHT", ititle, "RIGHT", -2, 0)
iclose:SetText("X")
iclose:SetScript("OnClick", function() inf:Hide() end)

local iscroll = CreateFrame("ScrollFrame", "GMAssistInfoScroll", inf, "UIPanelScrollFrameTemplate")
iscroll:SetPoint("TOPLEFT", inf, "TOPLEFT", 10, -TITLE_H - 10)
iscroll:SetPoint("BOTTOMRIGHT", inf, "BOTTOMRIGHT", -30, 10)
local iedit = CreateFrame("EditBox", nil, iscroll)
iedit:SetMultiLine(true)
iedit:SetFont((ChatFontNormal:GetFont()), 15)
iedit:SetWidth(335)
iedit:SetAutoFocus(false)
iedit:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
iscroll:SetScrollChild(iedit)

-- Capture des lignes systeme renvoyees par une commande
local AU = {}
do
    local abar = CreateFrame("Frame", nil, inf)
    abar:SetPoint("TOPLEFT", inf, "TOPLEFT", 8, -TITLE_H - 8)
    abar:SetPoint("TOPRIGHT", inf, "TOPRIGHT", -8, -TITLE_H - 8)
    abar:SetHeight(26)
    abar:Hide()
    AU.bar = abar
    local function Again() C_Timer.After(0.6, function() ShowInfo("Aura", ".list aura", FmtAura) end) end
    local ua = CreateFrame("Button", nil, abar, "UIPanelButtonTemplate")
    ua:SetSize(90, 24)
    ua:SetPoint("LEFT", abar, "LEFT", 2, 0)
    ua:SetText("unaura all")
    Tint(ua, DEFAULT_BG)
    ua:SetScript("OnClick", function()
        if UnitExists("target") then Cmd(".unaura all"); Again() else print("|cffff0000"..S.noTarget.."|r") end
    end)
    local ae = CreateFrame("EditBox", nil, abar)
    ae:SetAutoFocus(false)
    ae:SetFontObject(GameFontHighlightSmall)
    ae:SetTextColor(1, 1, 1)
    ae:SetTextInsets(4, 2, 0, 0)
    ae:SetSize(80, 22)
    local alab = abar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    alab:SetPoint("LEFT", ua, "RIGHT", 14, 0)
    alab:SetText("Add Aura : ")
    ae:SetPoint("LEFT", alab, "RIGHT", 0, 0)
    local aebg = ae:CreateTexture(nil, "BACKGROUND")
    aebg:SetAllPoints()
    aebg:SetTexture(0, 0, 0, 1)
    local aph = ae:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    aph:SetPoint("LEFT", ae, "LEFT", 4, 0)
    aph:SetText("")
    local an = abar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    an:SetPoint("LEFT", ae, "RIGHT", 8, 0)
    an:SetWidth(250)
    an:SetJustifyH("LEFT")
    an:SetWordWrap(false)
    ae:SetScript("OnTextChanged", function(s2)
        aph:SetShown(s2:GetText() == "" and not s2:HasFocus())
        local n = tonumber(s2:GetText())
        local nm = n and GetSpellInfo(n)
        an:SetText(nm and (YL..nm.."|r") or "")
    end)
    ae:SetScript("OnEditFocusGained", function() aph:Hide() end)
    ae:SetScript("OnEditFocusLost", function(s2) aph:SetShown(s2:GetText() == "") end)
    ae:SetScript("OnEscapePressed", function(s2) s2:ClearFocus() end)
    ae:SetScript("OnEnterPressed", function(s2)
        local n = tonumber(s2:GetText())
        if n and UnitExists("target") then
            if UnitExists("targettarget") then
                Cmd(".cast target "..math.floor(n).." triggered")
            else
                Cmd(".cast self "..math.floor(n).." triggered")
            end
            Again()
        elseif not UnitExists("target") then
            print("|cffff0000"..S.noTarget.."|r")
        end
        s2:ClearFocus()
    end)

    local alist = CreateFrame("Frame", nil, iscroll)
    alist:SetSize(300, 10)
    alist:Hide()
    AU.list = alist
    local alines = {}
    local FONT = (ChatFontNormal:GetFont())
    function AU.fill(txt)
        local i = 0
        for line in (txt.."\n"):gmatch("(.-)\n") do
            i = i + 1
            local r = alines[i]
            if not r then
                r = {}
                r.fs = alist:CreateFontString(nil, "OVERLAY")
                r.fs:SetFont(FONT, 15)
                r.fs:SetJustifyH("LEFT")
                r.b = CreateFrame("Button", nil, alist)
                r.b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                local bt = r.b:CreateFontString(nil, "OVERLAY")
                bt:SetFont(FONT, 15)
                bt:SetPoint("LEFT", r.b, "LEFT", 0, 0)
                bt:SetText("|cffff8000  <--- Retirer ce spell|r")
                r.b:SetSize(bt:GetStringWidth() + 4, 18)
                alines[i] = r
            end
            r.fs:ClearAllPoints()
            r.fs:SetPoint("TOPLEFT", alist, "TOPLEFT", 0, -(i - 1) * 18)
            r.fs:SetText(line)
            r.fs:Show()
            local id = line:match("^|cff00ff00ID : |cffffff00(%d+)|r$")
            if id then
                r.b:ClearAllPoints()
                r.b:SetPoint("TOPLEFT", alist, "TOPLEFT", r.fs:GetStringWidth() + 2, -(i - 1) * 18)
                r.b:SetScript("OnClick", function()
                    Cmd(".unaura "..id)
                    Again()
                end)
                r.b:Show()
            else
                r.b:Hide()
            end
        end
        for j = i + 1, #alines do alines[j].fs:Hide(); alines[j].b:Hide() end
        alist:SetSize(inf:GetWidth() - 45, i * 18 + 4)
    end
end
local capBuf = nil
local cap = CreateFrame("Frame")
cap:RegisterEvent("CHAT_MSG_SYSTEM")
cap:SetScript("OnEvent", function(_, _, msg)
    if capBuf then capBuf[#capBuf + 1] = msg end
end)
-- Mise en forme : noms en jaune, valeurs en blanc
local GR, YL = "|cff00ff00", "|cffffff00" -- noms en vert, valeurs en jaune
local function Row(L, label, value)
    if value and value ~= "" then
        L[#L + 1] = GR..label.." : "..YL..value.."|r"
    end
end
local function Clean(t)
    t = t:gsub("|H.-|h(.-)|h", "%1")
    t = t:gsub("|c%x%x%x%x%x%x%x%x", "")
    t = t:gsub("|r", "")
    return t
end
local function Names(str)
    local n = {}
    if str then
        for w in str:gmatch("(UNIT_[%w_]+)%s*%(0x%x+%)") do n[#n + 1] = w end
    end
    return #n > 0 and (" ("..table.concat(n, ", ")..")") or ""
end

local function Cap(str)
    str = str:lower()
    return str:sub(1, 1):upper()..str:sub(2)
end
-- Une ligne blanche " * Libelle" par bit actif (isPos : fl[1] = position du bit, sinon valeur)
local function FlagLines(L, v, tbl, isPos)
    v = tonumber(v) or 0
    for _, fl in ipairs(tbl) do
        local m = isPos and bit.lshift(1, fl[1]) or fl[1]
        if bit.band(v, m) ~= 0 then L[#L + 1] = "|cffffffff * "..Cap(fl[2]).."|r" end
    end
end
local UF1 = { -- {position du bit, libelle}
    {0, "Controle par le serveur"}, {1, "Non attaquable"}, {2, "pas de mouvement"},
    {3, "PVP attaquable"}, {4, "Renommer"}, {5, "Preparation"},
    {6, "Necessaire pour non triggered dans smart_scripts ?! (UNK_6)"}, {7, "Non attaquable 1"},
    {8, "Desactive interaction & aide combat JOUEUR"}, {9, "Desactive interaction & aide combat NPC"},
    {10, "LOOTING"}, {11, "PET en combat"}, {12, "PVP"}, {13, "Silencieux"},
    {14, "Ne peut pas nager (UNK_14)"}, {15, "Nager (UNK_15)"}, {16, "Pas d'attaque 2 (UNK_16)"},
    {17, "Pacifique"}, {18, "Etourdi ( pour defensif )"}, {19, "en combat"}, {20, "TAXI_FLIGHT"},
    {21, "Desarme"}, {22, "Confus"}, {23, "Fuite"},
    {24, "Control par Joueur (Yeux de la bete/vehicule)"}, {25, "Non selectionnable"},
    {26, "Depecable"}, {27, "Sur monture"}, {28, "Ne sagenouille pas pour loot (UNK_28)"},
    {29, "Feindre la mort (Visuel et PV)"}, {30, "Arme rangee"}, {31, "UNK_31"},
}
local TYPEF = { -- {position du bit, libelle}
    {0, "Apprivoisable"}, {1, "Fantome"}, {2, "Level non visible (BOSS)"},
    {3, "Parer : pas danim"}, {4, "Cacher info de faction"}, {5, "UNK6"}, {6, "Spell attackable"},
    {7, "DEAD_INTERACT"}, {8, "HERBALISM"}, {9, "MINING"}, {10, "Does not combatlog death"},
    {11, "Combat sur monture"}, {12, "Aide Joueur"}, {13, "Afficher barre des Pets"},
    {14, "TYPEFLAGS_MASK_UID"}, {15, "ENGINEERLOOT"}, {16, "EXOTIQUE"},
    {17, "USE_DEFAULT_COLLISION_BOX"}, {18, "Is siege weapon"},
    {19, "Projectiles peuvent entrer en collision PNJ"}, {20, "Cacher le nom"},
    {21, "Does not play mounted animations."}, {22, "TYPEFLAGS_IS_LINK_ALL"}, {23, "ECUYER"},
    {24, "DO_NOT_PLAY_UNIT_EVENT_SOUNDS"}, {25, "HAS_NO_SHADOW_BLOB"}, {26, "TREAT_AS_RAID_UNIT"},
    {27, "FORCE_GOSSIP"}, {28, "DO_NOT_SHEATHE"}, {29, "DO_NOT_TARGET_ON_INTERACTION"},
    {30, "DU_NOT_RENDER_OBJECT_NAME"}, {31, "QUEST_BOSS"},
}
local DYNF = { -- {position du bit, libelle}
    {0, "HIDE_MODEL"}, {1, "LOOTABLE"}, {2, "TRACK_UNIT"}, {3, "TAPPED (lua)"},
    {4, "TAPPED_BY_PLAYER (lua)"}, {5, "SPECIALINFO"}, {6, "Mort (barre de vie)"},
    {7, "REFER_A_FRIEND"}, {8, "UNIT_DYNFLAG_TAPPED_BY_ALL_THREAT_LIST (lua)"},
}

local FLEX = { -- {position du bit, libelle}
    {0, "INSTANCE_BIND"}, {1, "CIVIL"}, {2, "NO_PARRY"}, {3, "NO_PARRY_HASTEN"}, {4, "NO_BLOCK"},
    {5, "NO_CRUSH"}, {6, "NO_XP_AT_KILL"}, {7, "TRIGGER"}, {8, "NO_TAUNT"}, {9, "UNK1"},
    {10, "UNK2"}, {11, "UNK3"}, {12, "UNK4"}, {13, "UNK5"}, {14, "WORLDEVENT"}, {15, "GUARDE"},
}
local MECH = { -- {position du bit, libelle}
    {0, "CHARM"}, {1, "DISORIENTED"}, {2, "DISARM"}, {3, "DISTRAIT"}, {4, "PEUR"}, {5, "GRIP"},
    {6, "ROOT"}, {7, "PACIFY"}, {8, "SILENCE"}, {9, "SLEEP"}, {10, "PIEGE"}, {11, "ETOURDIR"},
    {12, "GEL"}, {13, "ASSOMMER"}, {14, "SAIGNEMENT"}, {15, "BANDAGE"}, {16, "POLYMORPHE"},
    {17, "BANNISSEMENT"}, {18, "BOUCLIER"}, {19, "ENCHAINER"}, {20, "MOUNT"}, {21, "INFECTE"},
    {22, "TURN"}, {23, "HORREUR"}, {24, "INVULNERABILITE"}, {25, "INTERROMPRE"}, {26, "HEBETER"},
    {27, "DECOUVERTE"}, {28, "IMUNITE BOUCLIER"}, {29, "ASSOME"}, {30, "ENRAGE"},
}

local NPCFLAGS = Loc({ -- {valeur, fr, en, de, es}
    {1, "Gossip", "Gossip", "Gossip", "Diálogo"}, {2, "Quête", "Quest giver", "Questgeber", "Dador de misiones"},
    {16, "Entraîneur", "Trainer", "Lehrer", "Instructor"},
    {32, "Entraîneur de classe", "Class trainer", "Klassenlehrer", "Instructor de clase"},
    {64, "Entraîneur de métier", "Profession trainer", "Berufslehrer", "Instructor de profesión"},
    {128, "Vendeur", "Vendor", "Händler", "Vendedor"},
    {256, "Vendeur d'armes", "Weapons vendor", "Waffenhändler", "Vendedor de armas"},
    {512, "Vendeur de nourriture", "Food vendor", "Speisenhändler", "Vendedor de comida"},
    {1024, "Vendeur de poisons", "Poison vendor", "Giftehändler", "Vendedor de venenos"},
    {2048, "Vendeur de composants", "Reagent vendor", "Reagenzienhändler", "Vendedor de componentes"},
    {4096, "Réparateur", "Repair", "Reparatur", "Reparador"},
    {8192, "Trajets aériens", "Flight master", "Flugmeister", "Maestro de vuelo"},
    {16384, "Gardien des âmes", "Spirit healer", "Geistheiler", "Sanador de almas"},
    {32768, "Guide spirituel", "Spirit guide", "Geistführer", "Guía espiritual"},
    {65536, "Nouveau foyer", "Innkeeper", "Gastwirt", "Tabernero"},
    {131072, "Banque", "Banker", "Bankier", "Banquero"},
    {262144, "Création de guilde", "Guild petitions", "Gildenpetition", "Petición de hermandad"},
    {524288, "Création de tabard", "Tabard designer", "Wappenrock-Designer", "Diseñador de tabardos"},
    {1048576, "Maître de guerre", "Battlemaster", "Schlachtmeister", "Maestro de batalla"},
    {2097152, "Hôtel des ventes", "Auctioneer", "Auktionator", "Subastador"},
    {4194304, "Écurie", "Stable master", "Stallmeister", "Maestro de establos"},
    {8388608, "Banque de guilde", "Guild banker", "Gildenbankier", "Banquero de hermandad"},
})

local UF2 = { -- {position du bit, libelle} : valeur = 2^position
    {0, "Feindre la mort"}, {1, "Masquer le modele"}, {2, "Ignorer la reputation"},
    {3, "COMPREHEND_LANG"}, {4, "MIRROR_IMAGE"}, {5, "Apparait instantanement si Invoque"},
    {6, "Forcer mouvement"}, {7, "DISARM_OFFHAND"}, {8, "DISABLE_PRED_STATS (raid ?!)"},
    {9, "0x00000200"}, {10, "disable ranged weapon display"}, {11, "REGENERATE_POWER"},
    {12, "Limiter l'interaction en raid"}, {13, "Empechez le spellclick"},
    {14, "Interaction avec lennemie autorise"}, {15, "Pas de rotation"}, {16, "0x00008000"},
    {17, "animation speciale a la mort"}, {18, "ALLOW_CHEAT_SPELLS"}, {19, "NO_ACTIONS"},
    {20, "ALL_DIMINISH"}, {21, "DUNGEON_BOSS"},
}

local function FmtNpc(t, name)
    t = Clean(t)
    local L = {}
    Row(L, S.name, name)
    L[#L + 1] = " "
    Row(L, "ID", t:match("Entry:%s*(%d+)"))
    Row(L, "Level", t:match("Level:%s*(%d+)"))
    Row(L, "Faction", t:match("Faction:%s*(%d+)"))
    local d, n = t:match("DisplayID:%s*(%d+)%s*%(Native:%s*(%d+)%)")
    if d then L[#L + 1] = GR.."DisplayID : "..YL..d.." ("..GR.."Natif : "..YL..n..")|r" end
    Row(L, "Guid", t:match("GUID:%s*(%d+)"))
    local e, o = t:match("EquipmentId:%s*(%d+)%s*%(Original:%s*(%d+)%)")
    if e then Row(L, S.equip, e.." ("..S.orig.." : "..o..")") end
    local nf = t:match("npcFlags:%s*(0x%x+)")
    if nf then
        L[#L + 1] = "|cffbfff00NpcFlags : "..YL..nf.."|r"
        FlagLines(L, nf, NPCFLAGS, false)
    end
    local hb, hm, hc = t:match("Health %(base%):%s*(%d+)%.?%s*%(max%):%s*(%d+)%.?%s*%(current%):%s*(%d+)")
    if hb then Row(L, S.life, S.lifeFmt:format(hb, hm, hc)) end
    Row(L, "InhabitType", t:match("InhabitType:%s*(%d+)"))
    local uf = t:match("Unit Flags:%s*(%d+)")
    if uf then
        Row(L, "Unit Flags", uf..Names(t:match("Unit Flags:(.-)Unit Flags 2:")))
        FlagLines(L, uf, UF1, true)
    end
    local uf2 = t:match("Unit Flags 2:%s*(%d+)")
    if uf2 then
        Row(L, "Unit Flags 2", uf2..Names(t:match("Unit Flags 2:(.-)Dynamic Flags:")))
        FlagLines(L, uf2, UF2, true)
    end
    local tf = t:match("[Tt]ype[ _]?[Ff]lags:%s*(%d+)")
    if tf then
        Row(L, "TypeFlags", tf)
        FlagLines(L, tf, TYPEF, true)
    else
        Row(L, "TypeFlags", S.noTF)
    end
    local df = t:match("Dynamic Flags:%s*(%d+)")
    Row(L, "Dynamic Flags", df)
    if df then FlagLines(L, df, DYNF, true) end
    local sf1, sf2 = t:match("SpawnTime:%s*Full:%s*(%S+)%s*Remaining:%s*(%S+)")
    if sf1 then Row(L, "SpawnTime", S.spawnFmt:format(sf1, sf2)) end
    Row(L, "Loot", t:match("Loot:%s*(%d+)"))
    Row(L, "Pickpocket", t:match("Pickpocket:%s*(%d+)"))
    Row(L, "Skinning", t:match("Skinning:%s*(%d+)"))
    Row(L, "InstanceID", t:match("InstanceID:%s*(%d+)"))
    Row(L, "PhaseID", t:match("PhaseID:%s*(%d+)"))
    Row(L, "PhaseGroup", t:match("PhaseGroup:%s*(%d+)"))
    Row(L, "Armor", t:match("Armor:%s*(%d+)"))
    local x, y, z = t:match("Position:%s*(%S+)%s+(%S+)%s+(%S+)")
    if x then Row(L, "Position", x..", "..y..", "..(z:gsub("%.$", ""))) end
    local ai, sn = t:match("AIName:%s*(.-)%s*%-%s*ScriptName:%s*(%S*)")
    if ai then
        Row(L, "AIName", ai ~= "" and ai or "-")
        Row(L, "ScriptName", (sn ~= "" and sn ~= "Flags") and sn or S.no)
    end
    local fe = t:match("Flags Extra:%s*(%d+)")
    Row(L, "Flags Extra", fe)
    if fe then FlagLines(L, fe, FLEX, true) end
    local mm = t:match("MechanicImmuneMask:%s*(%d+)")
    Row(L, "MechanicImmuneMask", mm)
    if mm then FlagLines(L, mm, MECH, true) end
    return table.concat(L, "\n")
end

local function FmtGob(t)
    t = Clean(t)
    local L = {}
    local name = t:match("%[(.-)%]")
    if not name then return "" end
    L[#L + 1] = GR.."Selected object: "..YL..name.."|r"
    L[#L + 1] = " "
    Row(L, "Guid", t:match("GUID:%s*(%d+)"))
    Row(L, "ID", t:match("%sID:%s*(%d+)"))
    local x, y, z, m = t:match("X:%s*(%S+)%s+Y:%s*(%S+)%s+Z:%s*(%S+)%s+MapId:%s*(%d+)")
    local o = t:match("Orientation:%s*(%S+)")
    if x then Row(L, "XYZ  Map O", x.."   "..y.."   "..z.."   "..m.."   "..(o or "?")) end
    Row(L, "Phase", t:match("PhaseId%s*(%d+)"))
    Row(L, "PhaseGroup", t:match("PhaseGroup%s*(%d+)"))
    return table.concat(L, "\n")
end

function FmtAura(t)
    t = Clean(t)
    local L = {}
    local function Blank()
        if #L > 0 and L[#L] ~= " " then L[#L + 1] = " " end
    end
    for line in t:gmatch("[^\n]+") do
        local n2, ty = line:match("^Target unit has (%d+) auras of type (%d+):")
        local n = line:match("^Target unit has (%d+) auras:")
        local id, nm, em, ch, st, sl, du, md = line:match("^id:%s*(%d+)%s*%[(.-)%]%s*effmask:%s*(%d+)%s*charges:%s*(%-?%d+)%s*stack:%s*(%d+)%s*slot:?%s*(%d+)%s*duration:%s*(%-?%d+)%s*maxduration:%s*(%-?%d+)")
        local eid, ef, am = line:match("^id:%s*(%d+)%s*eff:%s*(%d+)%s*amount:%s*(%-?%d+)")
        if ty then
            Blank()
            Row(L, S.auraType, ty.." ("..n2..")")
        elseif n then
            Row(L, "Target unit has", n.." auras")
            Blank()
        elseif id then
            Blank()
            Row(L, "ID", id)
            Row(L, S.name, nm)
            Row(L, "effmask", em)
            Row(L, "charges", ch)
            Row(L, "stack", st)
            Row(L, "slot", sl)
            local dn, mn = tonumber(du), tonumber(md)
            Row(L, "duration", du..(dn and dn > 0 and (" ("..math.floor(dn / 1000).." s)") or ""))
            Row(L, "maxduration", md..(mn and mn > 0 and (" ("..math.floor(mn / 1000).." s)") or ""))
            local rest = line:match("caster:%s*(.*)$")
            if rest then
                local ct = rest:match("^(%S+)")
                local ce = rest:match("Entry:%s*(%d+)")
                local cl = rest:match("Low:%s*(%d+)")
                local cn = rest:match("Name:%s*(%S+)")
                local info = {}
                if cn then info[#info + 1] = cn end
                if ce then info[#info + 1] = "Entry "..ce end
                if cl then info[#info + 1] = "Low "..cl end
                Row(L, "caster", (ct or "?")..(#info > 0 and (" ("..table.concat(info, ", ")..")") or ""))
            end
        elseif eid then
            L[#L + 1] = GR.."ID : "..YL..eid.."   "..GR.."Eff : "..YL..ef.."   "..GR.."Amount : "..YL..am.."|r"
        end
    end
    return table.concat(L, "\n")
end

function ShowInfo(name, cmd, fmt, arg)
    capBuf = {}
    Mute(1.3)
    Cmd(cmd)
    C_Timer.After(1, function()
        local lines = capBuf or {}
        capBuf = nil
        local txt = S.noReply
        if #lines > 0 then
            txt = table.concat(lines, "\n")
            local out = fmt and fmt(txt, arg) or ""
            txt = out ~= "" and out or Clean(txt)
        end
        if fmt == FmtGob then
            inf:SetSize(620, 200)
        elseif fmt == FmtAura then
            local _, nl = txt:gsub("\n", "")
            inf:SetSize(470, math.min(math.max((nl + 1) * 18 + TITLE_H + 72, 130), UIParent:GetHeight() * 0.9))
        else
            inf:SetSize(410, 560)
        end
        local isAura = (fmt == FmtAura)
        AU.bar:SetShown(isAura)
        iscroll:SetPoint("TOPLEFT", inf, "TOPLEFT", 10, isAura and (-TITLE_H - 42) or (-TITLE_H - 10))
        iedit:SetWidth(inf:GetWidth() - 45)
        itt:SetText(YL..name.."|r")
        if isAura then
            iedit:Hide()
            AU.list:Show()
            iscroll:SetScrollChild(AU.list)
            AU.fill(txt)
        else
            AU.list:Hide()
            iedit:Show()
            iscroll:SetScrollChild(iedit)
            iedit:SetText(txt)
        end
        iscroll:SetVerticalScroll(0)
        if not inf:IsShown() then ToggleWin(inf) end
    end)
end

-- 5e. Gob : fenetre de gestion du gameobject cible
do
    local GW = 730
    local GTYPES = {
        [0]="PORTE","BOUTON","DONNEUR DE QUETE","COFFRE","CLASSEUR (non utilise)","Generique","PIEGE","CHAISE",
        "SPELL_FOCUS","TEXT","GOOBER","TRANSPORT","ZONE DE DOMMAGE","CAMERA","MAP_OBJECT (non utilise)",
        "MO_TRANSPORT (Navire)","DUEL_ARBITER","NODE DE PECHE","RITUEL DINVOCATION","BOITES AUX LETTRES",
        "VENTE AUX ENCHERES (DO_NOT_USE)","POSTE DE GARDE","SPELLCASTER (portail etc)","PIERRE DE RENCONTRE",
        "FLAGSTAND","SUPPORT DE DRAPEAU","FLAGDROP (drapeau)","MINI_GAME","KIOSQUE DE LOTERIE (DO_NOT_USE)",
        "POINT DE CAPTURE","GENERATEUR AURA","DUNGEON_DIFFICULTY (portail dinstance)","CHAISE DE BARBIER",
        "BATIMENT DESTRUCTIBLE","BANQUE DE GUILDE","TRAPPE (REMOVED?)","NEW_FLAG","NEW_FLAG_DROP",
        "GARRISON_BUILDING","GARRISON_PLOT","CLIENT_CREATURE","CLIENT_ITEM","POINT DE CAPTURE","PHASEABLE_MO",
        "GARRISON_MONUMENT","GARRISON_SHIPMENT","GARRISON_MONUMENT_PLAQUE","DO_NOT_USE_3","UI_LINK",
    }
    local gob = {}
    local GobTarget, status
    local function GobSql(cmd)
        capBuf = {}
        Mute(1.3)
        Cmd(cmd)
        C_Timer.After(1, function()
            local t = Clean(table.concat(capBuf or {}, "\n"))
            capBuf = nil
            if t == "" then
                status:SetText("|cffffffffEchec : aucune réponse du serveur (commande absente ?)|r")
            elseif t:match("^%s*OK") then
                status:SetText("|cffffffffRéussi : "..t:gsub("^%s*OK%s*:?%s*", "").."|r")
            else
                status:SetText("|cffffffffEchec : "..t.."|r")
            end
            GobTarget()
        end)
    end

    local gw = CreateFrame("Frame", "GMAssistGobFrame", UIParent)
    gw:SetSize(GW, 388)
    gw:SetPoint("TOPLEFT", f, "TOPRIGHT", 0, 0)
    gw:SetMovable(true)
    gw:SetClampedToScreen(true)
    gw:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 16, edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })
    gw:SetBackdropColor(0.04, 0.04, 0.06, 0.97)
    gw:Hide()
    table.insert(wins, gw)

    local gt = CreateFrame("Frame", nil, gw)
    gt:SetPoint("TOPLEFT", gw, "TOPLEFT", 4, -4)
    gt:SetPoint("TOPRIGHT", gw, "TOPRIGHT", -4, -4)
    gt:SetHeight(TITLE_H)
    gt:EnableMouse(true)
    gt:RegisterForDrag("LeftButton")
    gt:SetScript("OnDragStart", function() gw:StartMoving() end)
    gt:SetScript("OnDragStop", function() gw:StopMovingOrSizing() end)
    local gtbg = gt:CreateTexture(nil, "BACKGROUND")
    gtbg:SetAllPoints()
    gtbg:SetTexture(0.5, 0.55, 0.1, 1)
    local gtt = gt:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    gtt:SetPoint("CENTER", gt, "CENTER", 0, 0)
    gtt:SetText("|cffffff00Gob|r")
    local gclose = CreateFrame("Button", nil, gt, "UIPanelButtonTemplate")
    gclose:SetSize(20, 18)
    gclose:SetPoint("RIGHT", gt, "RIGHT", -2, 0)
    gclose:SetText("X")
    gclose:SetScript("OnClick", function() gw:Hide() end)

    local function Line(y)
        local fs = gw:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        fs:SetPoint("TOPLEFT", gw, "TOPLEFT", 12, y)
        fs:SetJustifyH("LEFT")
        return fs
    end
    local lName, lGuid, lID, lXYZ = Line(-34), Line(-50), Line(-66), Line(-82)
    local lType = gw:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    lType:SetPoint("TOP", gw, "TOP", 0, -344)
    lType:SetText(YL.."Game object Data ( Cliquer pour déplier ) |r")
    lID:SetText(GR.."ID :|r")
    local idBox = CreateFrame("EditBox", nil, gw)
    idBox:SetAutoFocus(false)
    idBox:SetFontObject(GameFontNormal)
    idBox:SetTextColor(1, 1, 0)
    idBox:SetSize(150, 16)
    idBox:SetPoint("TOPLEFT", gw, "TOPLEFT", 34, -65)
    idBox:SetScript("OnEditFocusGained", function(s2) s2:HighlightText() end)
    idBox:SetScript("OnEditFocusLost", function(s2) s2:HighlightText(0, 0) end)
    idBox:SetScript("OnEscapePressed", function(s2) s2:ClearFocus() end)
    idBox:SetScript("OnTextChanged", function(s2, user)
        if user then s2:SetText(s2.val or ""); s2:HighlightText() end
    end)

    local dataOpen = false
    -- Liste des types (selectionnable)
    local typeBtn = CreateFrame("Button", nil, gw, "UIPanelButtonTemplate")
    Tint(typeBtn, {0.2, 0.2, 0.2})
    typeBtn:SetHeight(20)
    typeBtn:SetWidth(330)
    typeBtn:SetPoint("TOPLEFT", gw, "TOPLEFT", 10, -190)

    local tl = CreateFrame("Frame", nil, gw)
    tl:SetHeight(220)
    tl:SetPoint("TOPLEFT", typeBtn, "BOTTOMLEFT", 0, -2)
    tl:SetPoint("TOPRIGHT", typeBtn, "BOTTOMRIGHT", 0, -2)
    tl:SetFrameStrata("DIALOG")
    tl:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 16, edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })
    tl:SetBackdropColor(0, 0, 0, 1)
    tl:Hide()
    local tsc = CreateFrame("ScrollFrame", "GMAssistGobTypeScroll", tl, "UIPanelScrollFrameTemplate")
    tsc:SetPoint("TOPLEFT", tl, "TOPLEFT", 6, -6)
    tsc:SetPoint("BOTTOMRIGHT", tl, "BOTTOMRIGHT", -26, 6)
    local tch = CreateFrame("Frame", nil, tsc)
    tch:SetSize(GW - 60, 49 * 18)
    tsc:SetScrollChild(tch)
    local trows = {}
    for i = 0, 48 do
        local b = CreateFrame("Button", nil, tch)
        b:SetSize(GW - 60, 18)
        b:SetPoint("TOPLEFT", tch, "TOPLEFT", 0, -i * 18)
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        local fs = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        fs:SetPoint("LEFT", b, "LEFT", 4, 0)
        fs:SetText(i.." GameObject "..GTYPES[i])
        fs:SetTextColor(1, 1, 1)
        b.fs = fs
        b:SetScript("OnClick", function()
            tl:Hide()
            dataOpen = true
            if gob.id then GobSql(".gobject set type "..gob.id.." "..i) end
        end)
        trows[i] = b
    end
    typeBtn:SetScript("OnClick", function() tl:SetShown(not tl:IsShown()) end)

    -- Champs
    local function MakeEdit(x, y, w)
        local e = CreateFrame("EditBox", nil, gw)
        e:SetAutoFocus(false)
        e:SetFontObject(GameFontHighlightSmall)
        e:SetTextColor(1, 1, 1)
        e:SetTextInsets(4, 2, 0, 0)
        e:SetSize(w, 22)
        e:SetPoint("TOPLEFT", gw, "TOPLEFT", x, y)
        local bg = e:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints()
        bg:SetTexture(0, 0, 0, 1)
        e:SetScript("OnEscapePressed", function(s) s:ClearFocus() end)
        return e
    end
    local function MakeBtn(text, x, y, w, h, c, fn)
        local b = CreateFrame("Button", nil, gw, "UIPanelButtonTemplate")
        Tint(b, c)
        b:SetSize(w, h)
        b:SetPoint("TOPLEFT", gw, "TOPLEFT", x, y)
        b:SetText(text)
        b:SetScript("OnClick", fn)
        return b
    end
    local function Adder(e, label, temp)
        local ph = e:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        ph:SetPoint("LEFT", e, "LEFT", 4, 0)
        ph:SetText(label)
        local function upd() ph:SetShown(e:GetText() == "" and not e:HasFocus()) end
        e:SetScript("OnTextChanged", upd)
        e:SetScript("OnEditFocusGained", upd)
        e:SetScript("OnEditFocusLost", upd)
        e:SetScript("OnEnterPressed", function(s)
            local n = tonumber(s:GetText())
            if n then Cmd(".gobject add "..(temp and "temp " or "")..math.floor(n)) end
            s:SetText("")
            s:ClearFocus()
        end)
    end
    local function NeedGob()
        if gob.guid then return true end
        print("|cffff0000"..S.noTarget.."|r")
        return false
    end

    MakeBtn("Target", 10, -218, 100, 24, DEFAULT_BG, function() GobTarget() end)
    Adder(MakeEdit(10, -160, 100), "Add Gob", false)
    Adder(MakeEdit(115, -160, 100), "Add Gob Temp", true)
    MakeBtn("Move", 115, -218, 100, 24, DEFAULT_BG, function()
        if not NeedGob() then return end
        Cmd(".gobject move "..gob.guid)
        C_Timer.After(1, GobTarget)
    end)
    MakeBtn("Turn", 220, -218, 100, 24, DEFAULT_BG, function()
        if not NeedGob() then return end
        Cmd(".gobject turn "..gob.guid)
        C_Timer.After(1, GobTarget)
    end)
    MakeBtn("Aller au Gob", 325, -218, 120, 24, DEFAULT_BG, function()
        if not NeedGob() then return end
        local function N(v) return v and tostring(v):match("%-?[%d%.]+") end
        local x, y, z, m, o = N(gob.x), N(gob.y), N(gob.z), N(gob.map), N(gob.o)
        if x and y and z and m then
            Cmd(".go xyz "..x.." "..y.." "..z.." "..m.." "..(o or "0"))
        end
    end)

    local function NumField(y, prefix, key, cmdName, mid)
        local e = MakeEdit(10, y, 155)
        local function show() if not e:HasFocus() then e:SetText(GR..prefix.."|r "..(gob[key] or "-")) end end
        e:SetScript("OnEditFocusGained", function(s) s:SetText(gob[key] or ""); s:HighlightText() end)
        e:SetScript("OnEditFocusLost", function(s) s:HighlightText(0, 0); s:SetText(GR..prefix.."|r "..(gob[key] or "-")) end)
        e:SetScript("OnEnterPressed", function(s)
            local n = tonumber(s:GetText():match("%d+"))
            if n and NeedGob() and gob.id then GobSql(".gobject set "..cmdName.." "..gob.id.." "..(mid or "")..n) end
            s:ClearFocus()
        end)
        return show
    end
    local dispShow = NumField(-102, "DisplayID :", "disp", "displayid")
    local lootShow = NumField(-128, "Loot :", "loot", "data", "1 ")

    local pe = MakeEdit(220, -160, 110)
    local function PhaseRefresh()
        if not pe:HasFocus() then pe:SetText("Phase "..(gob.phase or "-")) end
    end
    pe:SetScript("OnEditFocusGained", function(s) s:SetText(gob.phase or ""); s:HighlightText() end)
    pe:SetScript("OnEditFocusLost", function(s) s:HighlightText(0, 0); s:SetText("Phase "..(gob.phase or "-")) end)
    pe:SetScript("OnEnterPressed", function(s)
        local n = tonumber(s:GetText():match("%d+"))
        if n and NeedGob() then
            Cmd(".gobject set phase "..gob.guid.." "..n)
            C_Timer.After(1, GobTarget)
        end
        s:ClearFocus()
    end)

    local del = MakeBtn("|cffffffffDelete|r", 10, -250, GW - 20, 26, {0.8, 0.05, 0.05}, function()
        if not NeedGob() then return end
        Cmd(".gobject delete "..gob.guid)
        C_Timer.After(1, GobTarget)
    end)
    del:SetPoint("TOPRIGHT", gw, "TOPRIGHT", -10, -250)

    status = gw:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    status:SetPoint("TOPLEFT", gw, "TOPLEFT", 12, -280)
    status:SetJustifyH("LEFT")

    local note = gw:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    note:SetPoint("TOPLEFT", gw, "TOPLEFT", 12, -302)
    note:SetWidth(GW - 24)
    note:SetJustifyH("LEFT")
    note:SetWordWrap(true)
    note:SetText("|cffff0000Suivant la taille du gob, Certaines modifications nécéssitent une deco/reco ou relance du serveur pour etre visible en jeu|r")

    local GD = { -- champs Data par type (source : gob_data.txt)
        [0]="startOpen,open,autoClose,noDamageImmune,openTextID,closeTextID,ignoredByPathfinding,conditionID1,doorIsOpaque,giganticAOI,infiniteAOI",
        [1]="startOpen,open,autoClose,linkedTrap,noDamageImmune,large,openTextID,closeTextID,losOK,conditionID1",
        [2]="open,questList,pageMaterial,gossipID,customAnim,noDamageImmune,openTextID,losOK,allowMounted,large,conditionID1,neverUsableWhileMounted",
        [3]="open,chestLoot,chestRestockTime,consumable,minRestock,maxRestock,lootedEvent,linkedTrap,questID,level,losOK,leaveLoot,notInCombat,logLoot,openTextID,useGroupLootRules,floatingTooltip,conditionID1,xpLevel,xpDifficulty,lootLevel,groupXp,damageImmune,trivialSkillLow,trivialSkillHigh,dungeonEncounter,spell,giganticAOI,largeAOI,spawnVignette,chestPersonalLoot,turnPersonalLootSecurityOff,chestProperties",
        [5]="floatingTooltip,highlight,serverOnly,large,floatOnWater,questID,conditionID1,largeAOI,useGarrisonOwnerGuildColors",
        [6]="open,level,diameter,spell,type,cooldown,autoCloseTime,startDelay,serverOnly,stealthed,large,stealthAffected,openTextID,closeTextID,ignoreTotems,conditionID1,playerCast,summonerTriggered,requireLOS",
        [7]="chairSlots,chairOrientation,onlyCreatorUse,triggeredEvent,conditionID1",
        [8]="spellFocusType,radius,linkedTrap,serverOnly,questID,large,floatingTooltip,floatOnWater,conditionID1",
        [9]="pageID,language,pageMaterial,allowMounted,conditionID1,neverUsableWhileMounted",
        [10]="open,questID,eventID,autoCloseMs,customAnim,consumable,cooldown,pageID,language,pageMaterial,spell,noDamageImmune,linkedTrap,large,openTextID,closeTextID,losOK,usableOnMount,floatingTooltip,gossipID,allowMultiInteract,floatOnWater,conditionID1,playerCast,spawnVignette,startOpen,dontPlayOpenAnim,ignoreBoundingBox,neverUsableWhileMounted,sortFarZ,syncAnimToLifetime,noFuzzyHit",
        [11]="timeTo2ndFloor,startOpen,autoClose,reached1stFloor,reached2ndFloor,spawnMap,timeTo3rdFloor,reached3rdFloor,timeTo4thFloor,reached4thFloor,timeTo5thFloor,reached5thFloor,timeTo6thFloor,reached6thFloor,timeTo7thFloor,reached7thFloor,timeTo8thFloor,reached8thFloor,timeTo9thFloor,reached9thFloor,timeTo10thFloor,reached10thFloor,onlyChargeHeightCheck,onlyChargeTimeCheck",
        [12]="open,radius,damageMin,damageMax,damageSchool,autoClose,openTextID,closeTextID",
        [13]="open,camera,eventID,openTextID,conditionID1",
        [15]="taxiPathID,moveSpeed,accelRate,startEventID,stopEventID,transportPhysics,spawnMap,worldState1,allowStopping,initStopped,trueInfiniteAOI",
        [18]="casters,spell,animSpell,ritualPersistent,casterTargetSpell,casterTargetSpellTargets,castersGrouped,ritualNoTargetCheck,conditionID1",
        [20]="auctionHouseID",
        [21]="creatureID,charges",
        [22]="spell,charges,partyOnly,allowMounted,giganticAOI,conditionID1,playerCast,neverUsableWhileMounted",
        [23]="minLevel,maxLevel,areaID",
        [24]="open,pickupSpell,radius,returnAura,returnSpell,noDamageImmune,openTextID,losOK,conditionID1,playerCast,giganticAOI,infiniteAOI,cooldown",
        [25]="radius,chestLoot,minRestock,maxRestock,open",
        [26]="open,eventID,pickupSpell,noDamageImmune,openTextID,playerCast,expireDuration,giganticAOI,infiniteAOI,cooldown",
        [27]="areatriggerTeleportID",
        [29]="radius,spell,worldState1,worldState2,winEventID1,winEventID2,contestedEventID1,contestedEventID2,progressEventID1,progressEventID2,neutralEventID1,neutralEventID2,neutralPercent,worldState3,minSuperiority,maxSuperiority,minTime,maxTime,large,highlight,startingValue,unidirectional,killBonusTime,speedWorldState1,speedWorldState2,uncontestedTime,frequentHeartbeat",
        [30]="startOpen,radius,auraID1,conditionID1,auraID2,conditionID2,serverOnly",
        [31]="mapID,difficulty,difficultyHeroic,difficultyEpic,difficultyLegendary,heroicAttachment,challengeAttachment,difficultyAnimations,largeAOI,giganticAOI,legacy",
    }
    local DATA_Y = -388
    local dfields = {}
    for i = 0, 32 do
        local lb = gw:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lb:SetWidth(170)
        lb:SetJustifyH("LEFT")
        lb:SetWordWrap(false)
        local e = MakeEdit(0, 0, 55)
        local function show() if not e:HasFocus() then e:SetText(gob.data and gob.data[i + 1] or "-") end end
        e:SetScript("OnEditFocusGained", function(s2) s2:SetText(gob.data and gob.data[i + 1] or ""); s2:HighlightText() end)
        local function save(s2)
            local n = tonumber(s2:GetText():match("%d+"))
            if n and gob.id and tostring(n) ~= tostring(gob.data and gob.data[i + 1]) then
                GobSql(".gobject set data "..gob.id.." "..i.." "..n)
            end
        end
        e:SetScript("OnEditFocusLost", function(s2)
            s2:HighlightText(0, 0)
            if s2.skip then s2.skip = false else save(s2) end
            show()
        end)
        e:SetScript("OnEnterPressed", function(s2)
            if NeedGob() then save(s2) end
            s2.skip = true
            s2:ClearFocus()
        end)
        e:SetScript("OnEscapePressed", function(s2) s2.skip = true; s2:ClearFocus() end)
        e:SetScript("OnEnter", function(s2)
            GameTooltip:SetOwner(s2, "ANCHOR_RIGHT")
            GameTooltip:SetText("Data"..i.." : "..(s2.nm or ""), 1, 1, 1)
            GameTooltip:Show()
        end)
        e:SetScript("OnLeave", function() GameTooltip:Hide() end)
        lb:Hide()
        e:Hide()
        dfields[i] = { lb = lb, e = e, show = show }
    end
    local function DataRefresh()
        local names = {}
        if gob.type and GD[gob.type] then
            for n in GD[gob.type]:gmatch("[^,]+") do names[#names + 1] = n end
        end
        for i = 0, 32 do
            local d, nm = dfields[i], names[i + 1]
            if nm and dataOpen then
                local x, y = 10 + (i % 3) * 235, DATA_Y - math.floor(i / 3) * 24
                d.lb:ClearAllPoints()
                d.lb:SetPoint("TOPLEFT", gw, "TOPLEFT", x, y - 5)
                d.lb:SetText(GR..i.." "..nm.."|r")
                d.e:ClearAllPoints()
                d.e:SetPoint("TOPLEFT", gw, "TOPLEFT", x + 172, y)
                d.e.nm = nm
                d.show()
                d.lb:Show()
                d.e:Show()
            else
                d.lb:Hide()
                d.e:Hide()
            end
        end
        return dataOpen and math.ceil(#names / 3) or 0
    end

    local function GobRefresh()
        idBox.val = gob.id or "-"
        idBox:SetText(idBox.val)
        local ty = gob.type
        typeBtn:SetText("|cff00ff00"..((ty and GTYPES[ty]) and (ty.." GameObject "..GTYPES[ty]) or "-").."|r")
        for i = 0, 48 do
            if i == ty then trows[i].fs:SetTextColor(0, 1, 0) else trows[i].fs:SetTextColor(1, 1, 1) end
        end
        lXYZ:SetText(GR.."XYZ  Map O : "..YL..(gob.x and (gob.x.." "..gob.y.." "..gob.z.." "..gob.map.." "..(gob.o or "?")) or "-").."|r")
        lName:SetText(gob.name and (GR.."Selected object: "..YL..gob.name.."|r") or "")
        lGuid:SetText(GR.."Guid : "..YL..(gob.guid or "-").."|r")
        dispShow()
        lootShow()
        PhaseRefresh()
        local nr = DataRefresh()
        gw:SetHeight(nr > 0 and (-DATA_Y + nr * 24 + 10) or 373)
        local w = math.max(GW, math.ceil(lXYZ:GetStringWidth()) + 28)
        gw:SetWidth(w)
        note:SetWidth(w - 24)
        tch:SetWidth(w - 60)
        for i = 0, 48 do trows[i]:SetWidth(w - 60) end
    end

    local lTypeBtn = CreateFrame("Button", nil, gw)
    lTypeBtn:SetAllPoints(lType)
    lTypeBtn:SetScript("OnClick", function() dataOpen = not dataOpen; GobRefresh() end)

    GobTarget = function()
        capBuf = {}
        Mute(1.3)
        Cmd(".gobject target")
        C_Timer.After(1, function()
            local t = Clean(table.concat(capBuf or {}, "\n"))
            capBuf = nil
            gob = {}
            if t:match("%[(.-)%]") then
                gob.name = t:match("%[(.-)%]")
                gob.guid = t:match("GUID:%s*(%d+)")
                gob.id = t:match("%sID:%s*(%d+)")
                gob.x, gob.y, gob.z, gob.map = t:match("X:%s*(%S+)%s+Y:%s*(%S+)%s+Z:%s*(%S+)%s+MapId:%s*(%d+)")
                gob.o = t:match("Orientation:%s*(%S+)")
                gob.phase = t:match("PhaseId%s*(%d+)")
            end
            GobRefresh()
            if not gob.guid then
                print("|cffff0000"..S.noTarget.."|r")
                return
            end
            if gob.id then
                capBuf = {}
                Mute(1.3)
                Cmd(".gobject info "..gob.id)
                Cmd(".gobject getdata "..gob.id)
                C_Timer.After(1, function()
                    local u = Clean(table.concat(capBuf or {}, "\n")):lower()
                    capBuf = nil
                    gob.type = tonumber(u:match("type:%s*(%d+)"))
                    gob.disp = u:match("display%s*id:%s*(%d+)")
                    gob.loot = u:match("loot%s*id:%s*(%d+)")
                    local dl = u:match("ok%s*:%s*data([%d ]+)")
                    if dl then
                        gob.data = {}
                        for v in dl:gmatch("%d+") do gob.data[#gob.data + 1] = v end
                    end
                    GobRefresh()
                end)
            end
        end)
    end

    GobRefresh()
    function GMA_GobOpen()
        ToggleWin(gw)
        if gw:IsShown() then GobTarget() end
    end
end

Btn("Npc Info", 1, function() ShowInfo("Npc Info", ".npc info", FmtNpc, UnitName("target")) end)
Btn("Gob", 2, function() GMA_GobOpen() end)

-- 3. GM On/Off
curBg = GREENBG
local gmOn = false
local BLUE, DARKBLUE = GREENBG, {0, 0.2, 0}
local function SetOn(b, on, txt)
    b:Retint(on and DARKBLUE or BLUE)
    b:SetText("|cff"..(on and "ffffff" or "00ff00")..txt.."|r")
end
local gmb
gmb = Btn("GM On/Off", 0, function()
    gmOn = not gmOn
    Cmd(gmOn and ".gm on" or ".gm off")
    SetOn(gmb, gmOn, "GM On/Off")
        GMAssistDB = GMAssistDB or {}
    GMAssistDB.gm = GMAssistDB.gm or {}
    GMAssistDB.gm[UnitName("player").."-"..GetRealmName()] = gmOn
end, 2)

-- 4. Flight On/Off (etat memorise par joueur)
local flyState = {}
local flb
flb = Btn("Flight On/Off", 1, function()
    local key = "self"
    if UnitExists("target") and UnitIsPlayer("target") then
        key = UnitGUID("target")
    end
    flyState[key] = not flyState[key]
    Cmd(flyState[key] and ".gm fly on" or ".gm fly off")
    SetOn(flb, flyState[key], "Flight On/Off")
    if key == "self" then
        GMAssistDB = GMAssistDB or {}
        GMAssistDB.fly = GMAssistDB.fly or {}
        GMAssistDB.fly[UnitName("player").."-"..GetRealmName()] = flyState[key] and true or false
    end
end)

flb:SetNormalFontObject("GameFontNormalSmall")
flb:SetHighlightFontObject("GameFontHighlightSmall")
Btn(S.notify, 2, function() StaticPopup_Show("GMA_NOTIFY") end)

curBg = GREENBG
-- 6. Level : joueur cible, sinon le lanceur
local function CurLvl()
    return UnitLevel((UnitExists("target") and UnitIsPlayer("target")) and "target" or "player") or 0
end
Field("Level -+", 1, CurLvl, function(n)
    n = math.floor(n)
    if n == 0 then return end
    if UnitExists("target") and UnitIsPlayer("target") then
        Cmd(".levelup "..n)
    else
        Cmd(".levelup "..UnitName("player").." "..n)
    end
end, true)
Field("Telez -+", 2, function() return "" end, function(n)
    Cmd(".telez "..n)
end, true)

-- 6a. Monte / Metier / Reput (fenetres definies plus bas)
local mf, pf, rf
local mb = Btn(S.mount, 1, function() ToggleWin(mf) end)
local jb = Btn(S.prof, 1, function() ToggleWin(pf) end)
local gb = Btn(S.rep, 2, function() ToggleWin(rf) end)
for i, b in ipairs({mb, jb, gb}) do
    b:SetSize(54, 24)
    b:ClearAllPoints()
    b:SetPoint("TOPLEFT", content, "TOPLEFT", 8 + (i - 1) * 57, -6 - (row - 1) * ROW)
end

-- 6b. Taille / Speed
local tgtScale = {} -- [guid] = derniere taille appliquee (le client ne la connait pas)
local function CurScale() return tgtScale[UnitGUID("target") or UnitGUID("player")] or 1 end
Field(S.size, 1, CurScale, function(n)
    if n > 0 and n <= 50 then
        tgtScale[UnitGUID("target") or UnitGUID("player")] = n
        Cmd(".modify scale "..n)
    end
end)
Field(S.speed, 2, CurSpeed, function(n)
    if n > 0 and n <= 50 then Cmd(".modify speed all "..n) end
end)

-- 7. Hp / Honneur
Field(S.hp, 1, function() return UnitHealthMax("player") end, function(n)
    n = math.floor(n)
    if n > 0 then Cmd(".modify hp "..n) end
end)
Field(S.honor, 2, CurHonor, function(n) Cmd(".modify honor "..(math.floor(n) * 100)) end)

-- 8. Or / Notify
StaticPopupDialogs["GMA_NOTIFY"] = {
    text = S.notifyQ,
    button1 = OKAY,
    button2 = CANCEL,
    hasEditBox = 1,
    maxLetters = 200,
    editBoxWidth = 300,
    OnAccept = function(self)
        local t = self.editBox:GetText()
        if t ~= "" then Cmd(".notify "..t) end
    end,
    EditBoxOnEnterPressed = function(self)
        local p = self:GetParent()
        local t = self:GetText()
        if t ~= "" then Cmd(".notify "..t) end
        p:Hide()
    end,
    EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
    timeout = 0,
    whileDead = 1,
    hideOnEscape = 1,
    preferredIndex = 3,
}
Field(S.gold, 1, CurGold, function(n)
    n = math.floor(n)
    if n ~= 0 then Cmd(".modify money "..(n * 10000)) end
end, true)

-- Phase de la creature ciblee (lue dans la reponse de .npc info)
local phaseVal, pbuf, quiet = {}, nil, false
local pcap = CreateFrame("Frame")
pcap:RegisterEvent("CHAT_MSG_SYSTEM")
pcap:SetScript("OnEvent", function(_, _, msg) if pbuf then pbuf[#pbuf + 1] = msg end end)
ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", function() return quiet end)
function GMA_QueryPhase()
    local g = UnitGUID("target") or UnitGUID("player")
    if pbuf then return end
    pbuf, quiet = {}, true
    Cmd(".debug phase")
    C_Timer.After(0.8, function()
        local lines = pbuf
        pbuf, quiet = nil, false
        local v = "-"
        if #lines > 0 then
            local txt = Clean(table.concat(lines, "\n"))
            local p = txt:match("PhaseId in DB:%s*(%d+)") or txt:match("[Pp]hases?[^\n:]*:%s*([%d][%d, ]*)")
            v = p and strtrim(p) or "0"
        end
        phaseVal[g] = v
        RefreshFields()
        if (UnitGUID("target") or UnitGUID("player")) ~= g then GMA_QueryPhase() end
    end)
end
local phaseEdit = Field(S.phase, 2, function() return phaseVal[UnitGUID("target") or UnitGUID("player")] or "-" end, function(n)
    n = math.floor(n)
    if n >= 0 and UnitExists("target") then
        Cmd(".npc set phase "..n)
        C_Timer.After(0.6, GMA_QueryPhase)
    end
end)
phaseEdit:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(S.phaseTip, 1, 1, 1)
    GameTooltip:Show()
end)
phaseEdit:SetScript("OnLeave", function() GameTooltip:Hide() end)

-- 8b. Monte : fenetre de choix (apprentissage via .learn)
local MW = 210
mf = CreateFrame("Frame", "GMAssistMountFrame", UIParent)
mf:SetSize(MW, TITLE_H + 10 + 6 * ROW + 12 + 4 * ROW + 10)
mf:SetPoint("TOPRIGHT", f, "TOPLEFT", 0, 0)
mf:SetMovable(true)
mf:SetClampedToScreen(true)
mf:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8X8",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 16, edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})
mf:SetBackdropColor(0.04, 0.04, 0.06, 0.97)
mf:Hide()
table.insert(wins, mf)

local mtitle = CreateFrame("Frame", nil, mf)
mtitle:SetPoint("TOPLEFT", mf, "TOPLEFT", 4, -4)
mtitle:SetPoint("TOPRIGHT", mf, "TOPRIGHT", -4, -4)
mtitle:SetHeight(TITLE_H)
mtitle:EnableMouse(true)
mtitle:RegisterForDrag("LeftButton")
mtitle:SetScript("OnDragStart", function() mf:StartMoving() end)
mtitle:SetScript("OnDragStop", function() mf:StopMovingOrSizing() end)
local mbg = mtitle:CreateTexture(nil, "BACKGROUND")
mbg:SetAllPoints()
mbg:SetTexture(0, 0.35, 0, 1)
local mtt = mtitle:CreateFontString(nil, "OVERLAY", "GameFontNormal")
mtt:SetPoint("CENTER", mtitle, "CENTER", 0, 0)
mtt:SetText("|cffffff00"..S.mount.."|r")

local function LearnMount(spell)
    Cmd(".learn "..spell)
    if UnitExists("target") then Cmd(".cast 14867") end
    mf:Hide()
end

-- { libelle (niveau), sort, info-bulle }
local mounts = {
    { "Apprenti cavalier (20)", 33388 },
    { "Artisan cavalier (70)", 34091 },
    { "Compagnon cavalier (40)", 33391 },
    { "Expert cavalier (60)", 34090 },
    { "Maître cavalier (80)", 90265 },
    { "Licence de maître de vol (60)", 90267, "Pour Royaumes de l'est, en Kalimdor et dans le Tréfonds" },
    { "Vol par temps froid (68)", 54197, "Pour Nordfendre" },
    { "Sagesse des Quatre vents (90)", 115913, "Pour Pandarie" },
    { "Guide de Draenor (90)", 191645, "Pour Draenor" },
}
local MTIPS = { [90267] = S.tipEK, [54197] = S.tipNorth, [115913] = S.tipPand, [191645] = S.tipDra }
for _, m in ipairs(mounts) do
    local lvl = m[1]:match("(%(%d+%))%s*$")
    local n = GetSpellInfo(m[2])
    if n then m[1] = n..(lvl and (" "..lvl) or "") end
    m[3] = MTIPS[m[2]]
end
for i, m in ipairs(mounts) do
    local y = -TITLE_H - 10 - ROW - (i - 1) * ROW
    if i > 5 then y = y - 12 end
    local b = CreateFrame("Button", nil, mf, "UIPanelButtonTemplate")
    Tint(b, DEFAULT_BG)
    b:SetSize(MW - 20, 24)
    b:SetPoint("TOPLEFT", mf, "TOPLEFT", 10, y)
    b:SetText(m[1])
    b:SetScript("OnClick", function() LearnMount(m[2]) end)
    if m[3] then
        b:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(m[3], 1, 1, 1, 1, true)
            GameTooltip:Show()
        end)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end
end

-- Reset tout : desapprend tous les sorts de la liste
local rb = CreateFrame("Button", nil, mf, "UIPanelButtonTemplate")
rb:SetSize(MW - 20, 24)
rb:SetPoint("TOPLEFT", mf, "TOPLEFT", 10, -TITLE_H - 10)
rb:SetText(S.resetAll)
Tint(rb, {1, 0.45, 0.45})
rb:SetScript("OnClick", function()
    for i, m in ipairs(mounts) do
        C_Timer.After(0.15 * (i - 1), function() Cmd(".unlearn "..m[2]) end)
    end
    if UnitExists("target") then
        C_Timer.After(0.15 * #mounts, function() Cmd(".cast 14867") end)
    end
    mf:Hide()
end)

-- 8c. Metier : fenetre des metiers puis fenetre du niveau
local function MakeWin(name, width, height, label)
    local win = CreateFrame("Frame", name, UIParent)
    win:SetSize(width, height)
    win:SetMovable(true)
    win:SetClampedToScreen(true)
    win:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 16, edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })
    win:SetBackdropColor(0.04, 0.04, 0.06, 0.97)
    win:Hide()
    table.insert(wins, win)
    local t = CreateFrame("Frame", nil, win)
    t:SetPoint("TOPLEFT", win, "TOPLEFT", 4, -4)
    t:SetPoint("TOPRIGHT", win, "TOPRIGHT", -4, -4)
    t:SetHeight(TITLE_H)
    t:EnableMouse(true)
    t:RegisterForDrag("LeftButton")
    t:SetScript("OnDragStart", function() win:StartMoving() end)
    t:SetScript("OnDragStop", function() win:StopMovingOrSizing() end)
    local bg = t:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetTexture(0, 0.35, 0, 1)
    local fs = t:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    fs:SetPoint("CENTER", t, "CENTER", 0, 0)
    fs:SetText("|cffffff00"..label.."|r")
    return win, fs
end

local PIDS = {171,794,773,197,185,393,333,164,182,202,755,186,356,129,165}
local profs = {}
for i, id in ipairs(PIDS) do profs[i] = { S.profs[i], id } end
local LVR = { {"0-75",75},{"75-150",150},{"150-225",225},{"225-300",300},{"300-375",375},{"375-450",450},{"450-525",525},{"525-600",600},{"600-700",700} }
local levels = {}
for i, r in ipairs(LVR) do levels[i] = { S.lv[i].." ("..r[1]..")", r[2] } end

-- Limite de 2 metiers principaux (verifiable seulement si la cible est soi-meme)
local PRIMARY = {[171]=1,[773]=1,[197]=1,[393]=1,[333]=1,[164]=1,[182]=1,[202]=1,[755]=1,[186]=1,[165]=1}
local LEARNSP = {[171]=2259,[794]=78670,[773]=45357,[197]=3908,[185]=2550,[393]=8613,[333]=7411,[164]=2018,
    [182]=2366,[202]=4036,[755]=25229,[186]=2575,[356]=7620,[129]=3273,[165]=2108}
local ProfListRequest              -- definie plus bas
local knownSkills, knownFor = nil, nil -- reponse du core (.skills) pour la cible knownFor
local function CurTargetName() return UnitExists("target") and UnitName("target") or UnitName("player") end
local function PrimaryBlocked(skill)
    if not PRIMARY[skill] or not knownSkills or knownFor ~= CurTargetName() or knownSkills[skill] then return false end
    local n = 0
    for id in pairs(knownSkills) do if PRIMARY[id] then n = n + 1 end end
    return n >= 2
end
local function AfterChange() C_Timer.After(0.6, function() if ProfListRequest then ProfListRequest() end end) end

-- Fenetre du niveau
local lf, lfs = MakeWin("GMAssistLevelFrame", 250, TITLE_H + 10 + 9 * ROW + 10, S.level)
local curProf = nil
for i, lv in ipairs(levels) do
    local b = CreateFrame("Button", nil, lf, "UIPanelButtonTemplate")
    Tint(b, DEFAULT_BG)
    b:SetSize(230, 24)
    b:SetPoint("TOPLEFT", lf, "TOPLEFT", 10, -TITLE_H - 10 - (i - 1) * ROW)
    b:SetText(lv[1])
    b:SetScript("OnClick", function()
        if curProf then
            if PrimaryBlocked(curProf[2]) then
                print("|cffff0000Déjà 2 métiers principaux : oubliez-en un avant.|r")
            else
                local id, lvl = curProf[2], lv[2]
                local cmd = ".setskill "..id.." "..lvl.." "..lvl
                if knownSkills and knownFor == CurTargetName() and knownSkills[id] then
                    Cmd(cmd)
                else
                    -- metier non possede : l'apprendre d'abord (.learn du sort de rang 1), puis fixer le niveau
                    Cmd(".learn "..LEARNSP[id])
                    C_Timer.After(0.5, function() Cmd(cmd) end)
                end
                AfterChange()
            end
        end
        lf:Hide()
    end)
end

-- Fenetre des metiers (2 colonnes) + petit bouton "-" rouge (oublie ce metier)
local SECONDARY = {[2]=true,[5]=true,[13]=true,[14]=true} -- Archeologie, Cuisine, Peche, Secourisme
pf = MakeWin("GMAssistProfFrame", 310, TITLE_H + 10 + 8 * ROW + 150, S.prof)
local pclose = CreateFrame("Button", nil, pf, "UIPanelCloseButton")
pclose:SetSize(22, 22)
pclose:SetPoint("TOPRIGHT", pf, "TOPRIGHT", -3, -3)
pclose:SetScript("OnClick", function() lf:Hide(); pf:Hide() end)
for i, pr in ipairs(profs) do
    local col = (i - 1) % 2
    local r = math.floor((i - 1) / 2)
    local x, y = 10 + col * 150, -TITLE_H - 10 - r * ROW
    local b = CreateFrame("Button", nil, pf, "UIPanelButtonTemplate")
    Tint(b, SECONDARY[i] and {0.1, 0.5, 0.1} or DEFAULT_BG)
    b:SetSize(120, 24)
    b:SetPoint("TOPLEFT", pf, "TOPLEFT", x, y)
    b:SetText(pr[1])
    b:SetScript("OnClick", function()
        curProf = pr
        lfs:SetText("|cffffff00"..pr[1].."|r")
        lf:ClearAllPoints()
        if (pf:GetCenter() or 0) < UIParent:GetWidth() / 2 then
            lf:SetPoint("TOPLEFT", pf, "TOPRIGHT", 0, 0)
        else
            lf:SetPoint("TOPRIGHT", pf, "TOPLEFT", 0, 0)
        end
        lf:Show()
    end)
    local m = CreateFrame("Button", nil, pf, "UIPanelButtonTemplate")
    Tint(m, {0.8, 0, 0})
    m:SetSize(18, 24)
    m:SetPoint("TOPLEFT", pf, "TOPLEFT", x + 120, y)
    m:SetText("-")
    m:SetScript("OnClick", function()
        if not UnitExists("target") then print("|cffff0000"..S.noTarget.."|r") return end
        Cmd(".setskill "..PIDS[i].." 0")
        AfterChange()
    end)
end

local fb = CreateFrame("Button", nil, pf, "UIPanelButtonTemplate")
Tint(fb, {0.8, 0, 0})
fb:SetSize(138, 24)
fb:SetPoint("TOPLEFT", pf, "TOPLEFT", 10 + 150, -TITLE_H - 10 - 7 * ROW)
fb:SetText("Oublier Tous")
fb:SetScript("OnClick", function()
    if not UnitExists("target") then print("|cffff0000"..S.noTarget.."|r") return end
    for i, id in ipairs(PIDS) do
        C_Timer.After(0.2 * i, function() Cmd(".setskill "..id.." 0") end)
    end
    C_Timer.After(0.2 * #PIDS + 0.6, function() if ProfListRequest then ProfListRequest() end end)
end)

-- Listes des metiers possedes (lecture possible seulement pour soi-meme)
local function Head(txt, y)
    local h = pf:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    h:SetPoint("TOPLEFT", pf, "TOPLEFT", 12, y)
    h:SetText("|cff00ff00"..txt.."|r")
    local u = pf:CreateTexture(nil, "ARTWORK")
    u:SetTexture(0, 1, 0, 1)
    u:SetHeight(1)
    u:SetPoint("TOPLEFT", h, "BOTTOMLEFT", 0, -1)
    u:SetPoint("TOPRIGHT", h, "BOTTOMRIGHT", 0, -1)
    return h
end
local y0 = -(TITLE_H + 10 + 8 * ROW) - 12
Head("Possède les métiers principaux : ", y0)
local pl, sl = {}, {}
for i = 1, 2 do
    pl[i] = pf:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    pl[i]:SetPoint("TOPLEFT", pf, "TOPLEFT", 20, y0 - 8 - i * 14)
end
local y1 = y0 - 8 - 2 * 14 - 22
Head("Possède les métiers secondaires: ", y1)
for i = 1, 4 do
    sl[i] = pf:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sl[i]:SetPoint("TOPLEFT", pf, "TOPLEFT", 20, y1 - 8 - i * 14)
end
local function RankName(mx)
    if not mx or mx <= 0 then return "?" end
    for i, r in ipairs(LVR) do if mx <= r[2] then return S.lv[i] end end
    return S.lv[#LVR]
end
local function ProfListRefresh()
    for i = 1, 2 do pl[i]:SetText("") end
    for i = 1, 4 do sl[i]:SetText("") end
    if not knownSkills or knownFor ~= CurTargetName() then pl[1]:SetText("|cff888888...|r") return end
    local np, ns = 0, 0
    for i, id in ipairs(PIDS) do
        if knownSkills[id] then
            if PRIMARY[id] then
                np = np + 1
                if pl[np] then pl[np]:SetText("|cffffff00"..profs[i][1].." - "..RankName(knownSkills[id]).."|r") end
            else
                ns = ns + 1
                if sl[ns] then sl[ns]:SetText("|cffffff00"..profs[i][1].." - "..RankName(knownSkills[id]).."|r") end
            end
        end
    end
end
-- Demande les competences de la cible au core (.skills) ; reponse en message d'addon (pas de chat)
local pendingReq = false
ProfListRequest = function()
    if pendingReq or not pf:IsShown() then return end
    pendingReq = true
    C_Timer.After(0.3, function() pendingReq = false; Cmd(".skills") end)
end
RegisterAddonMessagePrefix("GMASK")
pf:RegisterEvent("CHAT_MSG_ADDON")
pf:RegisterEvent("SKILL_LINES_CHANGED")
pf:RegisterEvent("PLAYER_TARGET_CHANGED")
pf:SetScript("OnShow", function() ProfListRefresh(); ProfListRequest() end)
pf:SetScript("OnEvent", function(_, ev, prefix, msg)
    if ev == "CHAT_MSG_ADDON" then
        if prefix ~= "GMASK" then return end
        knownSkills, knownFor = {}, CurTargetName()
        for id in string.gmatch(msg or "", "(%d+),") do knownSkills[tonumber(id)] = true end
        ProfListRefresh()
    elseif pf:IsShown() then
        ProfListRefresh()
        ProfListRequest()
    end
end)

-- Reponse du core (.skills) : message systeme "GMASK:171,773," intercepte et masque du chat
ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", function(_, _, msg, ...)
    local ids = msg and msg:match("^GMASK:(.*)$")
    if not ids then return false, msg, ... end
    knownSkills, knownFor = {}, CurTargetName()
    for id, mx in string.gmatch(ids, "(%d+):?(%d*),") do knownSkills[tonumber(id)] = tonumber(mx) or 0 end
    ProfListRefresh()
    return true
end)

-- Reputation : fenetre des factions (4 colonnes) puis fenetre du niveau
-- { nom, id, commande }  commande : nil = .mod rep, "s" = .setstanding
local factions = {
    {"Aile-du-Néant",1015},{"Aube d'argent",529},{"Avant-garde de l'Alliance",1037},{"Baie du Butin",21},
    {"Balance des sables",990},{"Bastion de l'honneur",946},{"Cabestan",470},{"Cartel Gentepression",169},
    {"Centaures (Gelkis)",92},{"Centaures (Magram)",93},{"Cercle Cénarien",609},{"Chevaliers de la Lame d'ébène",1098},
    {"Clan Loup-de-givre",729},{"Clan Marteau-hardi",471},{"Confrérie du Thorium",59},{"Consortium",933},
    {"Darnassus",69},{"Éleveurs de sabres-d'hiver",589},{"Exilés de Gnomeregan",54},{"Exodar",930},
    {"Expédition cénarienne",942},{"Expédition de la Bravoure",1050},{"Foire de Sombrelune",909},{"Forgefer",47},
    {"Fossoyeuse",68},{"Gadgetzan",369},{"Gardien du temps",989},{"Garde Foudrepique",730},
    {"Garde-ciel sha'tari",1031},{"Hurlevent",72},{"Kirin Tor",1090},{"Kurenaï",978},
    {"L'Aldor",932},{"L'accord du Repos du ver",1091},{"L'Œil pourpre",967},{"La Croisade d'argent",1106},
    {"La Main de la vengeance",1067},{"La Voile sanglante",87},{"Le Concordat argenté",1094},{"Les Clairvoyants",934},
    {"Les Fils de Hodir",1119},{"Les Givre-nés",1126},{"Les Grumegueules",576},{"Les Hydraxiens",749},
    {"Les Kalu'aks",1073},{"Les Oracles",1105},{"Les Pitons du Tonnerre",81},{"Les Profanateurs",510},
    {"Les Saccage-soleil",1124},{"Les Taunkas",1064},{"Ligemort cendrelangue",1012},{"Ligue d'Arathor",509},
    {"Ligue des explorateurs",1068},{"Long-guet",577},{"Lune d'Argent",911},{"Mag'har",941},
    {"Offensive chanteguerre",1085},{"Ogri'la",1038},{"Opération du Soleil brisé",1077},{"Orgrimmar",76},
    {"Progéniture de Nozdormu",910},{"Ravenholdt",349},{"Sentinelles d'aile-argent",890},{"Sha'tar",935},
    {"Shen'dralar",809},{"Sporeggar",970},{"Syndicat",70},{"Thrallmar",947},
    {"Tranquillien",922},{"Tribu Frénécœur",1104},{"Tribu Zandalar",270},{"Trolls Sombrelance",530},
    {"Ville basse",1011},{"Voltigeurs Chanteguerre",889},
}
for _, fa in ipairs(factions) do
    local n = GetFactionInfoByID and GetFactionInfoByID(fa[2])
    if n and n ~= "" then fa[1] = n end
end
local repLevels = {
    {FACTION_STANDING_LABEL4 or "Neutral", 0}, {FACTION_STANDING_LABEL5 or "Friendly", 3000}, {FACTION_STANDING_LABEL6 or "Honored", 9000}, {FACTION_STANDING_LABEL7 or "Revered", 21000}, {FACTION_STANDING_LABEL8 or "Exalted", 43000},
}

local rlf, rlfs = MakeWin("GMAssistRepLevelFrame", 200, TITLE_H + 10 + 5 * ROW + 10, S.repTitle)
local curFac = nil
for i, lv in ipairs(repLevels) do
    local b = CreateFrame("Button", nil, rlf, "UIPanelButtonTemplate")
    Tint(b, DEFAULT_BG)
    b:SetSize(180, 24)
    b:SetPoint("TOPLEFT", rlf, "TOPLEFT", 10, -TITLE_H - 10 - (i - 1) * ROW)
    b:SetText(lv[1])
    b:SetScript("OnClick", function()
        if curFac then
            if curFac[3] == "s" then
                Cmd(".setstanding "..curFac[2].." "..lv[2])
            else
                Cmd(".mod rep "..curFac[2].." "..lv[2])
            end
        end
        rlf:Hide()
    end)
end

local RCOLS = 4
local RROWS = math.ceil(#factions / RCOLS)
rf = MakeWin("GMAssistRepFrame", 10 + RCOLS * 170, TITLE_H + 10 + RROWS * ROW + 10, S.repTitle)
for i, fa in ipairs(factions) do
    local col = (i - 1) % RCOLS
    local r = math.floor((i - 1) / RCOLS)
    local b = CreateFrame("Button", nil, rf, "UIPanelButtonTemplate")
    Tint(b, DEFAULT_BG)
    b:SetSize(165, 24)
    b:SetPoint("TOPLEFT", rf, "TOPLEFT", 10 + col * 170, -TITLE_H - 10 - r * ROW)
    b:SetNormalFontObject("GameFontNormalSmall")
    b:SetHighlightFontObject("GameFontHighlightSmall")
    b:SetText(fa[1])
    b:SetScript("OnClick", function()
        curFac = fa
        rlfs:SetText("|cffffff00"..fa[1].."|r")
        ToggleWin(rlf)
    end)
end


curBg = {1, 1, 0.6}
-- 9. Meteo
Btn("|cff000000"..S.sun.."|r", 1, function() Cmd(".wchange 0 0") end)
Btn("|cff000000"..S.rain.."|r", 2, function() Cmd(".wchange 1 1") end)
Btn("|cff000000"..S.snow.."|r", 1, function() Cmd(".wchange 2 1") end)
Btn("|cff000000"..S.storm.."|r", 2, function() Cmd(".wchange 3 1") end)

curBg = {1, 0.7, 0.35}
-- 10. Event : liste des game_event (donnees dans GM-Assist-Events.lua)
local eventWin
Btn("|cff000000Event|r", 0, function() if eventWin then eventWin() end end)
local movieWin
Btn("|cff000000Movie|r", 0, function() if movieWin then movieWin() end end)
curBg = nil

do
    local GRN, GRY = "|cff00ff00", "|cff888888"
    local ew = CreateFrame("Frame", "GMAssistEventFrame", UIParent)
    ew:SetSize(660, 500)
    ew:SetPoint("TOPLEFT", f, "TOPRIGHT", 0, 0)
    ew:SetMovable(true)
    ew:SetClampedToScreen(true)
    ew:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 16, edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })
    ew:SetBackdropColor(0.04, 0.04, 0.06, 0.97)
    ew:Hide()
    table.insert(wins, ew)

    local et = CreateFrame("Frame", nil, ew)
    et:SetPoint("TOPLEFT", ew, "TOPLEFT", 4, -4)
    et:SetPoint("TOPRIGHT", ew, "TOPRIGHT", -4, -4)
    et:SetHeight(TITLE_H)
    et:EnableMouse(true)
    et:RegisterForDrag("LeftButton")
    et:SetScript("OnDragStart", function() ew:StartMoving() end)
    et:SetScript("OnDragStop", function() ew:StopMovingOrSizing() end)
    local ebg = et:CreateTexture(nil, "BACKGROUND")
    ebg:SetAllPoints()
    ebg:SetTexture(1, 0.5, 0.05, 1)
    local ett = et:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    ett:SetPoint("CENTER", et, "CENTER", 0, 0)
    ett:SetText("|cff000000Event|r")
    local eclose = CreateFrame("Button", nil, et, "UIPanelButtonTemplate")
    eclose:SetSize(20, 18)
    eclose:SetPoint("RIGHT", et, "RIGHT", -2, 0)
    eclose:SetText("X")
    eclose:SetScript("OnClick", function() ew:Hide() end)

    local es = CreateFrame("ScrollFrame", "GMAssistEventScroll", ew, "UIPanelScrollFrameTemplate")
    es:SetPoint("TOPLEFT", ew, "TOPLEFT", 10, -TITLE_H - 40)
    es:SetPoint("BOTTOMRIGHT", ew, "BOTTOMRIGHT", -30, 10)
    local list = CreateFrame("Frame", nil, es)
    list:SetSize(615, 10)
    es:SetScrollChild(list)
    local empty = list:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    empty:SetPoint("TOPLEFT", list, "TOPLEFT", 4, -4)
    empty:SetWidth(410)
    empty:SetJustifyH("LEFT")

    local ROWH = 18
    local rows, active, byId, built = {}, {}, {}, false
    local Info

    local function Refresh()
        for _, b in ipairs(rows) do
            local e = b.e
            b.text:SetText("|cffffff00"..e[1].."|r "..(active[e[1]] and GRN or GRY)..e[2].." |r|cffbbbbbb"..Info(e).."|r")
        end
    end

    -- Etat serveur : lecture de .event activelist
    local evBuf
    local evCap = CreateFrame("Frame")
    evCap:RegisterEvent("CHAT_MSG_SYSTEM")
    evCap:SetScript("OnEvent", function(_, _, msg)
        if evBuf then evBuf[#evBuf + 1] = msg end
    end)
    local function FetchActive()
        evBuf = {}
        Mute(1.3)
        Cmd(".event activelist")
        C_Timer.After(1, function()
            local lines = evBuf or {}
            evBuf = nil
            active = {}
            for _, m in ipairs(lines) do
                local id = m:match("Hgameevent:(%d+)")
                if not id then
                    local c = Clean(m)
                    id = c:match("^%s*[Ee]vent[^%d]*(%d+)") or c:match("^%s*ID[^%d]*(%d+)") or c:match("^%s*(%d+)")
                end
                id = tonumber(id)
                if id and byId[id] then active[id] = true end
            end
            Refresh()
            if next(active) == nil then
                print("|cffff8000[GM-Assist] .event activelist : "..S.noEv:format(#lines).."|r")
                for i = 1, math.min(#lines, 6) do print((lines[i]:gsub("|", "||"))) end
            end
        end)
    end

    local function Dur(sec)
        sec = math.max(0, math.floor(sec))
        local d = math.floor(sec / 86400)
        local h = math.floor(sec % 86400 / 3600)
        local m = math.floor(sec % 3600 / 60)
        local r = {}
        if d > 0 then r[#r + 1] = d.." "..S.d end
        if h > 0 then r[#r + 1] = h.." "..S.h end
        r[#r + 1] = m.." "..S.m
        return table.concat(r, " ")
    end
    local function Ts(str)
        local y, mo, d, h, mi, se = (str or ""):match("(%d+)-(%d+)-(%d+)%s+(%d+):(%d+):(%d+)")
        if not y or tonumber(y) < 1970 then return nil end
        return time({ year = tonumber(y), month = tonumber(mo), day = tonumber(d),
            hour = tonumber(h), min = tonumber(mi), sec = tonumber(se) })
    end

    local function Tip(b)
        local e = b.e
        local now = time()
        local st, en = Ts(e[3]), Ts(e[4])
        local occ, len = (tonumber(e[5]) or 0) * 60, (tonumber(e[6]) or 0) * 60
        GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
        GameTooltip:AddLine(e[1].." "..e[2], 1, 1, 1)
        GameTooltip:AddLine(active[e[1]] and S.active or S.inactive, active[e[1]] and 0 or 0.6, active[e[1]] and 1 or 0.6, active[e[1]] and 0 or 0.6)
        GameTooltip:AddLine(S.occ:format(Dur(occ), Dur(len)), 0.8, 0.8, 0.8)
        if not st then
            GameTooltip:AddLine(S.manual, 1, 0.6, 0.2)
        elseif en and now >= en then
            GameTooltip:AddLine(S.ended, 1, 0.3, 0.3)
        elseif now < st then
            GameTooltip:AddLine(S.startsIn:format(Dur(st - now)), 1, 1, 0)
            GameTooltip:AddLine(S.endsIn:format(Dur(st - now + len)), 1, 1, 0)
        else
            local pos = occ > 0 and ((now - st) % occ) or (now - st)
            if pos < len then
                GameTooltip:AddLine(S.since:format(Dur(pos)), 1, 1, 0)
                GameTooltip:AddLine(S.endsIn:format(Dur(len - pos)), 1, 1, 0)
            elseif occ > 0 then
                GameTooltip:AddLine(S.startsIn:format(Dur(occ - pos)), 1, 1, 0)
                GameTooltip:AddLine(S.endsIn:format(Dur(occ - pos + len)), 1, 1, 0)
            else
                GameTooltip:AddLine(S.endedS, 1, 0.3, 0.3)
            end
        end
        GameTooltip:Show()
    end

    Info = function(e)
        local now = time()
        local st, en = Ts(e[3]), Ts(e[4])
        local occ, len = (tonumber(e[5]) or 0) * 60, (tonumber(e[6]) or 0) * 60
        local dur = Dur(len)
        if tonumber(e[7]) and tonumber(e[7]) ~= 0 then dur = dur.."  -  WE" end
        if not st then return "(manuel  -  "..dur..")" end
        if en and now >= en then return "(termine)" end
        local nxt
        if now < st then
            nxt = st
        else
            local pos = occ > 0 and ((now - st) % occ) or (now - st)
            if pos < len then
                nxt = now - pos
            elseif occ > 0 then
                nxt = now + (occ - pos)
            else
                return "(termine)"
            end
        end
        return "("..date("%d/%m/%Y %H:%M", nxt).."  -  "..dur..")"
    end

    -- Boutons globaux : commandes envoyees une par une (anti-flood)
    local queue, running = {}, false
    local function RunQueue()
        if running then return end
        running = true
        local function step()
            local c = table.remove(queue, 1)
            if not c then
                running = false
                print("|cffff8000[GM-Assist] "..S.evDone.."|r")
                C_Timer.After(1, FetchActive)
                return
            end
            Cmd(c)
            C_Timer.After(0.4, step)
        end
        step()
    end
    local function Batch(fn)
        if running then
            print("|cffff8000[GM-Assist] "..S.evSend.."|r")
            return
        end
        for _, e in ipairs(GMA_EVENTS or {}) do
            local c = fn(e)
            if c then queue[#queue + 1] = c end
        end
        if #queue > 0 then
            print("|cffff8000[GM-Assist] "..S.evQ:format(#queue).."|r")
            RunQueue()
        end
    end
    -- Etat attendu d'apres les dates (meme calcul que l'infobulle)
    local function Sched(e)
        local now = time()
        local st, en = Ts(e[3]), Ts(e[4])
        local occ, len = (tonumber(e[5]) or 0) * 60, (tonumber(e[6]) or 0) * 60
        if not st or now < st or (en and now >= en) then return false end
        local pos = occ > 0 and ((now - st) % occ) or (now - st)
        return pos < len
    end
    local function TopBtn(text, x, color, fn)
        local b = CreateFrame("Button", nil, ew, "UIPanelButtonTemplate")
        b:SetSize(140, 22)
        b:SetPoint("TOPLEFT", ew, "TOPLEFT", x, -TITLE_H - 10)
        b:SetText(text)
        Tint(b, color)
        b:SetScript("OnClick", fn)
    end
    TopBtn(S.startAll, 10, { 0.1, 0.5, 0.1 }, function()
        Batch(function(e) return ".event start "..e[1] end)
    end)
    TopBtn(S.stopAll, 165, { 0.6, 0.12, 0.12 }, function()
        Batch(function(e) return ".event stop "..e[1] end)
    end)
    TopBtn(S.reset, 320, DEFAULT_BG, function()
        Batch(function(e) return (Sched(e) and ".event start " or ".event stop ")..e[1] end)
    end)

    local function Build()
        if built then return end
        built = true
        local data = GMA_EVENTS
        if type(data) ~= "table" or #data == 0 then
            empty:SetText(S.empty)
            return
        end
        for i, e in ipairs(data) do
            byId[e[1]] = e
            local b = CreateFrame("Button", nil, list)
            b:SetSize(615, ROWH)
            b:SetPoint("TOPLEFT", list, "TOPLEFT", 0, -(i - 1) * ROWH)
            b.e = e
            b.text = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            b.text:SetPoint("LEFT", b, "LEFT", 4, 0)
            b.text:SetJustifyH("LEFT")
            b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
            b:SetScript("OnClick", function()
                Cmd((active[e[1]] and ".event stop " or ".event start ")..e[1])
                C_Timer.After(0.5, FetchActive)
            end)
            b:SetScript("OnEnter", Tip)
            b:SetScript("OnLeave", function() GameTooltip:Hide() end)
            rows[#rows + 1] = b
        end
        list:SetHeight(#data * ROWH + 4)
    end

    eventWin = function()
        ToggleWin(ew)
        if ew:IsShown() then
            Build()
            Refresh()
            FetchActive()
        end
    end
end

-- 11. Movie : lecture de films / cinematiques
do
    local mw = CreateFrame("Frame", "GMAssistMovieFrame", UIParent)
    mw:SetSize(340, 460)
    mw:SetPoint("TOPLEFT", f, "TOPRIGHT", 0, 0)
    mw:SetMovable(true)
    mw:SetClampedToScreen(true)
    mw:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 16, edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })
    mw:SetBackdropColor(0.04, 0.04, 0.06, 0.97)
    mw:Hide()
    table.insert(wins, mw)

    local mt = CreateFrame("Frame", nil, mw)
    mt:SetPoint("TOPLEFT", mw, "TOPLEFT", 4, -4)
    mt:SetPoint("TOPRIGHT", mw, "TOPRIGHT", -4, -4)
    mt:SetHeight(TITLE_H)
    mt:EnableMouse(true)
    mt:RegisterForDrag("LeftButton")
    mt:SetScript("OnDragStart", function() mw:StartMoving() end)
    mt:SetScript("OnDragStop", function() mw:StopMovingOrSizing() end)
    local mbg = mt:CreateTexture(nil, "BACKGROUND")
    mbg:SetAllPoints()
    mbg:SetTexture(1, 0.5, 0.05, 1)
    local mtt = mt:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    mtt:SetPoint("CENTER", mt, "CENTER", 0, 0)
    mtt:SetText("|cff000000Movie|r")
    local mclose = CreateFrame("Button", nil, mt, "UIPanelButtonTemplate")
    mclose:SetSize(20, 18)
    mclose:SetPoint("RIGHT", mt, "RIGHT", -2, 0)
    mclose:SetText("X")
    mclose:SetScript("OnClick", function() mw:Hide() end)

    local ms = CreateFrame("ScrollFrame", "GMAssistMovieScroll", mw, "UIPanelScrollFrameTemplate")
    ms:SetPoint("TOPLEFT", mw, "TOPLEFT", 10, -TITLE_H - 10)
    ms:SetPoint("BOTTOMRIGHT", mw, "BOTTOMRIGHT", -30, 10)
    local ml = CreateFrame("Frame", nil, ms)
    ml:SetSize(295, 10)
    ms:SetScrollChild(ml)

    local movies = Loc({ -- {id, fr, en, de, es}
        {1,"Logo, intro des 10 ans de Warcraft","Logo, Warcraft 10th anniversary intro","Logo, Intro zum 10-jährigen Warcraft-Jubiläum","Logo, intro del 10.º aniversario de Warcraft"},
        {2,"Seasons of War (trailer WoW classique)","Seasons of War (classic WoW trailer)","Seasons of War (Trailer zum klassischen WoW)","Seasons of War (tráiler del WoW clásico)"},
        {14,"Wrathgate","Wrathgate","Wrathgate","Puerta de la Ira"},
        {16,"Chute du Roi-liche","Fall of the Lich King","Der Fall des Lichkönigs","Caída del Rey Exánime"},
        {18,"Trailer Wrath of the Lich King","Wrath of the Lich King trailer","Trailer Wrath of the Lich King","Tráiler de Wrath of the Lich King"},
        {21,"Intro worgen","Worgen intro","Worgen-Intro","Intro de los huargen"},
        {22,"Intro gobelin","Goblin intro","Goblin-Intro","Intro de los goblin"},
        {23,"Trailer Cataclysm","Cataclysm trailer","Trailer Cataclysm","Tráiler de Cataclysm"},
        {27,"Trailer Burning Crusade","Burning Crusade trailer","Trailer Burning Crusade","Tráiler de Burning Crusade"},
        {73,"Dragon Soul, acte 1","Dragon Soul, act 1","Dragon Soul, Akt 1","Dragon Soul, acto 1"},
        {74,"Dragon Soul, acte 2","Dragon Soul, act 2","Dragon Soul, Akt 2","Dragon Soul, acto 2"},
        {75,"Dragon Soul, acte 3","Dragon Soul, act 3","Dragon Soul, Akt 3","Dragon Soul, acto 3"},
        {76,"Dragon Soul, final","Dragon Soul, ending","Dragon Soul, Finale","Dragon Soul, final"},
        {115,"Trailer Mists of Pandaria","Mists of Pandaria trailer","Trailer Mists of Pandaria","Tráiler de Mists of Pandaria"},
        {116,"Île Errante : A New Fate","The Wandering Isle: A New Fate","Die Wandernde Insel: A New Fate","Isla Errante: A New Fate"},
        {117,"Île Errante : Risking It All","The Wandering Isle: Risking It All","Die Wandernde Insel: Risking It All","Isla Errante: Risking It All"},
        {118,"Bataille du Cœur du Serpent","Battle of the Serpent's Heart","Schlacht um das Herz der Schlange","Batalla del Corazón de la Serpiente"},
        {119,"Intro Pandarie, Alliance","Pandaria intro, Alliance","Pandaria-Intro, Allianz","Intro de Pandaria, Alianza"},
        {120,"Intro Pandarie, Horde","Pandaria intro, Horde","Pandaria-Intro, Horde","Intro de Pandaria, Horda"},
        {121,"Le Poing de Hurlevent s'écrase à Honeydew","The Stormwind Fist crashes at Honeydew","Die Sturmwind-Faust stürzt bei Honeydew ab","El Puño de Ventormenta se estrella en Honeydew"},
        {127,"Arrivée de la flotte Alliance","Alliance fleet arrival","Ankunft der Allianzflotte","Llegada de la flota de la Alianza"},
        {128,"Arrivée de la flotte Horde","Horde fleet arrival","Ankunft der Hordeflotte","Llegada de la flota de la Horda"},
        {151,"Siège d'Orgrimmar, final Horde","Siege of Orgrimmar, Horde ending","Belagerung von Orgrimmar, Horde-Finale","Asedio de Orgrimmar, final de la Horda"},
        {152,"Siège d'Orgrimmar, final Alliance","Siege of Orgrimmar, Alliance ending","Belagerung von Orgrimmar, Allianz-Finale","Asedio de Orgrimmar, final de la Alianza"},
        {167,"Vallée d'Ombrelune, final","Shadowmoon Valley, ending","Schattenmondtal, Finale","Valle Sombraluna, final"},
        {168,"Crête de Givrefeu, final","Frostfire Ridge, ending","Frostfeuergrat, Finale","Cresta Fuego Glacial, final"},
        {177,"Nagrand, final","Nagrand, ending","Nagrand, Finale","Nagrand, final"},
        {185,"Porte des Ténèbres, intro","Dark Portal, intro","Dunkles Portal, Intro","Portal Oscuro, intro"},
        {187,"Porte des Ténèbres, outro","Dark Portal, outro","Dunkles Portal, Outro","Portal Oscuro, outro"},
        {188,"Talador, final","Talador, ending","Talador, Finale","Talador, final"},
        {189,"Construction de la garnison Horde, niveau 1","Horde garrison construction, level 1","Bau der Horde-Garnison, Stufe 1","Construcción de la guarnición de la Horda, nivel 1"},
        {190,"Construction de la garnison Horde, niveau 2","Horde garrison construction, level 2","Bau der Horde-Garnison, Stufe 2","Construcción de la guarnición de la Horda, nivel 2"},
        {191,"Construction de la garnison Horde, niveau 3","Horde garrison construction, level 3","Bau der Horde-Garnison, Stufe 3","Construcción de la guarnición de la Horda, nivel 3"},
        {192,"Construction de la garnison Alliance, niveau 1","Alliance garrison construction, level 1","Bau der Allianz-Garnison, Stufe 1","Construcción de la guarnición de la Alianza, nivel 1"},
        {193,"Construction de la garnison Alliance, niveau 2","Alliance garrison construction, level 2","Bau der Allianz-Garnison, Stufe 2","Construcción de la guarnición de la Alianza, nivel 2"},
        {194,"Construction de la garnison Alliance, niveau 3","Alliance garrison construction, level 3","Bau der Allianz-Garnison, Stufe 3","Construcción de la guarnición de la Alianza, nivel 3"},
        {195,"Intro Warlords of Draenor","Warlords of Draenor intro","Intro Warlords of Draenor","Intro de Warlords of Draenor"},
        {270,"The Legendary Quest Continues","The Legendary Quest Continues","The Legendary Quest Continues","The Legendary Quest Continues"},
        {292,"Chantier naval, Horde","Shipyard, Horde","Werft, Horde","Astillero, Horda"},
        {293,"Chantier naval, Alliance","Shipyard, Alliance","Werft, Allianz","Astillero, Alianza"},
        {294,"Le plan de Gul'dan (WoD_HFI)","Gul'dan's plan (WoD_HFI)","Gul'dans Plan (WoD_HFI)","El plan de Gul'dan (WoD_HFI)"},
        {295,"Victoire sur Draenor (WoD_HFO)","Victory on Draenor (WoD_HFO)","Sieg über Draenor (WoD_HFO)","Victoria sobre Draenor (WoD_HFO)"},
    })
    local cines = Loc({ -- {id, fr, en, de, es}
        {1,"Palantir d'Azora","Azora's Palantir","Azoras Palantir","Palantir de Azora"},
        {2,"Intro mort-vivant","Undead intro","Untoten-Intro","Intro de no-muertos"},
        {21,"Intro orc","Orc intro","Orc-Intro","Intro de orcos"},
        {41,"Intro nain","Dwarf intro","Zwergen-Intro","Intro de enanos"},
        {61,"Intro elfe de la nuit","Night elf intro","Nachtelfen-Intro","Intro de elfos de la noche"},
        {81,"Intro humain","Human intro","Menschen-Intro","Intro de humanos"},
        {101,"Intro gnome","Gnome intro","Gnomen-Intro","Intro de gnomos"},
        {121,"Intro troll","Troll intro","Troll-Intro","Intro de trols"},
        {141,"Intro tauren","Tauren intro","Tauren-Intro","Intro de tauren"},
        {161,"Scry_cam (vision/scrutation)","Scry_cam (scrying)","Scry_cam (Hellsicht)","Scry_cam (visión remota)"},
        {162,"Intro elfe de sang","Blood elf intro","Blutelfen-Intro","Intro de elfos de sangre"},
        {163,"Intro draeneï","Draenei intro","Draenei-Intro","Intro de draenei"},
        {164,"Puits de soleil (donjon 5 joueurs)","Sunwell (5-player dungeon)","Sonnenbrunnen (5-Spieler-Dungeon)","Pozo del Sol (mazmorra de 5 jugadores)"},
        {165,"Intro chevalier de la mort","Death knight intro","Todesritter-Intro","Intro de caballeros de la muerte"},
        {167,"Gilneas, télescope","Gilneas, telescope","Gilneas, Teleskop","Gilneas, telescopio"},
        {168,"Gilneas, vol court","Gilneas, short flight","Gilneas, kurzer Flug","Gilneas, vuelo corto"},
        {169,"Gouffre Abyssal (Vashj'ir)","Abyssal Maw (Vashj'ir)","Abyssischer Schlund (Vashj'ir)","Fauce Abisal (Vashj'ir)"},
        {170,"Intro worgen","Worgen intro","Worgen-Intro","Intro de huargen"},
        {172,"Intro gobelin","Goblin intro","Goblin-Intro","Intro de goblins"},
        {173,"Maelström","Maelstrom","Mahlstrom","Vorágine"},
        {197,"Pont des Terres de Feu (son 25450)","Firelands bridge (sound 25450)","Brücke der Feuerlande (Sound 25450)","Puente de las Tierras de Fuego (sonido 25450)"},
        {259,"Intro pandaren","Pandaren intro","Pandaren-Intro","Intro de pandaren"},
        {265,"Porte du Soleil couchant","Gate of the Setting Sun","Tor der Untergehenden Sonne","Puerta del Sol Poniente"},
        {267,"Sans caméra","No camera","Keine Kamera","Sin cámara"},
        {271,"Effondrement du pont mogu","Mogu bridge collapse","Einsturz der Mogu-Brücke","Derrumbe del puente mogu"},
        {272,"Porte secrète mogu","Secret mogu door","Geheimes Mogu-Tor","Puerta secreta mogu"},
    })

    local menus = {}
    local function Layout()
        local y = -2
        for _, m in ipairs(menus) do
            m.head:ClearAllPoints()
            m.head:SetPoint("TOPLEFT", ml, "TOPLEFT", 0, y)
            y = y - 38
            for _, l in ipairs(m.lines) do
                l:SetShown(m.open)
                if m.open then
                    l:ClearAllPoints()
                    l:SetPoint("TOPLEFT", ml, "TOPLEFT", 12, y)
                    y = y - 17
                end
            end
            y = y - 14
        end
        ml:SetHeight(-y)
    end

    local function Menu(l1, l2, cmd, data)
        local m = { open = false, lines = {} }
        local h = CreateFrame("Button", nil, ml)
        h:SetSize(290, 34)
        h:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        local fs = h:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        fs:SetPoint("TOPLEFT", h, "TOPLEFT", 0, 0)
        fs:SetWidth(290)
        fs:SetJustifyH("LEFT")
        fs:SetJustifyV("TOP")
        local function Txt()
            fs:SetText("|cffffffff"..(m.open and "[-] " or "[+] ")..l1.."|r\n|cffbbbbbb"..l2.."|r")
        end
        Txt()
        h:SetScript("OnClick", function() m.open = not m.open; Txt(); Layout() end)
        m.head = h
        for _, d in ipairs(data) do
            local b = CreateFrame("Button", nil, ml)
            b:SetSize(275, 16)
            b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
            local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            t:SetPoint("LEFT", b, "LEFT", 0, 0)
            t:SetJustifyH("LEFT")
            t:SetText("|cff66ccff"..d[1].." "..d[2].."|r")
            b:SetScript("OnClick", function() Cmd(cmd..d[1]) end)
            b:Hide()
            m.lines[#m.lines + 1] = b
        end
        menus[#menus + 1] = m
    end

    Menu(S.movies, ".debug play movie <ID>", ".debug play movie ", movies)
    Menu(".debug play cinematic <Seq ID>", S.cineHint, ".debug play cinematic ", cines)
    Layout()

    movieWin = function() ToggleWin(mw) end
end

SLASH_GMASSIST1 = "/gma"
SlashCmdList["GMASSIST"] = function()
    f:SetShown(not f:IsShown())
end

-- Icone minimap (clic = ouvrir/fermer, glisser = deplacer le long du bord)
local mmAngle = 200
local mm = CreateFrame("Button", "GMAssistMinimapButton", Minimap)
mm:SetSize(31, 31)
mm:SetFrameStrata("MEDIUM")
mm:SetFrameLevel(8)
mm:RegisterForClicks("LeftButtonUp")
mm:RegisterForDrag("LeftButton")
mm:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

local mmIcon = mm:CreateTexture(nil, "BACKGROUND")
mmIcon:SetTexture("Interface\\Icons\\INV_Misc_Wrench_01")
mmIcon:SetSize(20, 20)
mmIcon:SetPoint("CENTER", 0, 0)

local mmBorder = mm:CreateTexture(nil, "OVERLAY")
mmBorder:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
mmBorder:SetSize(53, 53)
mmBorder:SetPoint("TOPLEFT")

local function MMUpdate()
    local r = math.rad(mmAngle)
    mm:ClearAllPoints()
    mm:SetPoint("CENTER", Minimap, "CENTER", math.cos(r) * 80, math.sin(r) * 80)
end

mm:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
        local mx, my = Minimap:GetCenter()
        local cx, cy = GetCursorPosition()
        local s = Minimap:GetEffectiveScale()
        mmAngle = math.deg(math.atan2(cy / s - my, cx / s - mx))
        MMUpdate()
    end)
end)
mm:SetScript("OnDragStop", function(self)
    self:SetScript("OnUpdate", nil)
    GMAssistDB = GMAssistDB or {}
    GMAssistDB.angle = mmAngle
end)
mm:SetScript("OnClick", function() f:SetShown(not f:IsShown()) end)
mm:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText("GM-Assist", 1, 1, 1)
    GameTooltip:AddLine("Clic : ouvrir/fermer", 0.8, 0.8, 0.8)
    GameTooltip:AddLine("Glisser : deplacer", 0.8, 0.8, 0.8)
    GameTooltip:Show()
end)
mm:SetScript("OnLeave", function() GameTooltip:Hide() end)
MMUpdate()

-- Chargement de la position sauvegardee
local mmLoad = CreateFrame("Frame")
mmLoad:RegisterEvent("PLAYER_LOGIN")
mmLoad:SetScript("OnEvent", function()
    GMAssistDB = GMAssistDB or {}
    mmAngle = GMAssistDB.angle or 200
    MMUpdate()
end)

-- Fermeture des fenetres liees quand GM-Assist est ferme (icone, /gma) ou replie
local function HideWins()
    for _, w in ipairs(wins) do w:Hide() end
end
f:SetScript("OnHide", function() if not f:IsShown() then HideWins() end end)
fold:HookScript("OnClick", function() if folded then HideWins() end end)

-- Etat des boutons GM / Flight au lancement
local synced = false
local waitGM = false
local function GMReply(...)
    if not waitGM then return end
    local msg = select(select("#", ...), ...)
    if type(msg) ~= "string" then return end
    print("GMA: "..msg)
    local l = msg:lower()
    local on
    if l:find("%f[%a]off%f[%A]") or l:find("sactiv") or l:find("deaktiv") or l:find("%f[%a]aus%f[%A]") then
        on = false
    elseif l:find("%f[%a]on%f[%A]") or l:find("activ") or l:find("aktiv") or l:find("%f[%a]ein%f[%A]") then
        on = true
    end
    if on == nil then return end
    waitGM = false
    gmOn = on
    SetOn(gmb, gmOn, "GM On/Off")
end
local syncF = CreateFrame("Frame")
syncF:RegisterEvent("PLAYER_ENTERING_WORLD")
syncF:RegisterEvent("CHAT_MSG_SYSTEM")
syncF:RegisterEvent("UI_INFO_MESSAGE")
syncF:RegisterEvent("UI_ERROR_MESSAGE")
syncF:SetScript("OnEvent", function(self, event, ...)
    if event ~= "PLAYER_ENTERING_WORLD" then GMReply(...) return end
    if synced then return end
    synced = true
    C_Timer.After(2, function()
        waitGM = true
        Cmd(".gm")
        C_Timer.After(3, function() waitGM = false end)
        local fly = GMAssistDB and GMAssistDB.fly and GMAssistDB.fly[UnitName("player").."-"..GetRealmName()]
        flyState["self"] = fly and true or false
        SetOn(flb, flyState["self"], "Flight On/Off")
        if fly then Cmd(".gm fly on") end
    end)
end)

-- Champs numeriques : renseignes au lancement puis tenus a jour
local rf = CreateFrame("Frame")
rf:RegisterEvent("PLAYER_ENTERING_WORLD")
rf:RegisterEvent("PLAYER_MONEY")
rf:RegisterEvent("CURRENCY_DISPLAY_UPDATE")
rf:RegisterEvent("UNIT_MAXHEALTH")
rf:RegisterEvent("PLAYER_TARGET_CHANGED")
rf:SetScript("OnEvent", function(self, event)
    RefreshFields()
    if event == "PLAYER_TARGET_CHANGED" then C_Timer.After(0.3, GMA_QueryPhase) end
    if event == "PLAYER_ENTERING_WORLD" then
        C_Timer.After(2, RefreshFields)
        C_Timer.After(5, RefreshFields)
    end
end)
