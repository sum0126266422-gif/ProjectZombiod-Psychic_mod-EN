-- =====================================================================
--  \228\191\174\230\148\185\229\153\168 \194\183 \232\129\175\230\169\159\239\188\136\230\156\141\228\184\187\231\148\168\239\188\137
--  \232\129\175\230\169\159\230\153\130\231\137\169\229\147\129\227\128\129\231\182\147\233\169\151\227\128\129\232\161\128\233\135\143\227\128\129\232\187\138\232\188\155\227\128\129\229\164\169\230\176\163\233\131\189\230\173\184\230\156\141\229\139\153\229\153\168\231\174\161\239\188\140\229\156\168\232\135\170\229\183\177\233\155\187\232\133\166\228\184\138\230\148\185\228\186\134\230\178\146\231\148\168\227\128\130\233\128\153\232\163\161\230\138\138\228\191\174\230\148\185\229\153\168\232\163\161\231\154\132\230\147\141\228\189\156\232\189\137\231\181\166\230\156\141\229\139\153\229\153\168\229\142\187\229\129\154\239\188\154
--  \233\187\158\228\191\174\230\148\185\229\153\168\232\163\161\231\154\132\230\140\137\233\136\149\230\153\130\239\188\140\229\135\161\230\152\175\229\190\128\232\131\140\229\140\133\230\148\190\230\157\177\232\165\191\227\128\129\230\148\185\229\177\172\230\128\167\227\128\129\229\138\160\231\182\147\233\169\151\227\128\129\230\148\190\232\187\138\227\128\129\230\148\190\230\174\173\229\177\141\231\154\132\239\188\140\233\131\189\230\143\155\230\136\144\231\153\188\228\184\128\230\162\157\229\145\189\228\187\164\239\188\155\230\156\141\229\139\153\229\153\168\232\170\141\229\135\186\230\152\175\230\156\141\228\184\187\230\137\141\229\159\183\232\161\140
--  \229\129\154\228\184\141\229\136\176\231\154\132\239\188\154\233\154\138\229\143\139\229\146\140\229\133\182\228\187\150\228\186\186\239\188\136NPC\239\188\137\227\128\129\229\190\169\230\180\187\233\187\158\227\128\129\230\144\172\229\174\182\229\133\183\227\128\129\230\148\185\233\129\138\230\136\178\233\128\159\229\186\166
-- =====================================================================
local ET = EndTrainer
if not ET then return end
local floor, min, max = math.floor, math.min, math.max
local U = ET.util
if not U then return end
local data = U.data
local function me() return getSpecificPlayer(0) end
local function send(cmd, a) local p = me(); if p then sendClientCommand(p, "EndTrainer", cmd, a or {}) end end
-- \232\129\175\230\169\159\230\153\130\230\143\155\228\184\138\229\142\187\227\128\129\229\155\158\229\136\176\229\150\174\230\169\159\230\153\130\230\143\155\229\155\158\228\190\134\231\154\132\229\135\189\230\149\184\239\188\136\229\190\158\232\129\175\230\169\159\233\128\128\229\155\158\228\184\187\232\143\156\229\150\174\229\134\141\233\150\139\229\150\174\230\169\159\239\188\140\233\129\138\230\136\178\228\184\141\228\184\128\229\174\154\230\156\131\233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\239\188\137
local N, O, put = {}, {}, false
local function tell(s, bad) local p = me(); if p then if bad then U.warn(p, s) else U.say(p, s) end end end

-- =====================================================================
-- \231\137\169\229\147\129 -> \228\184\128\229\188\181\230\184\133\229\150\174\239\188\136\230\156\141\229\139\153\229\153\168\231\133\167\232\145\151\229\134\141\233\128\160\228\184\128\228\187\182\239\188\137
-- =====================================================================
local function plain(v, d)
    local t = type(v)
    if t == "string" or t == "number" or t == "boolean" then return v end
    if t == "table" and (d or 0) < 4 then local r = {}; for k, x in pairs(v) do if type(k) == "string" or type(k) == "number" then r[k] = plain(x, (d or 0) + 1) end end return r end
end
local EDIT = { "condMax", "weight", "dmgMin", "dmgMax", "range", "hits", "crit", "critMul", "speed", "tree", "door", "ammo", "hit" }
function ET.packItem(it, deep)
    local a = { t = it:getFullType() }
    local own = it:getScriptItem() and it:getScriptItem():getDisplayName()
    if it:isCustomName() and it:getDisplayName() ~= own then a.n = it:getDisplayName() end            -- \233\163\159\231\137\169\231\154\132 getName \230\156\131\229\184\182\228\184\138\227\128\140\230\150\176\233\174\174\227\128\141\233\128\153\228\186\155\229\173\151\239\188\140\228\184\141\232\131\189\231\148\168
    if it:getConditionMax() > 0 then a.c, a.cm = it:getCondition(), it:getConditionMax() end
    if instanceof(it, "DrainableComboItem") then a.u = it:getCurrentUsesFloat() end
    if it:hasSharpness() then a.sh = it:getSharpness() end
    if it:hasModData() then a.md = plain(it:getModData()) end
    if it:isRecordedMedia() then a.rm = it:getRecordedMediaIndex() end
    if it:isFavorite() then a.f = true end
    if instanceof(it, "HandWeapon") then
        if it:isRanged() then a.am, a.ch, a.cl = it:getCurrentAmmoCount(), it:isRoundChambered(), it:isContainsClip() end
        local l = it:getAllWeaponParts()
        if l and l:size() > 0 then a.pt = {}; for i = 0, l:size() - 1 do a.pt[i + 1] = l:get(i):getFullType() end end
    elseif it:getMaxAmmo() > 0 then a.am = it:getCurrentAmmoCount() end
    if deep and deep < 4 and instanceof(it, "InventoryContainer") then
        local l = it:getInventory():getItems()
        if l:size() > 0 then a.ct = {}; for i = 0, min(l:size(), 300) - 1 do a.ct[i + 1] = ET.packItem(l:get(i), deep + 1) end end
    end
    if instanceof(it, "Clothing") then a.dirt, a.blood, a.wet = it:getDirtiness(), it:getBloodLevel(), it:getWetness() end
    if instanceof(it, "Food") then a.age, a.fr = it:getAge(), it:isFrozen() or nil end
    local fc = it:getFluidContainer()
    if fc and fc:getAmount() > 0 then local f = fc:getPrimaryFluid(); if f then a.fl = { f:getFluidTypeString(), fc:getAmount() } end end
    return a
end

-- =====================================================================
-- \227\128\140\230\173\163\229\156\168\229\159\183\232\161\140\228\191\174\230\148\185\229\153\168\231\154\132\230\147\141\228\189\156\227\128\141\239\188\154\229\143\170\230\156\137\233\128\153\230\153\130\229\128\153\230\137\141\230\148\185\233\129\147\239\188\140\229\142\159\231\137\136\232\135\170\229\183\177\231\154\132\229\139\149\228\189\156\228\184\141\229\143\151\229\189\177\233\159\191
-- =====================================================================
local depth, gives, dels, parts, clim, sand = 0, {}, {}, {}, false, false
local function sig(it) if not it then return "" end local ok, a = pcall(ET.packItem, it); if not ok then return "" end local k = {}; local function w(v, p) if type(v) == "table" then local l = {}; for x in pairs(v) do l[#l + 1] = tostring(x) end; table.sort(l); for _, x in ipairs(l) do w(v[x] == nil and v[tonumber(x)] or v[x], p .. "." .. x) end else k[#k + 1] = p .. "=" .. tostring(v) end end; w(a, ""); return table.concat(k, ",") end
-- \232\186\171\228\184\138\230\137\128\230\156\137\230\157\177\232\165\191\239\188\136\229\140\133\232\163\161\231\154\132\228\185\159\231\174\151\239\188\137\231\143\190\229\156\168\231\154\132\230\168\163\229\173\144
local light = false                                                    -- \229\143\170\231\156\139\230\137\139\228\184\138\231\154\132\239\188\136\230\175\143\231\167\146\232\183\145\228\184\128\230\172\161\231\154\132\230\149\136\230\158\156\231\148\168\239\188\140\231\156\129\230\153\130\233\150\147\239\188\137
local function mine(p)
    local r, n = {}, 0
    if light then for _, it in ipairs({ p:getPrimaryHandItem(), p:getSecondaryHandItem() }) do r[it] = sig(it) end return r end
    local function go(box, d)
        local l = box:getItems()
        for i = 0, l:size() - 1 do
            local it = l:get(i)
            n = n + 1
            if n <= 1200 or instanceof(it, "HandWeapon") then r[it] = sig(it) end          -- \230\157\177\232\165\191\229\164\170\229\164\154\230\153\130\229\143\170\231\155\175\232\145\151\229\137\141 1200 \228\187\182\229\146\140\230\137\128\230\156\137\230\173\166\229\153\168\239\188\136\233\154\168\230\169\159\233\145\146\229\174\154\230\156\131\228\184\128\230\172\161\230\148\185\229\190\136\229\164\154\230\138\138\239\188\137
            if d < 3 and instanceof(it, "InventoryContainer") then go(it:getInventory(), d + 1) end
        end
    end
    go(p:getInventory(), 0)
    return r
end
-- \231\156\139\233\129\142\231\154\132\230\155\184\227\128\129\230\156\131\231\154\132\233\133\141\230\150\185\239\188\154\230\149\184\233\135\143\232\174\138\228\186\134\229\176\177\230\149\180\228\187\189\229\145\138\232\168\180\230\156\141\229\139\153\229\153\168
local function reads(p) return p:getAlreadyReadBook():size() * 1000003 + p:getReadPrintMedia():size() * 1009 + p:getReadLiterature():size() + p:getKnownRecipes():size() * 1000000007 end
local function sendReads(p)
    local a = { b = {}, p = {}, l = {}, r = {} }
    local function put(list, t) for i = 0, list:size() - 1 do t[i + 1] = tostring(list:get(i)) end end
    put(p:getAlreadyReadBook(), a.b); put(p:getKnownRecipes(), a.r)
    local it = p:getReadPrintMedia():iterator()
    while it:hasNext() do a.p[#a.p + 1] = tostring(it:next()) end
    for k, v in pairs(transformIntoKahluaTable(p:getReadLiterature())) do a.l[#a.l + 1] = { tostring(k), tonumber(tostring(v)) or 0 } end
    send("read", a)
end
local hookAll
function N.netRun(fn, ...)
    if not ET.boss() then return pcall(fn, ...) end
    hookAll()
    depth = depth + 1
    local p = me()
    local top = depth == 1 and p ~= nil
    local was, rd
    if top then was, rd = mine(p), reads(p) end
    local ok, r = pcall(fn, ...)
    depth = depth - 1
    if top and not p:isDead() then
        -- \232\186\171\228\184\138\231\154\132\230\157\177\232\165\191\232\162\171\230\148\185\233\129\142\239\188\136\231\173\137\231\180\154\227\128\129\232\169\158\230\162\157\227\128\129\232\128\144\228\185\133\227\128\129\229\189\136\232\151\165......\239\188\137\239\188\154\232\174\147\230\156\141\229\139\153\229\153\168\233\130\163\228\187\189\228\185\159\230\148\185\230\136\144\228\184\128\230\168\163\227\128\130\229\137\155\233\128\160\229\135\186\228\190\134\233\130\132\230\178\146\231\153\188\233\129\142\229\142\187\231\154\132\228\184\141\231\174\151
        local chg = {}
        for it, s in pairs(was) do if it:getContainer() and sig(it) ~= s then chg[#chg + 1] = { id = it:getID(), it = ET.packItem(it) } end end
        while #chg > 0 do local part = {}; for _ = 1, min(30, #chg) do part[#part + 1] = table.remove(chg, 1) end; send("upds", { l = part }) end          -- \228\184\128\230\172\161\230\148\185\228\186\134\229\190\136\229\164\154\228\187\182\239\188\136\229\133\168\233\131\168\228\191\174\229\165\189\239\188\137\239\188\154\229\136\134\229\185\190\229\140\133\231\153\188
        if reads(p) ~= rd then sendReads(p) end
        if clim then clim = false; getClimateManager():transmitClientChangeAdminVars() end
        if sand then sand = false; getSandboxOptions():sendToServer() end
    end
    return ok, r
end
function N.syncItem(it) send("upd", { id = it:getID(), it = ET.packItem(it) }) end
-- \230\148\162\229\136\176\228\184\139\228\184\128\229\185\128\229\134\141\231\153\188\239\188\154\233\128\160\229\165\189\228\187\165\229\190\140\233\130\132\230\156\131\230\142\165\232\145\151\230\148\185\229\144\141\229\173\151\227\128\129\232\163\157\233\133\141\228\187\182
local function flush()
    if #gives > 0 then
        local l, g = {}, {}
        for _, q in ipairs(gives) do local ok, a = pcall(ET.packItem, q.it, 0); if ok then if q.sq then g[#g + 1] = { a, q.sq:getX(), q.sq:getY(), q.sq:getZ() } else l[#l + 1] = a end end end
        gives = {}
        while #l > 0 do local part = {}; for _ = 1, min(40, #l) do part[#part + 1] = table.remove(l, 1) end; send("give", { l = part }) end
        while #g > 0 do local part = {}; for _ = 1, min(40, #g) do part[#part + 1] = table.remove(g, 1) end; send("ground", { l = part }) end
    end
    if #dels > 0 then local l = dels; dels = {}; while #l > 0 do local part = {}; for _ = 1, min(80, #l) do part[#part + 1] = table.remove(l, 1) end; send("dels", { l = part }) end end
    if #parts > 0 then local l = parts; parts = {}; send("bodyx", { l = l }) end
end

-- =====================================================================
-- \230\148\185\233\129\147
-- =====================================================================
local function classOf(name)
    for k, mt in pairs(__classmetatables) do if tostring(k):find("%." .. name .. "$") and type(mt) == "table" and type(mt.__index) == "table" then return mt.__index end end
end
ET._netO = ET._netO or {}                                              -- \229\142\159\228\190\134\231\154\132\229\135\189\230\149\184\239\188\136\233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\230\153\130\228\184\141\230\156\131\232\182\138\229\165\151\232\182\138\229\164\154\239\188\137
local function first(k, f) if ET._netO[k] == nil then ET._netO[k] = f end return ET._netO[k] end
local function hook(cls, m, fn)
    local idx = classOf(cls)
    local orig = idx and first(cls .. "." .. m, idx[m])
    if not orig then print(_L("[EndTrainer] \232\129\175\230\169\159\239\188\154\230\178\146\230\156\137 ", 2324) .. cls .. "." .. m); return end
    idx[m] = function(self, ...) if depth > 0 then return fn(orig, self, ...) end return orig(self, ...) end
end
local function myBag(c)
    local p = me()
    if not p then return false end
    if c == p:getInventory() then return true end
    local b = c:getContainingItem()
    local n = 0
    while b and n < 6 do n = n + 1; local q = b:getContainer(); if q == p:getInventory() then return true end b = q and q:getContainingItem() end
    return false
end
local hooked = false
function hookAll()
    if hooked then return end
    hooked = true
    hook("ItemContainer", "AddItem", function(orig, self, x, ...)
        if not myBag(self) then return orig(self, x, ...) end
        local it = type(x) == "string" and instanceItem(x) or x
        if it and instanceof(it, "InventoryItem") then gives[#gives + 1] = { it = it } end
        return it
    end)
    local function gone(orig, self, it, ...) local r = orig(self, it, ...); if it and instanceof(it, "InventoryItem") then sendDebugRemoveItemFromContainer(self, it) end return r end
    hook("ItemContainer", "Remove", gone); hook("ItemContainer", "DoRemoveItem", gone)
    hook("IsoGridSquare", "AddWorldInventoryItem", function(orig, self, x, ...)
        local it = type(x) == "string" and instanceItem(x) or x
        if it and instanceof(it, "InventoryItem") then gives[#gives + 1] = { it = it, sq = self } end
        return it
    end)
    hook("IsoGridSquare", "transmitRemoveItemFromSquare", function(orig, self, o, ...)
        if instanceof(o, "IsoWorldInventoryObject") then send("delw", { x = self:getX(), y = self:getY(), z = self:getZ(), id = o:getItem():getID() })
        else local s = o:getSprite(); dels[#dels + 1] = { self:getX(), self:getY(), self:getZ(), s and s:getName() or "" } end
        return -1
    end)
    hook("IsoGridSquare", "removeCorpse", function(orig, self, b, ...) send("body", { x = self:getX(), y = self:getY(), z = self:getZ() }) end)
    -- \232\186\171\233\171\148\233\131\168\228\189\141\239\188\154\230\148\185\228\186\134\228\187\128\233\186\188\229\176\177\232\174\147\230\156\141\229\139\153\229\153\168\231\133\167\232\145\151\230\148\185\228\184\128\233\129\141
    local function mypart(b) local l = me():getBodyDamage():getBodyParts(); for i = 0, l:size() - 1 do if l:get(i) == b then return i end end end
    for _, m in ipairs({ "RestoreToFullHealth", "SetHealth", "setBandaged", "setFractureTime", "setSplint", "setHaveBullet", "setHaveGlass", "setInfectedWound", "setWoundInfectionLevel", "SetInfected", "SetFakeInfected", "setStitched", "setBleedingTime", "setBurnTime" }) do
        hook("BodyPart", m, function(orig, self, ...) local i = mypart(self); if i then parts[#parts + 1] = { i, m, select("#", ...), { ... } } end return orig(self, ...) end)
    end
    for _, m in ipairs({ "setInfected", "setInfectionTime", "setInfectionMortalityDuration", "setIsFakeInfected" }) do
        hook("BodyDamage", m, function(orig, self, ...) if self == me():getBodyDamage() then parts[#parts + 1] = { -1, m, select("#", ...), { ... } } end return orig(self, ...) end)
    end
    hook("Nutrition", "setWeight", function(orig, self, w) if self == me():getNutrition() then sendClientCommand(me(), "player", "setWeight", { weight = w, id = me():getOnlineID() }) end return orig(self, w) end)
    hook("BaseVehicle", "repair", function(orig, self) send("vfix", { id = self:getId(), k = "repair" }) end)
    hook("VehiclePart", "repair", function(orig, self) send("vfix", { id = self:getVehicle():getId(), k = "part", i = self:getIndex() }) end)
    hook("SandboxOptions", "toLua", function(orig, self) sand = true; return orig(self) end)
    hook("BodyDamage", "RestoreToFullHealth", function(orig, self) if self == me():getBodyDamage() then send("heal") end return orig(self) end)
    local NAMES = {}
    for _, k in ipairs({ "ANGER", "BOREDOM", "DISCOMFORT", "ENDURANCE", "FATIGUE", "FITNESS", "FOOD_SICKNESS", "HUNGER", "IDLENESS", "INTOXICATION", "MORALE", "NICOTINE_WITHDRAWAL", "PAIN", "PANIC", "POISON", "SANITY", "SICKNESS", "STRESS", "TEMPERATURE", "THIRST", "UNHAPPINESS", "WETNESS", "ZOMBIE_FEVER", "ZOMBIE_INFECTION" }) do local s = CharacterStat[k]; if s then NAMES[s] = k end end
    hook("Stats", "set", function(orig, self, s, v) if self == me():getStats() and NAMES[s] then send("stat", { k = NAMES[s], v = v }) end return orig(self, s, v) end)
    hook("Stats", "reset", function(orig, self, s) if self == me():getStats() and NAMES[s] then send("stat", { k = NAMES[s] }) end return orig(self, s) end)
    hook("IsoGameCharacter$XP", "AddXP", function(orig, self, perk, n) if self == me():getXp() then send("xp", { k = perk:getId(), n = n }) else return orig(self, perk, n) end end)
    hook("IsoPlayer", "setAlreadyReadPages", function(orig, self, id, n) if self == me() then send("pages", { id = id, n = n }) end return orig(self, id, n) end)
    hook("IsoPlayer", "teleportTo", function(orig, self, x, y, z) if self == me() then SendCommandToServer("/teleportto " .. floor(x) .. "," .. floor(y) .. "," .. floor(z or 0)) else return orig(self, x, y, z) end end)
    hook("GameTime", "setTimeOfDay", function(orig, self, h) send("time", { h = h }) end)
    local axm = first("addXpMultiplier", addXpMultiplier)
    function addXpMultiplier(p, perk, m, a, b) if depth > 0 and p == me() then send("xpm", { k = perk:getId(), m = m, a = a, b = b }) else return axm(p, perk, m, a, b) end end
    local gc = first("getClimateManager", getClimateManager)
    function getClimateManager() if depth > 0 then clim = true end return gc() end
    -- \233\187\158\230\140\137\233\136\149
    local up = first("ISButton.onMouseUp", ISButton.onMouseUp)
    ISButton.onMouseUp = function(self, x, y)
        local w, n = self.parent, 0
        while w and n < 8 do if w == ET.window then break end w, n = w.parent, n + 1 end
        if w and w == ET.window and put then local ok, r = N.netRun(up, self, x, y); if not ok then print(_L("[EndTrainer] \230\140\137\233\136\149 \229\135\186\233\140\175: ", 2325) .. tostring(r)) end return r end
        return up(self, x, y)
    end
end
-- \228\191\174\230\148\185\229\153\168\231\154\132\231\149\140\233\157\162\232\166\129\231\173\137\231\172\172\228\184\128\230\172\161\230\137\147\233\150\139\230\137\141\229\187\186\229\165\189\239\188\140\230\143\155\228\184\187\233\161\140\233\161\143\232\137\178\229\143\136\230\156\131\230\149\180\229\128\139\233\135\141\229\187\186\239\188\154\232\170\141\230\186\150\231\143\190\229\156\168\233\128\153\229\128\139\231\170\151\229\143\163\239\188\140\230\143\155\228\186\134\229\176\177\229\134\141\230\142\165\228\184\128\230\172\161
local uiFor = nil
local SHUT = { follow = true, soldier = true, npc = true, death = true }
local function reshow() local w, pg = ET.window, ETWindow and ETWindow.Pages[ET.page or 1]; if w and pg and SHUT[pg[1]] then w:showPage(ET.page) end end          -- \228\184\138\230\172\161\233\151\156\231\170\151\229\143\163\230\153\130\230\173\163\229\165\189\229\129\156\229\156\168\233\128\153\229\185\190\233\160\129\239\188\154\233\135\141\231\149\171\228\184\128\230\172\161
local function hookUi()
    if not ETWindow or uiFor == ETWindow or not ETWindow.page_follow then return end
    uiFor = ETWindow
    local keep = rawget(ETWindow, "etNetPages") or {}
    ETWindow.etNetPages = keep
    -- \232\129\175\230\169\159\230\153\130\230\149\180\233\160\129\233\131\189\231\148\168\228\184\141\228\186\134\231\154\132
    for id, why in pairs({ follow = _L("\233\154\138\229\143\139", 2326), soldier = _L("\229\163\171\229\133\181", 1838), npc = _L("\229\133\182\228\187\150\228\186\186", 2327), death = _L("\229\190\169\230\180\187\233\187\158\229\146\140\230\173\187\228\186\161\229\138\159\232\131\189", 2328) }) do
        local f = keep[id] or ETWindow["page_" .. id]
        keep[id] = f
        if f then ETWindow["page_" .. id] = function(self) if not put then return f(self) end self:label(why .. _L("\229\143\170\230\156\137\229\150\174\230\169\159\230\137\141\230\156\137\239\188\154\232\129\175\230\169\159\230\153\130\228\186\186\231\137\169\233\131\189\230\173\184\230\156\141\229\139\153\229\153\168\231\174\161\239\188\140\229\129\154\228\184\141\229\135\186\228\190\134", 2329), ET._ui.CX, ET._ui.CY + 10) end end
    end
end
-- \231\170\151\229\143\163\232\163\161\231\154\132\230\175\143\229\128\139\230\142\167\228\187\182\239\188\136\230\140\137\233\136\149\227\128\129\233\150\139\233\151\156\227\128\129\229\136\151\232\161\168\227\128\129\230\168\153\231\177\164\227\128\129\232\188\184\229\133\165\230\161\134\239\188\137\239\188\154\233\187\158\230\147\138\229\146\140\229\155\158\232\187\138\233\131\189\231\174\151\227\128\140\228\191\174\230\148\185\229\153\168\231\154\132\230\147\141\228\189\156\227\128\141\227\128\130\233\160\129\233\157\162\230\156\131\233\135\141\229\187\186\239\188\140\230\137\128\228\187\165\230\175\143\229\185\128\231\156\139\228\184\128\231\156\188\230\156\137\230\178\146\230\156\137\230\150\176\231\154\132
local EV = { "onMouseDown", "onMouseUp", "onMouseDoubleClick", "onRightMouseDown", "onRightMouseUp", "onCommandEntered", "onLostFocus" }
local function wrap(el)
    local w = el.etNet
    if not w then w = {}; el.etNet = w end
    for _, m in ipairs(EV) do
        local f = el[m]
        if type(f) == "function" and f ~= w[m] and not (m == "onMouseDown" and el.onclick) then          -- \230\140\137\233\136\149\229\143\170\229\156\168\233\172\134\233\150\139\230\153\130\230\137\141\229\129\154\228\186\139\239\188\140\230\140\137\228\184\139\228\184\141\231\148\168\231\174\161
            local g = function(...)
                if not put then return f(...) end
                local ok, r = N.netRun(f, ...)
                if not ok then print(_L("[EndTrainer] \231\149\140\233\157\162 \229\135\186\233\140\175: ", 2330) .. tostring(r)) end
                return r
            end
            w[m], el[m] = g, g
        end
    end
end
local function wrapAll(el, d)
    for _, c in pairs(el.children or {}) do if c ~= el then wrap(c); if d < 3 then wrapAll(c, d + 1) end end end
end
-- \232\135\170\229\183\177\233\187\158\227\128\140\228\184\187\230\140\129\227\128\141\233\150\139\231\154\132\230\156\141\239\188\140\233\129\138\230\136\178\229\143\170\232\174\147\233\150\139\230\156\141\231\154\132\228\186\186\229\159\183\232\161\140\231\174\161\231\144\134\229\147\161\229\145\189\228\187\164\239\188\140\230\178\146\230\156\137\231\181\166\228\187\150\231\174\161\231\144\134\229\147\161\232\186\171\228\187\189\239\188\154\228\184\138\229\184\157\230\168\161\229\188\143\227\128\129\230\148\185\229\164\169\230\176\163\233\128\153\228\186\155\230\156\141\229\139\153\229\153\168\233\131\189\228\184\141\232\170\141\227\128\130\233\128\153\232\163\161\230\155\191\228\187\150\229\159\183\232\161\140\228\184\128\230\172\161\232\168\173\231\174\161\231\144\134\229\147\161\231\154\132\229\145\189\228\187\164
-- \230\136\144\231\130\186\231\174\161\231\144\134\229\147\161\231\154\132\233\130\163\228\184\128\229\136\187\239\188\140\233\129\138\230\136\178\230\156\131\233\160\134\230\137\139\230\137\147\233\150\139\233\154\177\232\186\171\229\146\140\229\185\189\233\157\136\230\168\161\229\188\143\239\188\140\230\156\139\229\143\139\229\176\177\231\156\139\228\184\141\232\166\139\228\189\160\228\186\134\239\188\154\230\140\137\228\191\174\230\148\185\229\153\168\232\163\161\229\173\152\231\154\132\233\150\139\233\151\156\233\135\141\230\150\176\232\168\173\228\184\128\233\129\141
local level, askT, setT = nil, 0, nil
local function rights()
    local p = me()
    if not p or p:isDead() then return end
    local t, lv = getTimestampMs(), tostring(p:getAccessLevel()):lower()
    if lv ~= "admin" and isCoopHost() and t > askT then askT = t + 15000; SendCommandToServer("/setaccesslevel \"" .. p:getUsername() .. "\" \"admin\"") end
    if lv ~= level then level = lv; if lv == "admin" then setT = t + 1500 end end
    if setT and t > setT then setT = nil; for _, c in ipairs(ET.Cheats) do pcall(N.setFlag, p, c, ET.boss() and data(p).cheats[c.id] == true) end end          -- \233\130\132\230\178\146\232\188\184\229\133\165\229\175\134\233\145\176\230\153\130\239\188\140\233\150\139\233\151\156\229\133\136\229\133\168\233\131\168\233\151\156\232\145\151
end
-- \229\175\134\233\145\176\232\188\184\229\176\141\228\186\134\239\188\154\229\173\152\230\170\148\232\163\161\233\150\139\232\145\151\231\154\132\233\150\139\233\151\156\231\143\190\229\156\168\230\137\141\231\148\159\230\149\136
function ET.onKey() setT = getTimestampMs() + 200 end
local function onTick()
    if not put then return end
    rights()
    if ET.boss() then
        flush()
        if ETWindow and uiFor ~= ETWindow then hookUi(); reshow() end
        if ET.window then wrapAll(ET.window, 1) end
    end
end
Events.OnTick.Add(onTick)
local told = false
function N.handleHotkey(p, k) local ok, r = N.netRun(O.handleHotkey, p, k); return ok and r end
function N.toggle()
    O.toggle()
    if not ET.boss() then return end
    hookAll(); hookUi()
    reshow()
    if ET.window then wrapAll(ET.window, 1) end
    if ET.window and not told then
        told = true
        -- \228\191\174\230\148\185\229\153\168\228\184\141\231\148\168\230\148\190\233\128\178\230\156\141\229\139\153\229\153\168\231\154\132\230\168\161\231\181\132\229\136\151\232\161\168\239\188\140\230\148\190\233\128\178\229\142\187\231\154\132\232\169\177\230\156\139\229\143\139\228\185\159\229\190\151\232\163\157
        if getActivatedMods():contains("EndTrainer") then tell(_L("\230\156\141\229\139\153\229\153\168\231\154\132\230\168\161\231\181\132\229\136\151\232\161\168\232\163\161\230\156\137\227\128\140\228\191\174\230\148\185\229\153\168\227\128\141\239\188\140\229\143\170\232\163\157\228\186\134\229\133\169\229\128\139\230\168\161\231\181\132\231\154\132\230\156\139\229\143\139\230\156\131\233\128\178\228\184\141\228\190\134\227\128\130\229\190\158\229\136\151\232\161\168\232\163\161\229\142\187\230\142\137\229\174\131\239\188\140\228\189\160\231\133\167\230\168\163\232\131\189\231\148\168", 5951), true)
        else tell(_L("\232\129\175\230\169\159\228\184\173\239\188\154\233\154\138\229\143\139\227\128\129\229\190\169\230\180\187\233\187\158\227\128\129\230\144\172\229\174\182\229\133\183\227\128\129\233\129\138\230\136\178\233\128\159\229\186\166\233\128\153\229\185\190\230\168\163\228\184\141\232\131\189\231\148\168\239\188\140\229\133\182\228\187\150\231\154\132\231\148\177\230\156\141\229\139\153\229\153\168\229\159\183\232\161\140", 2331)) end
    end
end

-- \227\128\140\229\162\158\229\188\183\227\128\141\233\130\163\228\184\128\233\160\129\232\163\161\230\140\129\231\186\140\231\148\159\230\149\136\231\154\132\230\149\136\230\158\156\239\188\140\230\175\143\231\167\146\228\184\128\230\172\161
local mul, mulT = nil, 0
function ET.netBuff(p)
    if not put then return end
    local b = data(p).buffs
    if not b then return end
    local t = getTimestampMs()
    if b.xpMul ~= mul and t > mulT then mul, mulT = b.xpMul, t + 500; send("xpmul", { m = mul or 1 }) end
    if t < (ET._netBuffT or 0) then return end
    ET._netBuffT = t + 1000
    light = true
    local ok, e = N.netRun(ET._buffTick, p)
    light = false
    if not ok then error(e) end
end

-- =====================================================================
-- \230\143\155\230\136\144\232\129\175\230\169\159\231\154\132\229\129\154\230\179\149
-- =====================================================================
-- \228\189\156\229\188\138\233\150\139\233\151\156\239\188\154\231\148\168\230\156\141\229\139\153\229\153\168\232\170\141\231\154\132\233\130\163\228\184\128\229\165\151
local function flag(p, c, v)
    if c.luaFlag then pcall(c.luaFlag, v) end
    if c.legacy then local f = p[c.legacy]; if f then f(p, v) end elseif c.set then c.set(p, v) end
    sendPlayerExtraInfo(p)
    if Esper then Esper.godMp = nil end                                -- \231\179\187\231\181\177\231\180\154\231\154\132\231\132\161\230\149\181\228\185\159\231\148\168\233\128\153\229\128\139\233\150\139\233\151\156\239\188\154\232\174\147\229\174\131\232\135\170\229\183\177\229\134\141\231\174\151\228\184\128\230\172\161
end
N.setFlag = flag
function N.setCheat(p, c, v)
    v = v and true or false
    data(p).cheats[c.id] = v
    local ok, e = pcall(flag, p, c, v)
    if not ok then print(_L("[EndTrainer] \232\129\175\230\169\159\233\150\139\233\151\156 ", 2332) .. c.id .. ": " .. tostring(e)) end
end
function N.reapplySaved(p) for _, c in ipairs(ET.Cheats) do if data(p).cheats[c.id] then pcall(flag, p, c, true) end end end
local function no(what) return function() tell(what .. _L("\229\156\168\232\129\175\230\169\159\230\153\130\228\184\141\232\131\189\231\148\168", 2333), true) end end
N.setSpeed, N.spawnPeople, N.addFollower, N.untune = no(_L("\230\148\185\233\129\138\230\136\178\233\128\159\229\186\166", 2334)), no(_L("\231\148\159\230\136\144\228\186\186\231\137\169", 2335)), no(_L("\230\139\155\229\139\159\233\154\138\229\143\139", 2336)), no(_L("\230\129\162\229\190\169\229\142\159\229\187\160\230\128\167\232\131\189", 2337))
N.setRespawn, N.killSelf = no(_L("\229\190\169\230\180\187\233\187\158", 873)), no(_L("\230\173\187\228\186\161\229\138\159\232\131\189", 2338))
N.startMoveObject, N.startMoveMode, N.moveObjectTo = no(_L("\230\144\172\229\174\182\229\133\183", 2339)), no(_L("\230\144\172\229\174\182\229\133\183", 2339)), no(_L("\230\144\172\229\174\182\229\133\183", 2339))
-- \229\146\140\228\191\174\230\148\185\229\153\168\229\144\140\228\184\128\228\187\189\228\187\163\231\162\188\239\188\140\230\143\155\229\136\176\230\156\141\229\139\153\229\153\168\228\184\138\229\159\183\232\161\140\239\188\136\233\153\132\232\191\145\231\154\132\233\150\128\227\128\129\231\174\177\229\173\144\227\128\129\228\189\156\231\137\169\227\128\129\230\168\185\227\128\129\229\139\149\231\137\169\227\128\129\230\174\173\229\177\141\239\188\137
local function far(name, more) return function(p, ...) send("run", { f = name, a = { ... }, n = select("#", ...), g = ET.toGround(p) and true or nil, m = more }) end end
for _, k in ipairs({ "spawnNPC", "zombieWave", "clearAnimals", "clearCorpses", "unlockNearby", "rerollLoot", "lootNearby", "pickupGround", "extinguish", "survivorHorde" }) do N[k] = far(k) end
-- \229\139\149\231\137\169\231\154\132\232\179\135\230\150\153\232\163\161\230\156\137\233\129\138\230\136\178\229\176\141\232\177\161\239\188\140\231\153\188\228\184\141\233\129\142\229\142\187\239\188\154\229\143\170\231\153\188\231\183\168\232\153\159\239\188\140\230\156\141\229\139\153\229\153\168\232\135\170\229\183\177\229\134\141\230\159\165\228\184\128\233\129\141
local function kin(a) return { gid = a.gid, typeId = a.typeId, breedId = a.breedId, group = a.group, type = a.type, breedName = a.breedName, stage = a.stage } end
function N.spawnAnimal(p, a, n) send("run", { f = "spawnAnimal", a = { kin(a), n }, n = 2 }) end
function N.spawnAnimalFamily(p, a, n) send("run", { f = "spawnAnimalFamily", a = { kin(a), n }, n = 2 }) end
function N.packUpObject(p, o) local sq, s = o:getSquare(), o:getSprite(); if sq and s then send("run", { f = "packUpObject", o = { sq:getX(), sq:getY(), sq:getZ(), s:getName() }, a = {}, n = 0 }) end end
function N.forgetRecipes(p) O.forgetRecipes(p); send("read", { b = {}, p = {}, l = {}, r = {}, only = "r" }) end
function N.renamePlayer(p, ...) O.renamePlayer(p, ...); sendPlayerStatsChange(p) end
-- \227\128\140\230\155\180\229\164\154\229\138\159\232\131\189\227\128\141\233\130\163\229\128\139\230\150\135\228\187\182\232\163\161\231\154\132
local NM, OM = {}, {}
for _, k in ipairs({ "farmDo", "fillWater", "fellTrees", "clearGrass", "animalDo" }) do NM[k] = far(k, true) end
function NM.redraw(who)
    OM.redraw(who)
    if not who.me then return end
    local v = who.n:getHumanVisual()
    local c = v:getHairColor()
    send("look", { h = v:getHairModel(), b = v:getBeardModel(), c = c and { c:getRedFloat(), c:getGreenFloat(), c:getBlueFloat() }, s = v:getSkinTextureIndex(), sh = ET.more.hasStubble(who, false), sb = ET.more.hasStubble(who, true) })
end
-- \227\128\140\233\153\132\232\191\145\230\137\190\230\157\177\232\165\191\227\128\141\239\188\154\229\143\170\230\138\138\231\183\168\232\153\159\229\146\140\228\189\141\231\189\174\231\153\188\233\129\142\229\142\187\239\188\140\231\148\177\230\156\141\229\139\153\229\153\168\229\142\187\230\139\191\239\188\136\229\140\133\232\163\161\233\130\132\230\156\137\229\140\133\231\154\132\228\185\159\230\139\191\229\190\151\229\136\176\239\188\137
function NM.findTake(p, rows, limit)
    local l = {}
    for _, r in ipairs(rows) do for _, s in ipairs(r.spots) do if not (limit and #l >= limit) and not s.gone then l[#l + 1] = { s.it:getID(), s.x, s.y, s.z }; s.gone = true; r.n = r.n - 1 end end
        r.near = nil
        for _, s in ipairs(r.spots) do if not s.gone then r.near = s; break end end
    end
    if #l == 0 then tell(_L("\230\178\146\230\156\137\229\143\175\228\187\165\230\139\191\231\154\132", 1509), true); return end
    ET.more.find.fresh = true
    while #l > 0 do local part = {}; for _ = 1, min(80, #l) do part[#part + 1] = table.remove(l, 1) end; send("take", { l = part, g = ET.toGround(p) and true or nil }) end
end
NM.setGender = no(_L("\230\148\185\230\128\167\229\136\165", 2340))
function NM.generatorDo(p, what, r) send("run", { f = "generatorDo", a = { what, r }, n = 2, m = true }) end
function N.saveNow() SendCommandToServer("/save"); tell(_L("\229\183\178\232\174\147\230\156\141\229\139\153\229\153\168\229\173\152\230\170\148", 2341)) end
function N.teleport(...) N.netRun(O.teleport, ...) end
function N.stopWeather(p) getClimateManager():transmitStopWeather(); send("nostorm"); tell(_L("\233\155\168\233\155\170\233\155\183\230\154\180\229\183\178\229\129\156\230\173\162", 638)) end
function N.helicopter(p, on) if on then SendCommandToServer("/chopper"); tell(_L("\231\155\180\229\141\135\230\169\159\228\190\134\228\186\134\239\188\136\230\156\131\229\144\184\229\188\149\230\174\173\229\177\141\239\188\137", 640)) else tell(_L("\232\129\175\230\169\159\230\153\130\231\155\180\229\141\135\230\169\159\232\166\129\231\173\137\229\174\131\232\135\170\229\183\177\233\163\155\232\181\176", 2342), true) end end
-- \230\184\133\230\174\173\229\177\141\239\188\154\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\231\174\161\231\144\134\229\147\161\229\145\189\228\187\164\230\156\131\229\144\140\230\153\130\233\128\154\231\159\165\230\137\128\230\156\137\228\186\186
function N.clearZombies(p, r)
    if r then SendCommandToServer(string.format("/removezombies -x %d -y %d -z %d -radius %d", floor(p:getX()), floor(p:getY()), floor(p:getZ()), r)) else SendCommandToServer("/removezombies -remove true") end
    tell(r and _L("\230\184\133\233\153\164\228\186\134\233\153\132\232\191\145 ", 2343) .. r .. _L(" \230\160\188\231\154\132\230\174\173\229\177\141", 2344) or _L("\230\184\133\233\153\164\228\186\134\229\133\168\233\131\168\230\174\173\229\177\141", 2345))
end
function N.spawnVehicle(p, v)
    if not ET._ready(p) then return end
    send("veh", { n = v.full, x = floor(p:getX()), y = floor(p:getY()), key = ET.keyPlace and ET.keyPlace(p) or nil, max = data(p).vehAutoMax and true or nil })
end
local function car(p) local v = ET.currentVehicle(p); if not v then tell(_L("\232\186\171\233\130\138\230\178\146\230\156\137\232\187\138\239\188\136\231\171\153\229\136\176\232\187\138\230\151\129\230\136\150\229\157\144\233\128\178\232\187\138\232\163\161\239\188\137", 614), true) end return v end
local function carDo(what, said) return function(p, v) v = v or car(p); if v then send("vfix", { id = v:getId(), k = what }); tell(said) end end end
N.vehicleRepair, N.vehicleFuel, N.vehicleKey, N.vehicleHotwire = carDo("repair", _L("\232\187\138\232\188\155\229\183\178\228\191\174\229\165\189", 615)), carDo("fuel", _L("\230\178\185\229\183\178\229\138\160\230\187\191", 616)), carDo("key", _L("\230\139\191\229\136\176\232\187\138\233\145\176\229\140\153", 618)), carDo("wire", _L("\229\183\178\230\142\165\231\183\154\239\188\140\229\143\175\228\187\165\231\155\180\230\142\165\231\153\188\229\139\149", 619))
N.vehicleDelete, N.maxOutVehicle = carDo("del", _L("\232\187\138\229\183\178\229\136\170\230\142\137", 2346)), carDo("max", _L("\229\183\178\230\187\191\233\133\141\239\188\154\228\191\174\230\187\191\227\128\129\229\138\160\230\187\191\230\178\185\227\128\129\229\142\187\233\143\189\227\128\129\229\188\149\230\147\142\229\147\129\232\179\170 100", 2347))
function N.washVehicle(v) send("vfix", { id = v:getId(), k = "wash" }) end
function N.unlockVehicle(v, lock) send("vfix", { id = v:getId(), k = "lock", on = lock and true or false }) end
function N.closeVehicleDoors(v) send("vfix", { id = v:getId(), k = "shut" }) end
function N.paintVehicle(v, h, s, b) send("vfix", { id = v:getId(), k = "paint", h = h, s = s, b = b }) end
function N.setSkin(v, i) local n = v:getSkinCount(); if n > 0 then send("vfix", { id = v:getId(), k = "skin", i = i % n }) end end
function N.fillTank(v)
    local t = v:getPartById("GasTank")
    if not t then return false end
    if t:getContainerContentAmount() < t:getContainerCapacity() - 0.5 then send("vfix", { id = v:getId(), k = "fuel" }) end
    return true
end
function N.clearWrecks(p, r) send("vfix", { k = "wrecks", r = r }) end
-- \230\148\185\230\128\167\232\131\189\239\188\154\229\188\149\230\147\142\228\184\137\233\160\133\231\148\177\230\156\141\229\139\153\229\153\168\230\148\185\239\188\155\229\133\182\233\164\152\229\185\190\233\160\133\230\152\175\233\150\139\232\187\138\233\130\163\232\135\186\233\155\187\232\133\166\232\135\170\229\183\177\231\174\151\231\154\132\239\188\140\232\129\175\230\169\159\230\153\130\230\148\185\228\184\141\228\186\134
function N.tune(v, id, x)
    local e = { quality = "q", power = "p", loud = "l" }
    if not e[id] then tell(_L("\233\128\153\228\184\128\233\160\133\229\156\168\232\129\175\230\169\159\230\153\130\228\184\141\232\131\189\230\148\185\239\188\136\229\188\149\230\147\142\229\147\129\232\179\170\227\128\129\229\139\149\229\138\155\227\128\129\233\159\179\233\135\143\229\143\175\228\187\165\239\188\137", 2348), true); return false end
    send("vfix", { id = v:getId(), k = "engine", [e[id]] = x })
    return true
end
function N.setUtilities(p, on) O.setUtilities(p, on); send("power", { on = on and true or false }) end
function N.demolishObject(p, o, corner) local sq, s = o:getSquare(), o:getSprite(); if sq and s then send("break", { x = sq:getX(), y = sq:getY(), z = sq:getZ(), n = s:getName() }) end end
function N.placeTile(x, y, z, n, layers) send("place", { x = x, y = y, z = z, n = n, ov = layers and layers.overlay, at = layers and layers.attached }); return true end

local R = {}
function R.said(a) tell(EndLang.plain(a.s), a.bad); ISInventoryPage.dirtyUI() end
-- \233\128\178\233\129\138\230\136\178\230\153\130\229\143\171\228\184\128\230\172\161\239\188\154mp = \230\152\175\228\184\141\230\152\175\232\129\175\230\169\159
function ET.netSetup(mp, p)
    if put then
        for k, f in pairs(O) do ET[k] = f or nil end
        if OM.take0 then ET.more.find.take = OM.take0; OM.take0 = nil end
        for k, f in pairs(OM) do ET.more[k] = f or nil end
        O, OM, put = {}, {}, false
    end
    depth, gives, dels, parts, clim, sand, told = 0, {}, {}, {}, false, false, false
    if not mp then return end
    for k, f in pairs(N) do O[k] = ET[k] or false; ET[k] = f end
    if ET.more then for k, f in pairs(NM) do OM[k] = ET.more[k] or false; ET.more[k] = f end; OM.take0 = ET.more.find.take; ET.more.find.take = NM.findTake end
    local Q = ET.quick
    if Q and Q.runAction and not Q.netOrig then Q.netOrig = Q.runAction; function Q.runAction(q, a) if put and ET.boss() and not a.free then N.netRun(Q.netOrig, q, a) else Q.netOrig(q, a) end end end
    put = true
    level, askT, setT, mul = nil, 0, nil, nil
end
local netHook = function(m, cmd, a) if m == "EndTrainer" and R[cmd] then local ok, e = pcall(R[cmd], a or {}); if not ok then print(_L("[EndTrainer] \232\129\175\230\169\159 ", 2349) .. tostring(cmd) .. ": " .. tostring(e)) end end end
Events.OnServerCommand.Add(netHook)
-- \233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\230\153\130\231\148\168
function ET.netOff() ET.netSetup(false); Events.OnTick.Remove(onTick); Events.OnServerCommand.Remove(netHook) end
