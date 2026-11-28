-- NotifySize : texte x3 + fond noir 50% pour les messages .notify
local SCALE, ALPHA = 3, 0.5
local SOUND, EXTRA = "RaidWarning", 3 -- son d'alerte, secondes ajoutees a l'affichage

local F = UIErrorsFrame
local file, size, flags = F:GetFont()
file, size = file or "Fonts\\FRIZQT__.TTF", size or 16
local ow, oh = F:GetSize()
local tv = F:GetTimeVisible() or 5

local tex = F:CreateTexture(nil, "BACKGROUND")
tex:SetTexture(0, 0, 0, ALPHA)
tex:Hide()

local meas = UIParent:CreateFontString(nil, "ARTWORK")
meas:SetAlpha(0)

local token, all, dbg = 0, false, false
local orig = F.AddMessage

-- Erreurs normales du jeu (ERR_*, SPELL_FAILED_*...) : reconnues pour ne pas les agrandir
local exact, pats, built = {}, {}, false
local function Build()
    built = true
    for k, v in pairs(_G) do
        if type(k) == "string" and type(v) == "string"
            and (k:find("^ERR_") or k:find("^SPELL_FAILED_") or k:find("^SPELL_CAST") or k:find("^INTERRUPT") or k:find("^OUT_OF")) then
            if v:find("%%%d?%$?[sdif]") then
              -- ignorer les formats quasi vides (ex. "%s") qui reconnaitraient tout message
              if #(v:gsub("%%%d?%$?[sdif]", "")) >= 8 then
                local p = v:gsub("%%%d?%$?[sdif]", "\1")
                p = p:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
                pats[#pats + 1] = "^"..p:gsub("\1", ".+").."$"
              end
            else
                exact[v] = true
            end
        end
    end
end
local function IsGameError(msg)
    if not built then Build() end
    if exact[msg] then return true end
    for i = 1, #pats do
        if msg:find(pats[i]) then return true end
    end
    return false
end

-- Notify = message jaune, ou message rouge qui n'est pas une erreur du jeu
local function IsNotify(msg, r, g, b)
    if not (r and g and b) then return false end
    if r >= 0.9 and g >= 0.8 and b <= 0.3 then return true end
    if r >= 0.9 and g <= 0.3 and b <= 0.3 then return not IsGameError(msg) end
    return false
end

F.AddMessage = function(self, msg, r, g, b, ...)
    local nt = type(msg) == "string" and IsNotify(msg, r, g, b)
    if dbg then print("NSZ:", tostring(msg), r, g, b, "notify =", nt and "oui" or "non") end
    if nt then r, g, b = 1, 0.82, 0 end -- toujours en jaune
    if type(msg) == "string" and (all or nt) then
        local maxw = UIParent:GetWidth() * 0.9
        self:SetTimeVisible(tv + EXTRA)
        if nt then pcall(PlaySound, SOUND) end
        self:SetFont(file, size * SCALE, flags)
        self:SetSize(maxw, 200)
        meas:SetFont(file, size * SCALE, flags)
        meas:SetWidth(maxw - 40)
        meas:SetText(msg)
        local m = self:GetInsertMode() == "BOTTOM" and "BOTTOM" or "TOP"
        tex:ClearAllPoints()
        tex:SetPoint(m, self, m, 0, m == "TOP" and 10 or -10)
        tex:SetSize(meas:GetStringWidth() + 40, meas:GetStringHeight() + 20)
        tex:Show()
        token = token + 1
        local t = token
        C_Timer.After((self:GetTimeVisible() or 5) + (self:GetFadeDuration() or 3), function()
            if t == token then tex:Hide() end
        end)
    else
        self:SetTimeVisible(tv)
        self:SetFont(file, size, flags)
        self:SetSize(ow, oh)
    end
    return orig(self, msg, r, g, b, ...)
end

SLASH_NOTIFYSIZE1 = "/nsz"
SlashCmdList["NOTIFYSIZE"] = function(arg)
    if arg == "debug" then
        dbg = not dbg
        print("NotifySize debug : "..(dbg and "actif" or "inactif"))
    elseif arg == "test" then
        F:AddMessage("Test Notify", 1, 1, 0.1, 1)
    else
        all = not all
        print("NotifySize : "..(all and "tous les messages" or "notify seulement"))
    end
end
