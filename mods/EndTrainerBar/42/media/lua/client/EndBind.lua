-- =====================================================================
--  \228\184\137\229\128\139\230\168\161\231\181\132\231\182\129\229\156\168\228\184\128\232\181\183
--  \229\150\174\230\169\159\239\188\154\229\139\190\228\184\138\230\136\150\229\143\150\230\182\136\228\184\128\229\128\139\239\188\140\229\143\166\229\164\150\229\133\169\229\128\139\232\183\159\232\145\151\232\174\138
--  \230\156\141\229\139\153\229\153\168\231\154\132\230\168\161\231\181\132\229\136\151\232\161\168\239\188\154\229\143\170\230\148\190\227\128\140\229\191\171\230\141\183\230\172\132\227\128\141\229\146\140\227\128\140\232\182\133\232\131\189\229\138\155\232\128\133\227\128\141\227\128\130\228\191\174\230\148\185\229\153\168\228\184\141\231\148\168\230\148\190\233\128\178\229\142\187\239\188\140\230\156\141\228\184\187\232\135\170\229\183\177\231\154\132\233\155\187\232\133\166\228\184\138\232\163\157\232\145\151\229\176\177\232\131\189\231\148\168\239\188\155\230\148\190\233\128\178\229\142\187\231\154\132\232\169\177\239\188\140\230\156\139\229\143\139\228\185\159\229\190\151\232\163\157\229\174\131\230\137\141\233\128\178\229\190\151\228\190\134
--  Project Zomboid B42
-- =====================================================================
local ALL = { EndTrainer = true, EndTrainerBar = true, EndEsper = true }
local PAIR = { "EndTrainerBar", "EndEsper" }

local function note()
    local s = _L("\228\191\174\230\148\185\229\153\168\228\184\141\231\148\168\230\148\190\233\128\178\230\156\141\229\139\153\229\153\168\231\154\132\230\168\161\231\181\132\229\136\151\232\161\168\239\188\154\228\189\160\231\154\132\233\155\187\232\133\166\228\184\138\232\163\157\232\145\151\229\174\131\239\188\140\233\128\178\230\156\141\229\139\153\229\153\168\228\187\165\229\190\140\230\140\137 End \229\176\177\232\131\189\231\148\168\227\128\130 <LINE> \230\148\190\233\128\178\229\142\187\231\154\132\232\169\177\239\188\140\230\156\139\229\143\139\228\185\159\232\166\129\232\163\157\229\174\131\230\137\141\233\128\178\229\190\151\228\190\134\227\128\130 <LINE> \229\191\171\230\141\183\230\172\132\229\146\140\232\182\133\232\131\189\229\138\155\232\128\133\229\183\178\231\182\147\230\155\191\228\189\160\229\139\190\229\165\189\228\186\134\227\128\130", 5923)
    local w, h = 460, 170
    local m = ISModalRichText:new((getCore():getScreenWidth() - w) / 2, (getCore():getScreenHeight() - h) / 2, w, h, s, false)
    m:initialise(); m:addToUIManager(); m:setAlwaysOnTop(true)
end

local M = ModSelector and ModSelector.Model
if M and M.forceActivateMods and not M.endBind then
    local orig = M.forceActivateMods
    M.endBind = orig
    function M:forceActivateMods(info, on)
        local id = info and info:getId()
        if not ALL[id] or self.endBusy then return orig(self, info, on) end
        self.endBusy = true
        local ok, err = pcall(function()
            if self.isServerSettingsMods then
                if id == "EndTrainer" and on ~= false then
                    for _, k in ipairs(PAIR) do local q = self.mods and self.mods[k]; if q and not self:isModActive(k) then orig(self, q.modInfo, true) end end
                    note()
                    return
                end
                orig(self, info, on)
                if id ~= "EndTrainer" then
                    local k = id == PAIR[1] and PAIR[2] or PAIR[1]
                    local q = self.mods and self.mods[k]
                    if q and self:isModActive(k) ~= self:isModActive(id) then orig(self, q.modInfo, self:isModActive(id)) end
                end
                return
            end
            orig(self, info, on)
            for other in pairs(ALL) do
                local q = other ~= id and self.mods and self.mods[other]
                if q and self:isModActive(other) ~= self:isModActive(id) then orig(self, q.modInfo, self:isModActive(id)) end
            end
        end)
        self.endBusy = nil
        if not ok then print(_L("[EndTrainer] \229\139\190\233\129\184\230\168\161\231\181\132 \229\135\186\233\140\175: ", 5924) .. tostring(err)) end
    end
end

-- \228\187\165\229\137\141\229\173\152\231\154\132\230\156\141\229\139\153\229\153\168\232\168\173\231\189\174\232\163\161\229\143\175\232\131\189\233\130\132\230\156\137\228\191\174\230\148\185\229\153\168\239\188\154\233\187\158\227\128\140\233\150\139\229\167\139\227\128\141\231\154\132\230\153\130\229\128\153\230\139\191\230\142\137\239\188\140\229\143\166\229\164\150\229\133\169\229\128\139\230\178\146\230\156\137\229\176\177\232\163\156\228\184\138
local function trim(name)
    local s = ServerSettings.new(name)
    if not s:isValid() or getServerSettingsManager():isValidNewName(name) then return end
    s:loadFiles()
    local o = s:getServerOptions():getOptionByName("Mods")
    local l, seen, had = {}, {}, false
    for one in tostring(o:getValue()):gmatch("[^;]+") do
        local id = one:gsub("^%s*\\?", ""):gsub("%s*$", "")
        if id == "EndTrainer" then had = true elseif id ~= "" then seen[id] = true; l[#l + 1] = one end
    end
    if not had then return end
    for _, k in ipairs(PAIR) do if not seen[k] then l[#l + 1] = "\\" .. k end end
    o:setValue(table.concat(l, ";"))
    s:saveFiles()
    print(_L("[EndTrainer] \230\156\141\229\139\153\229\153\168 ", 2643) .. name .. _L(" \231\154\132\230\168\161\231\181\132\229\136\151\232\161\168\232\163\161\228\184\141\231\148\168\230\148\190\228\191\174\230\148\185\229\153\168\239\188\140\229\183\178\231\182\147\230\139\191\230\142\137", 5925))
end
if CoopOptionsScreen and CoopOptionsScreen.onStartButtonDown and not CoopOptionsScreen.endStart then
    local orig = CoopOptionsScreen.onStartButtonDown
    CoopOptionsScreen.endStart = orig
    function CoopOptionsScreen:onStartButtonDown(...)
        local ok, err = pcall(trim, CoopConnection and CoopConnection.servername)
        if not ok then print(_L("[EndTrainer] \230\156\141\229\139\153\229\153\168\232\168\173\231\189\174 \229\135\186\233\140\175: ", 5926) .. tostring(err)) end
        return orig(self, ...)
    end
end
